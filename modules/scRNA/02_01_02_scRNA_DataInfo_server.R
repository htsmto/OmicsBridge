# =============================================================================
# scRNA - Data information Server
# File: modules/scRNA/02_01_02_scRNA_DataInfo_server.R
# Purpose: Fills the "Data information" box below the UMAP plot:
#            - General info : number of cells / features, assays, reductions
#            - Meta data    : per-column summary (table()) and the metadata itself
#            - QC           : VlnPlot of nFeature_RNA / nCount_RNA / percent.mt
#                             and FeatureScatter plots
# Lazy rendering: every Meta data / QC output starts with req() on the selected
#                 tab, so nothing heavy is computed when a dataset is loaded.
#                 Only "General info" (cheap) is computed on load.
# Edit this file when: changing what is shown in the data information box.
# UI: modules/scRNA/02_01_02_scRNA_DataInfo_ui.R
# Libraries required: Seurat, DT, ggplot2
# =============================================================================

scRNA_DataInfo_server <- function(input, output, session, Seurat_object) {

    # columns needed for the QC plots
    qc_columns <- c('nFeature_RNA', 'nCount_RNA', 'percent.mt')

    # a one-row message table (used when the data is not ready)
    message_table <- function(msg){
        datatable( data.frame('Message' = msg, check.names = FALSE, stringsAsFactors = FALSE),
                   selection = 'none', options = list(dom = 't', ordering = FALSE), rownames = FALSE )
    }

    # metadata columns that can be used as the Identity (group.by) of the QC plots:
    #   - not one of the QC columns
    #   - not continuous numbers (numeric values with decimals, e.g. scores)
    #   - not too many unique values (probably not categorical)
    max_identity_groups <- 60
    identity_columns <- function(meta){
        cols <- colnames(meta)[!(colnames(meta) %in% qc_columns)]
        cols[vapply(cols, function(col){
            x <- meta[[col]]
            if(is.numeric(x) && any(x != round(x), na.rm = TRUE)) return(FALSE)
            n <- length(unique(x))
            n >= 1 && n <= max_identity_groups
        }, logical(1))]
    }

    # the group.by used in the QC plots (selected in the "Identity" dropdown; NULL = the active Idents)
    # returns FALSE while the dropdown is not ready yet for the current dataset
    qc_group_by <- function(Seurat_obj){
        sel <- input$scRNA_DataInfo_qc_identity
        if(is.null(sel)) return(FALSE)
        if(sel == 'None') return(NULL)
        if(!(sel %in% colnames(Seurat_obj@meta.data))) return(FALSE) # dropdown still shows the previous dataset's column
        sel
    }

    ## General info (default tab; cheap, so it is computed on load)
        output$scRNA_DataInfo_general_status <- renderText({
            if(is.null(Seurat_object())){
                'Please select a dataset first.'
            }else{
                NULL
            }
        })

        output$scRNA_DataInfo_general_table <- renderTable({
            Seurat_obj <- Seurat_object()
            if(is.null(Seurat_obj)){
                return(NULL)
            }
            reductions <- Reductions(Seurat_obj)
            data.frame(
                Item = c('Number of cells',
                         paste0('Number of features (', DefaultAssay(Seurat_obj), ' assay)'),
                         'Default assay',
                         'Assays',
                         'Reductions',
                         'Number of metadata columns'),
                Value = c(format(ncol(Seurat_obj), big.mark = ','),
                          format(nrow(Seurat_obj), big.mark = ','),
                          DefaultAssay(Seurat_obj),
                          paste(Assays(Seurat_obj), collapse = ', '),
                          if(length(reductions) == 0) '-' else paste(reductions, collapse = ', '),
                          as.character(ncol(Seurat_obj@meta.data))),
                check.names = FALSE, stringsAsFactors = FALSE
            )
        }, striped = TRUE, bordered = TRUE, colnames = FALSE)
    ##

    ## Meta data > Summary
        # column selector
        output$scRNA_DataInfo_summary_column_ui <- renderUI({
            req(input$scRNA_DataInfo_tabs == 'Meta data', input$scRNA_DataInfo_meta_tabs == 'Summary')
            Seurat_obj <- Seurat_object()
            if(is.null(Seurat_obj)){
                return(selectInput(session$ns('scRNA_DataInfo_summary_column'), 'Column:', c('--Select a dataset first--' = 'None')))
            }
            cols <- colnames(Seurat_obj@meta.data)
            cols <- cols[!(cols %in% qc_columns)]
            if(length(cols) == 0){
                return(selectInput(session$ns('scRNA_DataInfo_summary_column'), 'Column:', c('--No column available--' = 'None')))
            }
            selected <- if('seurat_clusters' %in% cols) 'seurat_clusters' else cols[1]
            selectInput(session$ns('scRNA_DataInfo_summary_column'), 'Column:', cols, selected = selected)
        })

        # table(meta[[column]])
        scRNA_DataInfo_summary_status <- reactiveVal(NULL)
        output$scRNA_DataInfo_summary_status <- renderText({ scRNA_DataInfo_summary_status() })

        output$scRNA_DataInfo_summary_table <- DT::renderDataTable({
            req(input$scRNA_DataInfo_tabs == 'Meta data', input$scRNA_DataInfo_meta_tabs == 'Summary')
            Seurat_obj <- Seurat_object()
            if(is.null(Seurat_obj)){
                scRNA_DataInfo_summary_status(NULL)
                return(message_table('Please select a dataset first.'))
            }

            column_name <- input$scRNA_DataInfo_summary_column
            meta <- Seurat_obj@meta.data
            if(is.null(column_name) || !(column_name %in% colnames(meta))){
                scRNA_DataInfo_summary_status(NULL)
                return(message_table('Please select a column.'))
            }

            # count the cells per value
            values <- meta[[column_name]]
            tab <- table(values, useNA = 'ifany')
            res <- data.frame(
                Value = names(tab),
                'Number of cells' = as.integer(tab),
                'Percent (%)' = round(as.integer(tab) / length(values) * 100, 2),
                check.names = FALSE, stringsAsFactors = FALSE
            )
            res$Value[is.na(res$Value)] <- 'NA'

            # when the values can be converted to numeric, sort them as numeric
            suppressWarnings({
                values_num <- as.numeric(res$Value)
            })
            if(all(!is.na(values_num[res$Value != 'NA']))){
                res <- res[order(values_num, na.last = TRUE), ]
            }

            # warn when the column does not look categorical
            if(nrow(res) > 1000){
                scRNA_DataInfo_summary_status(paste0('"', column_name, '" has ', format(nrow(res), big.mark = ','), ' unique values. Probably this is not a categorical variable.'))
            }else{
                scRNA_DataInfo_summary_status(paste0('"', column_name, '": ', nrow(res), ' unique value(s), ', format(length(values), big.mark = ','), ' cells in total.'))
            }

            datatable( res, selection = 'none', options = list(scrollX = TRUE, pageLength = 25), rownames = FALSE )
        })
    ##

    ## Meta data > Metadata table
        output$scRNA_DataInfo_meta_table <- DT::renderDataTable({
            req(input$scRNA_DataInfo_tabs == 'Meta data', input$scRNA_DataInfo_meta_tabs == 'Metadata table')
            Seurat_obj <- Seurat_object()
            if(is.null(Seurat_obj)){
                return(message_table('Please select a dataset first.'))
            }

            meta <- Seurat_obj@meta.data
            if(!identical(input$scRNA_DataInfo_meta_rows, 'all')){
                meta <- head(meta, 1000)
            }
            meta <- data.frame(Cell = rownames(meta), meta, check.names = FALSE, stringsAsFactors = FALSE)

            # server-side processing (DT default): only the shown page is sent to the browser
            datatable( meta, selection = 'none', options = list(scrollX = TRUE, pageLength = 25), rownames = FALSE )
        })
    ##

    ## QC
        # status (cheap: only checks the column names)
        output$scRNA_DataInfo_qc_status <- renderText({
            Seurat_obj <- Seurat_object()
            if(is.null(Seurat_obj)){
                return('Please select a dataset first.')
            }
            missing <- setdiff(qc_columns, colnames(Seurat_obj@meta.data))
            if(length(missing) > 0){
                return(paste0('Warning: the metadata does not have the column(s): ', paste(missing, collapse = ', '),
                              '\nQC plots cannot be drawn. (Required columns: ', paste(qc_columns, collapse = ', '), ')'))
            }
            NULL
        })

        # Identity (group.by) dropdown: only categorical columns
        output$scRNA_DataInfo_qc_identity_ui <- renderUI({
            req(input$scRNA_DataInfo_tabs == 'QC')
            Seurat_obj <- Seurat_object()
            if(is.null(Seurat_obj)){
                return(selectInput(session$ns('scRNA_DataInfo_qc_identity'), 'Identity:', c('--Select a dataset first--' = 'None')))
            }
            cols <- identity_columns(Seurat_obj@meta.data)
            if(length(cols) == 0){
                return(selectInput(session$ns('scRNA_DataInfo_qc_identity'), 'Identity:', c('--No categorical column (active Idents is used)--' = 'None')))
            }
            selected <- if('orig.ident' %in% cols) 'orig.ident' else if('seurat_clusters' %in% cols) 'seurat_clusters' else cols[1]
            selectInput(session$ns('scRNA_DataInfo_qc_identity'), 'Identity:', cols, selected = selected)
        })

        # plot options; each plot has its own "Plot Options" dropdown, whose input ids start with `prefix`
        #   violin plot    : scRNA_DataInfo_qc_vln_*
        #   FeatureScatter : scRNA_DataInfo_qc_sc_*
        # '&' applies the theme to every panel of a patchwork
        qc_style <- function(p, prefix, rotate_x = FALSE){
            opt <- function(name) input[[paste0(prefix, name)]]
            p <- p & theme(axis.text = element_text(size=opt('XY_label')), axis.title = element_text(size=opt('XY_title')))
            p <- p & theme(plot.title = element_text(size=opt('graph_title'), face='bold', hjust=0.5))
            p <- p & theme(axis.line = element_line(linewidth=0.1), axis.ticks = element_line(linewidth=0.1), axis.ticks.length = unit(1, "pt"))
            if(!is.null(opt('legend_size'))){
                p <- p & theme(legend.text = element_text(size=opt('legend_size')), legend.title = element_text(size=opt('legend_size')))
                p <- p & theme(legend.key.size = unit(2, "mm"))
            }
            if(rotate_x){
                p <- p & theme(axis.text.x = element_text(angle = 90, vjust = 0.5, hjust = 1))
            }else{
                p <- p & theme(axis.text.x = element_text(angle = 0, hjust = 0.5))
            }
            p
        }

        # TRUE when the QC plots can be drawn
        qc_ready <- function(Seurat_obj){
            !is.null(Seurat_obj) && all(qc_columns %in% colnames(Seurat_obj@meta.data))
        }

        # violin plot
        output$scRNA_DataInfo_qc_violin <- renderPlot({
            req(input$scRNA_DataInfo_tabs == 'QC')
            Seurat_obj <- Seurat_object()
            if(!qc_ready(Seurat_obj)){
                return(ggplot())
            }
            group_by <- qc_group_by(Seurat_obj)
            req(!isFALSE(group_by)) # wait for the Identity dropdown
            pt_size <- if(isTRUE(input$scRNA_DataInfo_qc_vln_show_dots)) input$scRNA_DataInfo_qc_vln_dot_size else 0
            p <- VlnPlot(Seurat_obj, features = qc_columns, ncol = 3, pt.size = pt_size, group.by = group_by)

            # thinner violin outlines (the default is too thick at res=300) and dots without outline
            for(i in seq_along(p)){
                sub_p <- p[[i]]
                for(j in seq_along(sub_p$layers)){
                    if(inherits(sub_p$layers[[j]]$geom, 'GeomViolin')){
                        sub_p$layers[[j]]$aes_params$linewidth <- 0.2
                    }
                    if(inherits(sub_p$layers[[j]]$geom, 'GeomPoint')){ # dots: no outline, so that 'Dot size' really controls the size
                        sub_p$layers[[j]]$aes_params$stroke <- 0
                    }
                }
                p[[i]] <- sub_p
            }

            p <- p & xlab(if(is.null(group_by)) 'Identity' else group_by)
            qc_style(p, 'scRNA_DataInfo_qc_vln_', rotate_x = isTRUE(input$scRNA_DataInfo_qc_vln_rotate_x))
        }, width=reactive(input$scRNA_DataInfo_qc_vln_fig.width), height=reactive(input$scRNA_DataInfo_qc_vln_fig.height), res=300)

        # FeatureScatter plots
        output$scRNA_DataInfo_qc_scatter <- renderPlot({
            req(input$scRNA_DataInfo_tabs == 'QC')
            Seurat_obj <- Seurat_object()
            if(!qc_ready(Seurat_obj)){
                return(ggplot())
            }
            group_by <- qc_group_by(Seurat_obj)
            req(!isFALSE(group_by)) # wait for the Identity dropdown
            dot_size <- input$scRNA_DataInfo_qc_sc_dot_size
            p1 <- FeatureScatter(Seurat_obj, feature1 = 'nCount_RNA', feature2 = 'percent.mt', group.by = group_by, pt.size = dot_size)
            p2 <- FeatureScatter(Seurat_obj, feature1 = 'nCount_RNA', feature2 = 'nFeature_RNA', group.by = group_by, pt.size = dot_size)

            # no point outline (stroke), so that 'Dot size' really controls the dot size
            no_stroke <- function(sub_p){
                for(j in seq_along(sub_p$layers)){
                    if(inherits(sub_p$layers[[j]]$geom, 'GeomPoint')){
                        sub_p$layers[[j]]$aes_params$stroke <- 0
                    }
                }
                sub_p
            }
            p1 <- no_stroke(p1)
            p2 <- no_stroke(p2)

            # one shared legend (both plots use the same groups); legend dots are drawn larger than the plot dots
            p <- (p1 + p2) + patchwork::plot_layout(guides = 'collect')
            p <- p & guides(colour = guide_legend(title = if(is.null(group_by)) 'Identity' else group_by, override.aes = list(size = 1.2)))
            qc_style(p, 'scRNA_DataInfo_qc_sc_')
        }, width=reactive(input$scRNA_DataInfo_qc_sc_fig.width), height=reactive(input$scRNA_DataInfo_qc_sc_fig.height), res=300)
    ##
}
