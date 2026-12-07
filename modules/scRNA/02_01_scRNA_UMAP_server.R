# =============================================================================
# scRNA - UMAP Plot Server
# File: modules/scRNA/02_01_scRNA_UMAP_server.R
# Purpose: Loads the selected Seurat object from disk (ReadRDS) and renders
#          a UMAP coloured by cluster identity, cell type, or a metadata column.
#          Returns the loaded Seurat object as a reactive value consumed by
#          all Feature sub-servers.
# Edit this file when: changing the UMAP reduction used (umap vs tsne),
#                       the colour scheme, or how the Seurat object is loaded.
# Libraries required: Seurat (loaded via app.R before this module is called)
# =============================================================================

scRNA_UMAP_server  <- function(input, output, session, Dataset) {
    ## Data loading
        # database
            # Dataset <- data.frame(read.delim('data/Database.tsv', sep='\t', header=T,check.names = FALSE))

        # Umap plot / status
            scRNA_UMAP1_status <- reactiveVal('A Umap plot of the selected dataset will be shown here.')
            scRNA_UMAP1_groupBy_status <- reactiveVal(NULL)
            selected_dataset <- reactiveVal(NULL)
            Seurat_object <- reactiveVal(NULL)

        # flag
            isSelected <- reactiveVal(FALSE)
            DataLoading <- reactiveVal(FALSE)

        # umap
            ggplot_umap <- reactiveVal(NULL)

        # data selection
            observe({
                if(!is.null(input$scRNA_data_select) && input$scRNA_data_select != 'None'){
                    selected_dataset(input$scRNA_data_select)
                }else{
                    selected_dataset(NULL)
                }
            })

        # data loading
            # if 'None' is selected, reset everything. Otherwise, try loading the data of the selected dataset.
            observeEvent(is.null(selected_dataset()) || selected_dataset() == 'None', {
                # reset
                isSelected(FALSE)
                DataLoading(FALSE)
                scRNA_UMAP1_status('A Umap plot of the selected dataset will be shown here.')
                scRNA_UMAP1_groupBy_status(NULL)
                Seurat_object(NULL)
                ggplot_umap(NULL)
            })

            # when a dataset is selected
            observeEvent(selected_dataset(), {
                # flag
                isSelected(TRUE)
                DataLoading(TRUE)
                selected_dataset <- selected_dataset()

                # if the file is not found, show an error message and reset the flag.
                filepath <- Dataset()[Dataset()$Dataset == selected_dataset, ]$Path
                if(!file.exists(filepath)){
                    scRNA_UMAP1_status(paste0('Error: The file for the selected dataset (', selected_dataset, ') is not found. \nPlease check the file path and try again.'))
                    DataLoading(FALSE)
                    return(NULL)
                }

                # try loading scRNA from a RDS file. If there is an error, show an error message and reset the flag.
                # Gated behind a CPU/RAM resource check -- see guardHeavyLoad() in
                # app.R -- since Seurat .rds files are the heaviest load in the app.
                do_load <- function() {
                    tryCatch({
                        scRNA_UMAP1_status(NULL)
                        DataLoading(FALSE)
                        Seurat_object(readRDS(filepath))
                    }, error = function(e){
                        scRNA_UMAP1_status(paste0('Error: Failed to load the file for the selected dataset (', selected_dataset, '). \nPlease check if the file is a valid RDS file and try again.'))
                        DataLoading(FALSE)
                    })
                }
                on_cancel <- function() {
                    DataLoading(FALSE)
                    scRNA_UMAP1_status('Loading cancelled.')
                }
                guardHeavyLoad(session, "confirm_scRNA_load", do_load, on_cancel = on_cancel,
                                what = "this scRNA dataset (.rds)", file_paths = filepath)
            })
            heavyLoadConfirmObserver(input, session, "confirm_scRNA_load")

        # show status
            output$scRNA_UMAP1_status <- renderText({ scRNA_UMAP1_status() })
            output$scRNA_UMAP1_groupBy_status <- renderText({ scRNA_UMAP1_groupBy_status() })

    ##

    ## UMAP plot
        # select group.by
            output$scRNA_UMAP1_groupBy <- renderUI({
                Seurat_obj <- Seurat_object()
                
                # check if Seurat object is loaded
                if(!is.null(Seurat_obj)){
                    meta <- Seurat_obj@meta.data
                    selectInput(session$ns('scRNA_UMAP1_groupBy'), 'Colour by:', c('None'='None', colnames(meta)[!(colnames(meta) %in% c('percent.mt', 'nCount_RNA', 'nFeature_RNA', 'orig.ident'))]), selected = 'seurat_clusters' )
                }else{
                    selectInput(session$ns('scRNA_UMAP1_groupBy'), 'Colour by:', c('--Select a dataset first--'='None') )
                }
            })

        # when highlighting a specific group
            # colour pickers (depend only on the switch, so the chosen colours are kept when "Colour by" changes)
            output$scRNA_UMAP1_highlight_group_select <- renderUI({
                if(!isTRUE(input$scRNA_UMAP1_highlight_group)){
                    return(NULL)
                }
                fluidRow(
                    column(6, colourpicker::colourInput(session$ns('scRNA_UMAP1_highlight_group_background'), 'Colour (background)', value='gray') ),
                    column(6, colourpicker::colourInput(session$ns('scRNA_UMAP1_highlight_group_highlight'), 'Colour (highlighted group)', value='red') )
                )
            })

            # selectable table of the groups (multiple selection)
            UMAP1_highlight_group_names <- reactiveVal(NULL)
            output$scRNA_UMAP1_highlight_group_table <- renderDataTable({
                Seurat_obj <- Seurat_object()

                # the switch should be on
                if(!isTRUE(input$scRNA_UMAP1_highlight_group)){
                    UMAP1_highlight_group_names(NULL)
                    return(NULL)
                }

                # a dataset should be loaded
                if(is.null(Seurat_obj)){
                    UMAP1_highlight_group_names(NULL)
                    tmp <- data.frame('Group name'='Please select a dataset first.', check.names = FALSE, stringsAsFactors = FALSE)
                    return(datatable( tmp, selection = 'none', options = list(scrollX = TRUE, scrollY=TRUE, dom = 't'), rownames = FALSE))
                }

                # "Colour by" should be set
                if(is.null(input$scRNA_UMAP1_groupBy) || input$scRNA_UMAP1_groupBy == 'None'){
                    UMAP1_highlight_group_names(NULL)
                    tmp <- data.frame('Group name'='Set the "Colour by" option first', check.names = FALSE, stringsAsFactors = FALSE)
                    return(datatable( tmp, selection = 'none', options = list(scrollX = TRUE, scrollY=TRUE, dom = 't'), rownames = FALSE))
                }

                groups <- as.character(Seurat_obj@meta.data[,input$scRNA_UMAP1_groupBy])
                groups <- unique(groups[!is.na(groups)])

                # too many categories (same threshold as the plot)
                if(length(groups) > 60){
                    UMAP1_highlight_group_names(NULL)
                    tmp <- data.frame('Group name'='Too many groups. Probably this is not a categorical variable. Please select another "Colour by" option.', check.names = FALSE, stringsAsFactors = FALSE)
                    return(datatable( tmp, selection = 'none', options = list(scrollX = TRUE, scrollY=TRUE, dom = 't'), rownames = FALSE))
                }

                # when the groups can be converted to numeric, sort them as numeric. Otherwise, sort them as character.
                suppressWarnings({
                    groups_vals <- as.numeric(groups)
                })
                if(all(!is.na(groups_vals))){
                    groups <- groups[order(groups_vals)]
                }else{
                    groups <- sort(groups)
                }

                UMAP1_highlight_group_names(groups)
                datatable( data.frame('Group name'=groups, check.names = FALSE, stringsAsFactors = FALSE), selection = list(mode='multiple'), options = list(scrollX = TRUE, scrollY=TRUE), rownames = FALSE)
            })

        # umap object
            observe({
                # data should be loaded
                if(is.null(Seurat_object())){
                    ggplot_umap(NULL)
                    return(NULL)
                }

                # get umap tmp data
                Seurat_obj <- Seurat_object()

                # when no group.by variable is selected, just show the original UMAP plot. Colour is gray.
                if(is.null(input$scRNA_UMAP1_groupBy) || input$scRNA_UMAP1_groupBy == 'None'){
                    p_tmp <- DimPlot(Seurat_obj,reduction = "umap")

                    # show a gray plot
                    scRNA_UMAP1_status('Please select a grouping variable to colour the UMAP plot. ("Colour by" option)')
                    p1 <- ggplot(p_tmp$data, aes(x = .data[[colnames(p_tmp$data)[1]]], y = .data[[colnames(p_tmp$data)[2]]]))
                    p1 <- p1+ geom_point(color='#827f7f', size=input$scRNA_umap1_graph_dot_size)
                    
                }else if( length(unique(Seurat_obj@meta.data[,input$scRNA_UMAP1_groupBy])) > 60 ){ # when there are too many categories in the selected group
                    scRNA_UMAP1_status("Too many categories in the selected group. Probably this is not a categorical variable. Please select another group.")
                    scRNA_UMAP1_groupBy_status("Too many categories in the selected group. Probably this is not a categorical variable.  \nPlease select another group.")
                    p_tmp <- DimPlot(Seurat_obj,reduction = "umap")
                    p1 <-ggplot(p_tmp$data, aes(x = .data[[colnames(p_tmp$data)[1]]], y = .data[[colnames(p_tmp$data)[2]]]))
                    p1 <- p1+ geom_point(color='#827f7f', size=input$scRNA_umap1_graph_dot_size)
                    
                }else{
                    # if it is okay
                    scRNA_UMAP1_status(NULL)
                    p_tmp <- DimPlot(Seurat_obj,reduction = "umap",group.by = c(input$scRNA_UMAP1_groupBy))

                    # if highlight a specific group
                    if(input$scRNA_UMAP1_highlight_group){
                        
                        # groups selected in the table (multiple selection)
                        selected_groups <- UMAP1_highlight_group_names()[input$scRNA_UMAP1_highlight_group_table_rows_selected]
                        selected_groups <- selected_groups[!is.na(selected_groups)]

                        # when no group is selected
                        if(length(selected_groups) == 0){
                            scRNA_UMAP1_groupBy_status('Please select a group(s) to highlight from the table.')
                            p1 <- ggplot(p_tmp$data, aes(x = .data[[colnames(p_tmp$data)[1]]], y = .data[[colnames(p_tmp$data)[2]]]))
                            p1 <- p1+ geom_point(color='#827f7f', size=input$scRNA_umap1_graph_dot_size)

                        }else{ # when one or more groups are selected
                            scRNA_UMAP1_groupBy_status(NULL)
                            col_background <- if(is.null(input$scRNA_UMAP1_highlight_group_background)) 'gray' else input$scRNA_UMAP1_highlight_group_background
                            col_highlight <- if(is.null(input$scRNA_UMAP1_highlight_group_highlight)) 'red' else input$scRNA_UMAP1_highlight_group_highlight
                            p_tmp_data <- p_tmp$data
                            p_tmp_data$is_highlighted <- as.character(p_tmp_data[,colnames(p_tmp_data)[3]]) %in% as.character(selected_groups)
                            p_tmp_data$col <- ifelse(p_tmp_data$is_highlighted, col_highlight, col_background)
                            p1 <- ggplot(p_tmp_data, aes(x = .data[[colnames(p_tmp_data)[1]]], y = .data[[colnames(p_tmp_data)[2]]]))
                            p1 <- p1 + geom_point(size=input$scRNA_umap1_graph_dot_size, aes(color=col), data=p_tmp_data[!p_tmp_data$is_highlighted,])
                            p1 <- p1 + geom_point(size=input$scRNA_umap1_graph_dot_size, aes(color=col), data=p_tmp_data[p_tmp_data$is_highlighted,]) + scale_color_identity()
                            p1 <- p1 + ggtitle(paste0(input$scRNA_UMAP1_groupBy, ' – ', paste(selected_groups, collapse = ', ')))
                        }
                    }else{
                        scRNA_UMAP1_groupBy_status(NULL)
                        p1 <- ggplot(p_tmp$data, aes(x = .data[[colnames(p_tmp$data)[1]]], y = .data[[colnames(p_tmp$data)[2]]], color = .data[[colnames(p_tmp$data)[3]]])) + geom_point(size=input$scRNA_umap1_graph_dot_size)
                    }

                }


                # other settings
                p1 <- p1 + theme(axis.text = element_text(size=input$scRNA_umap1_XY_label), axis.title = element_text(size=input$scRNA_umap1_XY_title))
                p1 <- p1 + theme(legend.text = element_text(size=input$scRNA_umap1_legend_size), legend.title = element_text(size=input$scRNA_umap1_legend_size))
                p1 <- p1 + theme(plot.title = element_text(size=input$scRNA_umap1_graph_title)) 
                p1 <- p1 + theme(panel.grid.major = element_line(linewidth = 0.1), panel.grid.minor = element_line(linewidth = 0.05))  
                p1 <- p1 + theme(axis.ticks = element_line(linewidth=0.1)) + theme(axis.ticks.length = unit(0.5, "pt"))
                p1 <- p1 + theme(legend.key.size=unit(0.01, 'mm'))

                # white background
                if(input$scRNA_umap1_white_background){
                    p1 <- p1 + theme(panel.grid = element_blank(), panel.border=element_blank(), axis.line = element_line(color='black', linewidth=0.1))
                    p1 <- p1 + theme(panel.background = element_rect(fill="white", size=0))
                    p1 <- p1 + theme(panel.grid.major = element_blank(), panel.grid.minor = element_blank())
                }                

                # update reactive value
                ggplot_umap(p1)
            })

        # render UMAP plot
            output$scRNA_UMAP1 <- renderPlot({
                # when data is loading
                if(DataLoading()){
                    return(ggplot())
                }else{
                    if(is.null(ggplot_umap())){
                        return(ggplot())
                    }else{
                        return(ggplot_umap())
                    }
                }
            },  width=reactive(input$scRNA_umap1_fig.width), height=reactive(input$scRNA_umap1_fig.height), res=300)
    ##

    ## export an Seurat object
        return(Seurat_object)

    ##
}
