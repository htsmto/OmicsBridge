# =============================================================================
# scRNA - Data information UI
# File: modules/scRNA/02_01_02_scRNA_DataInfo_ui.R
# Purpose: Box shown below the UMAP "Plot" and "Settings" boxes in the
#          Overview (UMAP) tab. Tabs: General info / Meta data (Summary,
#          Metadata table) / QC (violin + FeatureScatter).
# Edit this file when: changing the layout of the data information box.
# Server: modules/scRNA/02_01_02_scRNA_DataInfo_server.R
# Note: the tabset ids are used by the server to render the Meta data and QC
#       outputs only after their tab is opened (to save memory and time).
# =============================================================================

scRNA_DataInfo_ui <- function(ns) {
    box(width=12, collapsible = TRUE, status = 'success', title='Data information',
        tabsetPanel(id = ns('scRNA_DataInfo_tabs'),

            # General info
            tabPanel('General info', value = 'General info',
                fluidRow(
                    column(12, h4('')),
                    column(12, verbatimTextOutput(ns('scRNA_DataInfo_general_status'))),
                    column(12, tableOutput(ns('scRNA_DataInfo_general_table')))
                )
            ),

            # Meta data
            tabPanel('Meta data', value = 'Meta data',
                tabsetPanel(id = ns('scRNA_DataInfo_meta_tabs'),

                    # summary of each metadata column
                    tabPanel('Summary', value = 'Summary',
                        fluidRow(
                            column(12, h4('')),
                            column(4, htmlOutput(ns('scRNA_DataInfo_summary_column_ui'))),
                            column(12, verbatimTextOutput(ns('scRNA_DataInfo_summary_status'))),
                            column(12, withSpinner(DT::dataTableOutput(ns('scRNA_DataInfo_summary_table')), type=5, color='#0dc5c1'))
                        )
                    ),

                    # the metadata itself
                    tabPanel('Metadata table', value = 'Metadata table',
                        fluidRow(
                            column(12, h4('')),
                            column(12, radioButtons(ns('scRNA_DataInfo_meta_rows'), 'Rows to show:',
                                choices = c('First 1000 rows (default)' = 'head', 'All rows (may take time and use more memory)' = 'all'),
                                selected = 'head', inline = TRUE)),
                            column(12, withSpinner(DT::dataTableOutput(ns('scRNA_DataInfo_meta_table')), type=5, color='#0dc5c1'))
                        )
                    )
                )
            ),

            # QC
            tabPanel('QC', value = 'QC',
                fluidRow(
                    column(12, h4('')),
                    column(4, htmlOutput(ns('scRNA_DataInfo_qc_identity_ui'))),
                    column(12, verbatimTextOutput(ns('scRNA_DataInfo_qc_status'))),

                    # Violin plot
                    column(10, h5(strong('Violin plot (nFeature_RNA, nCount_RNA, percent.mt)'))),
                    column(2,
                        dropdownButton( h4(strong("Plot Options (violin plot)")),
                        fluidRow(
                            column(6, sliderInput(ns('scRNA_DataInfo_qc_vln_fig.width'), 'Fig width', min=300, max=3000, value=1500, step=10) ),
                            column(6, sliderInput(ns('scRNA_DataInfo_qc_vln_fig.height'), 'Fig height', min=300, max=3000, value=650, step=10) ),
                            column(6, sliderInput(ns('scRNA_DataInfo_qc_vln_XY_label'), 'X/Y label size', min=0.1, max=10, value=3, step=0.1) ),
                            column(6, sliderInput(ns('scRNA_DataInfo_qc_vln_XY_title'), 'X/Y title size', min=0.1, max=10, value=3.5, step=0.1) ),
                            column(6, sliderInput(ns('scRNA_DataInfo_qc_vln_graph_title'), 'Graph title size', min=0.1, max=10, value=4, step=0.1) ),
                            column(6, sliderInput(ns('scRNA_DataInfo_qc_vln_dot_size'), 'Dot size (when dots are shown)', min=0.01, max=3, value=0.1, step=0.01) )
                        ),
                        fluidRow(
                            column(6, materialSwitch(ns('scRNA_DataInfo_qc_vln_show_dots'), 'Show dots', value = FALSE, status = "success") ),
                            column(6, materialSwitch(ns('scRNA_DataInfo_qc_vln_rotate_x'), 'Rotate X labels', value = TRUE, status = "success") )
                        ),
                        circle = FALSE, status = "success", icon = icon("gear"), width = "700px", right = TRUE, tooltip = tooltipOptions(title = "Plot Options (violin plot)")
                        )
                    ),
                    column(12, withSpinner(plotOutput(ns('scRNA_DataInfo_qc_violin'), width = '100%', height = '100%'), type=5, color='#0dc5c1')),

                    # FeatureScatter
                    column(12, h4('')),
                    column(10, h5(strong('FeatureScatter (nCount_RNA vs percent.mt / nCount_RNA vs nFeature_RNA)'))),
                    column(2,
                        dropdownButton( h4(strong("Plot Options (FeatureScatter)")),
                        fluidRow(
                            column(6, sliderInput(ns('scRNA_DataInfo_qc_sc_fig.width'), 'Fig width', min=300, max=3000, value=1500, step=10) ),
                            column(6, sliderInput(ns('scRNA_DataInfo_qc_sc_fig.height'), 'Fig height', min=300, max=3000, value=650, step=10) ),
                            column(6, sliderInput(ns('scRNA_DataInfo_qc_sc_XY_label'), 'X/Y label size', min=0.1, max=10, value=3, step=0.1) ),
                            column(6, sliderInput(ns('scRNA_DataInfo_qc_sc_XY_title'), 'X/Y title size', min=0.1, max=10, value=3.5, step=0.1) ),
                            column(6, sliderInput(ns('scRNA_DataInfo_qc_sc_legend_size'), 'Legend size', min=0.1, max=10, value=3, step=0.1) ),
                            column(6, sliderInput(ns('scRNA_DataInfo_qc_sc_graph_title'), 'Graph title size', min=0.1, max=10, value=4, step=0.1) ),
                            column(6, sliderInput(ns('scRNA_DataInfo_qc_sc_dot_size'), 'Dot size', min=0.01, max=3, value=0.3, step=0.01) )
                        ),
                        helpText('The graph title of each scatter plot is the Pearson correlation between the two variables.'),
                        circle = FALSE, status = "success", icon = icon("gear"), width = "700px", right = TRUE, tooltip = tooltipOptions(title = "Plot Options (FeatureScatter)")
                        )
                    ),
                    column(12, withSpinner(plotOutput(ns('scRNA_DataInfo_qc_scatter'), width = '100%', height = '100%'), type=5, color='#0dc5c1'))
                )
            )
        )
    )
}
