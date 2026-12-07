---
hide:
  - toc
---

# Function Reference (Supplementary Table)

This page lists every function/output currently available in OmicsBridge (v1.4.0), grouped by section and sub-section, with its output type, purpose, underlying method, and any usage notes. It was prepared as a supplementary table in response to reviewer feedback. Rows are colour-coded by **Section**.

[Download the original table (.xlsx) &rarr;](downloads/OmicsBridge_Function_Reference.xlsx){ .md-button }

<div class="func-ref-wrap" markdown="0">
<table class="func-ref-table">
<colgroup>
<col style="width:3%;">
<col style="width:10%;">
<col style="width:11%;">
<col style="width:11%;">
<col style="width:7%;">
<col style="width:15%;">
<col style="width:15%;">
<col style="width:15%;">
<col style="width:13%;">
</colgroup>
<thead><tr>
<th>#</th>
<th>Section</th>
<th>Sub-section</th>
<th>Function Name</th>
<th>Output Type</th>
<th>Output Detail</th>
<th>Example Purpose</th>
<th>Method</th>
<th>Note</th>
</tr></thead>
<tbody>
<tr class="sec-1">
<td class="col-num">1</td>
<td>Database and Data Upload</td>
<td>Database</td>
<td>Browse Database (Browse/Edit/Delete)</td>
<td>-</td>
<td>Editable table of all datasets</td>
<td>Browse, filter, edit, delete dataset entries</td>
<td>No special library. Built-in R functions read and save the table; the DT library displays it as an editable table.</td>
<td>Deleting a row also deletes its file from disk.</td>
</tr>
<tr class="sec-1">
<td class="col-num">2</td>
<td>Database and Data Upload</td>
<td>Data upload</td>
<td>Upload New Dataset</td>
<td>-</td>
<td>New dataset registered + file saved</td>
<td>Upload a new dataset with metadata</td>
<td>No special library. Built-in R functions read and check the uploaded file before saving it to the registry.</td>
<td>Gene column must be &quot;id&quot;; count samples need Group_RepX naming.</td>
</tr>
<tr class="sec-2">
<td class="col-num">3</td>
<td>Count &amp; Comparison Data Overview</td>
<td>Overview and Analysis &gt; Data Table</td>
<td>Show the Data Table</td>
<td>Table</td>
<td>The dataset&#x27;s table/excel sheet. Optionally normalised (CPM/TPM/FPKM); interactive DT table</td>
<td>View raw or normalised expression values for a Count Table dataset before further analysis</td>
<td>No special library for CPM. TPM/FPKM use a bespoke gene-length lookup (GENCODE v41 annotation) joined by human gene symbol.</td>
<td>TPM/FPKM only support human genes currently (gene length keyed by human gene symbol); genes without a match are skipped and reported. CPM works for any species.</td>
</tr>
<tr class="sec-2">
<td class="col-num">4</td>
<td>Count &amp; Comparison Data Overview</td>
<td>Overview and Analysis &gt; Plot &amp; Downstream Analysis</td>
<td>Main Plot</td>
<td>Scatter plot</td>
<td>Interactive scatter/volcano plot + companion bar plot; downloadable tables of highlighted or filtered genes</td>
<td>Visualise and highlight significant or gene-set-matched hits in a comparison dataset (e.g. DEGs, CRISPR screen hits)</td>
<td>Uses ggplot2 to draw the plot; the highlighting/filtering logic is custom R code, no special library.</td>
<td>Only used with &quot;Comparison data&quot;. Genes can be highlighted manually, by threshold filter, from MSigDB HALLMARK/custom gmt pathways, or from custom gene sets.</td>
</tr>
<tr class="sec-2">
<td class="col-num">5</td>
<td>Count &amp; Comparison Data Overview</td>
<td>Overview and Analysis &gt; Plot &amp; Downstream Analysis</td>
<td>Main Plot</td>
<td>Bar plot</td>
<td>Bar chart of the currently highlighted/filtered genes</td>
<td>Compare and rank highlighted genes&#x27; exact scores more precisely than reading them off the scatter plot</td>
<td>Uses ggplot2 to draw the plot; no other special library.</td>
<td>Shares the same highlight source as the Scatter Plot tab; updates automatically when the highlighted genes change.</td>
</tr>
<tr class="sec-2">
<td class="col-num">6</td>
<td>Count &amp; Comparison Data Overview</td>
<td>Overview and Analysis &gt; Swarm plot</td>
<td>Swarm plot</td>
<td>Swarm plot</td>
<td>Swarm plot of selected genes&#x27; expression across samples/replicate groups; companion &quot;Expression scores&quot; table (downloadable)</td>
<td>Compare expression levels of genes of interest across replicate groups</td>
<td>Uses ggplot2 (with ggbeeswarm) to draw the plot; no other special library.</td>
<td>Can reorder/select groups, exclude specific samples, switch to log2 scale, and choose a colour palette or a single flat colour.</td>
</tr>
<tr class="sec-2">
<td class="col-num">7</td>
<td>Count &amp; Comparison Data Overview</td>
<td>Overview and Analysis &gt; Gene correlation</td>
<td>Pair-wise gene expression correlation</td>
<td>Cluster heatmap</td>
<td>Clustered heatmap of pairwise correlations across all input genes</td>
<td>See at a glance which of several genes of interest correlate with each other</td>
<td>Correlation computed with Hmisc::rcorr (Pearson/Spearman); heatmap drawn with ggplot2, genes ordered by hierarchical clustering. scatter plot drawn with ggplot2.</td>
<td>Shown by default, until a specific gene pair is selected in the correlation table.</td>
</tr>
<tr class="sec-2">
<td class="col-num">8</td>
<td>Count &amp; Comparison Data Overview</td>
<td>Overview and Analysis &gt; Gene correlation</td>
<td>Two genes correlation investigation</td>
<td>Scatter plot</td>
<td>Scatter plot of expression values for one selected gene pair, with optional regression line</td>
<td>Inspect the relationship between two specific genes in detail</td>
<td></td>
<td>Points can be coloured by sample group or a single flat colour.</td>
</tr>
<tr class="sec-2">
<td class="col-num">9</td>
<td>Count &amp; Comparison Data Overview</td>
<td>Overview and Analysis &gt; Heatmap</td>
<td>Expression Pattern Analysis and Cluster Heatmap</td>
<td>Cluster heatmap</td>
<td>Standardised (z-score) expression heatmap of selected genes across samples, with gene clustering; downloadable &quot;Expression scores&quot; table</td>
<td>Visualise expression patterns of a gene set across samples/conditions at a glance</td>
<td>ggplot2 draws the heatmap; base R hierarchical clustering groups the genes.</td>
<td>Dragging rows in the sample table reorders the heatmap&#x27;s Y-axis sample order. Selecting a cluster number shows which genes fall into it.</td>
</tr>
<tr class="sec-2">
<td class="col-num">10</td>
<td>Count &amp; Comparison Data Overview</td>
<td>Overview and Analysis &gt; PCA plot</td>
<td>PCA plot</td>
<td>PCA/tSNE/UMAP plot</td>
<td>2D scatter plot of samples (PCA, t-SNE, or UMAP), coloured by group; selecting points lists their sample names</td>
<td>See how samples cluster or separate overall, e.g. by treatment or replicate group</td>
<td>PCA via base R prcomp; t-SNE via Rtsne; UMAP via the umap package (user-selectable).</td>
<td>&quot;Hide labels&quot; and &quot;Colour by groups&quot; toggle point styling; brush-select points on the plot to list their sample names below it.</td>
</tr>
<tr class="sec-2">
<td class="col-num">11</td>
<td>Count &amp; Comparison Data Overview</td>
<td>Downstream analysis &gt; ORA: GO/KEGG analysis</td>
<td>ORA analysis</td>
<td>Result table</td>
<td>Full ORA results table (terms, gene counts, p-values); downloadable</td>
<td>Get the complete list of enriched GO/KEGG terms for inspection or export</td>
<td>clusterProfiler runs the enrichment (enrichGO/enrichKEGG); results shown as a plain table. ggplot2 draws a custom bar and bubble plot from the results. ggraph draws a custom network layout from the results.</td>
<td>Gene symbols only; ENSEMBL IDs not supported.</td>
</tr>
<tr class="sec-2">
<td class="col-num">12</td>
<td>Count &amp; Comparison Data Overview</td>
<td>Downstream analysis &gt; ORA: GO/KEGG analysis</td>
<td>ORA analysis</td>
<td>Bar plot</td>
<td>Bar plot of enriched terms, showing gene count and p-value</td>
<td>Quickly compare top enriched terms by significance and gene count</td>
<td>clusterProfiler runs the enrichment (enrichGO/enrichKEGG); results shown as a plain table. ggplot2 draws a custom bar and bubble plot from the results. ggraph draws a custom network layout from the results.</td>
<td>Number of terms shown, font sizes, colours, and background are adjustable.</td>
</tr>
<tr class="sec-2">
<td class="col-num">13</td>
<td>Count &amp; Comparison Data Overview</td>
<td>Downstream analysis &gt; ORA: GO/KEGG analysis</td>
<td>ORA analysis</td>
<td>Bubble plot</td>
<td>Bubble plot of enriched terms, showing gene ratio per term</td>
<td>Alternative view emphasising the proportion of detected genes per term, not just p-value</td>
<td>clusterProfiler runs the enrichment (enrichGO/enrichKEGG); results shown as a plain table. ggplot2 draws a custom bar and bubble plot from the results. ggraph draws a custom network layout from the results.</td>
<td>Number of terms shown, font sizes, colours, and background are adjustable.</td>
</tr>
<tr class="sec-2">
<td class="col-num">14</td>
<td>Count &amp; Comparison Data Overview</td>
<td>Downstream analysis &gt; ORA: GO/KEGG analysis</td>
<td>ORA analysis</td>
<td>Network plot</td>
<td>Network diagram linking top enriched terms to their detected genes</td>
<td>See which genes drive multiple enriched terms at once</td>
<td>clusterProfiler runs the enrichment (enrichGO/enrichKEGG); results shown as a plain table. ggplot2 draws a custom bar and bubble plot from the results. ggraph draws a custom network layout from the results.</td>
<td>Only the top terms are shown; may need a wider figure to render without errors.</td>
</tr>
<tr class="sec-2">
<td class="col-num">15</td>
<td>Count &amp; Comparison Data Overview</td>
<td>Downstream analysis &gt; GSEA analysis</td>
<td>GSEA analysis</td>
<td>Result table</td>
<td>GSEA results table (pathway, p-value, adjusted p-value, ES, NES, gene set size); downloadable</td>
<td>Get the full list of enriched pathways with statistics for export</td>
<td>fgsea runs the enrichment on a ranked gene list. fgsea results plotted with ggplot2.</td>
<td>Selecting a non-numeric ranking column causes an error.</td>
</tr>
<tr class="sec-2">
<td class="col-num">16</td>
<td>Count &amp; Comparison Data Overview</td>
<td>Downstream analysis &gt; GSEA analysis</td>
<td>GSEA analysis</td>
<td>Line plot</td>
<td>GSEA enrichment plot (running score line) for one selected pathway</td>
<td>Visually inspect the enrichment profile of a pathway of interest</td>
<td>fgsea runs the enrichment on a ranked gene list. fgsea results plotted with ggplot2.</td>
<td>Line colours and font sizes are adjustable.</td>
</tr>
<tr class="sec-2">
<td class="col-num">17</td>
<td>Count &amp; Comparison Data Overview</td>
<td>Downstream analysis &gt; TF activity inference</td>
<td>TF activity inference</td>
<td>Bar plot</td>
<td>Bar plot of TF activity scores (positive = activated in treatment vs control)</td>
<td>See which transcription factors are most activated/repressed between two conditions</td>
<td>decoupleR&#x27;s run_ulm estimates TF activity from a DESeq2 &#x27;stat&#x27; column; ggplot2 draws the bar plot.</td>
<td>Only works with DESeq2-processed RNA-seq comparison data.</td>
</tr>
<tr class="sec-2">
<td class="col-num">18</td>
<td>Count &amp; Comparison Data Overview</td>
<td>Downstream analysis &gt; TF activity inference</td>
<td>TF activity inference</td>
<td>Result table</td>
<td>Table of TFs with their activity scores and statistics; downloadable</td>
<td>Export the full list of inferred TF activities for further analysis</td>
<td>decoupleR&#x27;s run_ulm estimates TF activity from a DESeq2 &#x27;stat&#x27; column; ggplot2 draws the bar plot.</td>
<td>Only works with DESeq2-processed RNA-seq comparison data.</td>
</tr>
<tr class="sec-3">
<td class="col-num">19</td>
<td>Compare Across Datasets</td>
<td>Analysis &gt; Get the overlap</td>
<td>Cross-dataset overlap investigation</td>
<td>Bar plot</td>
<td>Table of how often each gene ranks in the top/bottom X% across datasets, plus a per-gene bar plot</td>
<td>Find genes that consistently show up as top/bottom hits across many experiments</td>
<td>No special library. Custom R ranking/counting logic; ggplot2 draws the bar/scatter plot.</td>
<td>Manual colour-range and Y-axis-range overrides available, in addition to auto-scaling.</td>
</tr>
<tr class="sec-3">
<td class="col-num">20</td>
<td>Compare Across Datasets</td>
<td>Analysis &gt; Compare one gene</td>
<td>Cross-dataset gene investigation</td>
<td>Bar plot / Scatter plot</td>
<td>Bar plot or scatter plot comparing one score across datasets for chosen genes, plus the underlying data table</td>
<td>See whether a specific gene&#x27;s effect size/direction is consistent or experiment-specific across datasets</td>
<td>No special library. Custom R ranking/counting logic; ggplot2 draws the bar/scatter plot.</td>
<td>Switch between Bar plot and Scatter plot via &quot;Plot type&quot;; manual colour-range and Y-axis-range overrides available.</td>
</tr>
<tr class="sec-4">
<td class="col-num">21</td>
<td>Integrate Two Datasets</td>
<td>Side by Side comparison</td>
<td>Side by Side comparison</td>
<td>side-by-side Scatter plot</td>
<td>Two side-by-side scatter plots (Data1, Data2), with genes selected on one mapped/highlighted on the other; downloadable overlap-genes table</td>
<td>See how genes of interest identified in one dataset behave in a second, comparable dataset</td>
<td>No special library. Custom R gene-mapping logic; ggplot2 draws the plots.</td>
<td>Gene-name column must be &quot;id&quot; in both datasets for merging. Genes absent from the other dataset won&#x27;t highlight.</td>
</tr>
<tr class="sec-4">
<td class="col-num">22</td>
<td>Integrate Two Datasets</td>
<td>Integration Plot</td>
<td>Integration Plot</td>
<td>Scatter plot</td>
<td>Merged scatter plot (Data1 vs Data2 scores, optional 3rd colour variable); downloadable filtered/selected gene tables</td>
<td>Directly compare a score (e.g. LFC) between two datasets in one plot, e.g. to assess concordance</td>
<td>No special library. ggplot2 draws the plot.</td>
<td>Optional y=x / y=-x reference lines. Gene-set filter supports HALLMARK (human/mouse) and custom (uploaded gmt or registered gene sets).</td>
</tr>
<tr class="sec-5">
<td class="col-num">23</td>
<td>Clinical Data Analysis</td>
<td>Data View</td>
<td>Data View and metadata edit</td>
<td>Table</td>
<td>Cohort metadata summary + 4 raw data tables (gene expression, survival, meta data, mutation); metadata is directly editable</td>
<td>Pick a patient cohort and inspect its underlying data before analysis</td>
<td>No special library. Built-in R read/filter; DT for the tables.</td>
<td>Gene expression table shows only the first 1000 rows by default. Metadata columns can be added/deleted in-app.</td>
</tr>
<tr class="sec-5">
<td class="col-num">24</td>
<td>Clinical Data Analysis</td>
<td>Survival analysis &gt; Kaplan–Meier curve</td>
<td>Survival analysis</td>
<td>Kaplan–Meier curve</td>
<td>Kaplan-Meier survival curve comparing user-defined high/low expression groups, with p-value and hazard ratio</td>
<td>Test whether a gene&#x27;s expression level is associated with patient survival</td>
<td>survival/survminer packages (Surv, survfit, ggsurvplot); Cox model for hazard ratio.</td>
<td>Groups can be split by median, top/bottom 25%, custom %, or manually by sample name.</td>
</tr>
<tr class="sec-5">
<td class="col-num">25</td>
<td>Clinical Data Analysis</td>
<td>Survival analysis &gt; Expression distribution</td>
<td>Gene expression distribution check</td>
<td>Histogram</td>
<td>Distribution of the selected gene&#x27;s expression across the cohort</td>
<td>Sanity-check the expression distribution before choosing a group-split threshold</td>
<td>No special library. ggplot2 draws the histogram.</td>
<td>Helps decide an appropriate splitting criterion.</td>
</tr>
<tr class="sec-5">
<td class="col-num">26</td>
<td>Clinical Data Analysis</td>
<td>Gene correlation</td>
<td>Pair-wise gene expression correlation</td>
<td>Cluster heatmap</td>
<td>Clustered heatmap of pairwise correlations across all input genes in the cohort</td>
<td>See at a glance which of several genes of interest correlate with each other in patients</td>
<td>Correlation via Hmisc::rcorr (Pearson/Spearman); heatmap via ggplot2, hierarchical clustering. scatter plot via ggplot2.</td>
<td>Shown by default until a specific gene pair is selected.</td>
</tr>
<tr class="sec-5">
<td class="col-num">27</td>
<td>Clinical Data Analysis</td>
<td>Gene correlation</td>
<td>Two genes correlation investigation</td>
<td>Scatter plot</td>
<td>Scatter plot of expression values for one selected gene pair, with optional regression line</td>
<td>Inspect the relationship between two specific genes in detail</td>
<td>Correlation via Hmisc::rcorr (Pearson/Spearman); heatmap via ggplot2, hierarchical clustering. scatter plot via ggplot2.</td>
<td>Same multi-gene pairwise pattern as Count &amp; Comparison Data Overview&#x27;s Gene correlation.</td>
</tr>
<tr class="sec-5">
<td class="col-num">28</td>
<td>Clinical Data Analysis</td>
<td>Mutation analysis &gt; Frequency Plot</td>
<td>Mutation frequency analysis</td>
<td>Bar plot</td>
<td>Frequency Plot: bar plot of mutation count/percentage per gene across the cohort</td>
<td>See which genes are most frequently mutated in a cohort</td>
<td>No special library. Base R mutation frequency tally; ggplot2 draws the bar plot.</td>
<td>Number of genes shown is adjustable.</td>
</tr>
<tr class="sec-5">
<td class="col-num">29</td>
<td>Clinical Data Analysis</td>
<td>Mutation analysis &gt; Survival Analysis</td>
<td>Mutation survival analysis</td>
<td>Kaplan–Meier curve</td>
<td>Kaplan-Meier curve comparing wild-type vs. mutant patients for a selected gene</td>
<td>Test whether mutation status of a gene is associated with survival</td>
<td>survival/survminer packages.</td>
<td>Part of the same Mutation analysis feature, in its own results tab.</td>
</tr>
<tr class="sec-5">
<td class="col-num">30</td>
<td>Clinical Data Analysis</td>
<td>Mutation analysis &gt; Gene expression compare</td>
<td>Mutation and gene expression investigation</td>
<td>Box/Violin/Swarm plot</td>
<td>Expression of a chosen gene compared between wild-type and mutant patients</td>
<td>See whether a mutation is associated with expression changes in another gene</td>
<td>No special library. ggplot2/ggbeeswarm draw the plot.</td>
<td>Plot type selectable: Box, Violin, Swarm, or Violin+Swarm.</td>
</tr>
<tr class="sec-5">
<td class="col-num">31</td>
<td>Clinical Data Analysis</td>
<td>Gene expression across subtypes</td>
<td>Gene expression across subtypes</td>
<td>Box/Violin/Swarm plot</td>
<td>Gene expression compared across patient metadata subgroups, with statistical test results</td>
<td>Compare a gene&#x27;s expression across clinical subtypes (e.g. tumour stage, treatment group)</td>
<td>No special library. Wilcoxon (2 groups) or Kruskal-Wallis (3+ groups) test; ggplot2/ggbeeswarm for plotting.</td>
<td>Can restrict to exactly two subtypes. Plot type selectable: Box, Violin, Swarm, or Violin+Swarm.</td>
</tr>
<tr class="sec-5">
<td class="col-num">32</td>
<td>Clinical Data Analysis</td>
<td>Signature analysis &gt; Survival Analysis</td>
<td>Signature survival analysis</td>
<td>Kaplan–Meier curve</td>
<td>Kaplan-Meier curve comparing high/low signature-score patients</td>
<td>Test whether a gene set&#x27;s activity score is associated with survival</td>
<td>GSVA or ssGSEA (GSVA package) for scoring; survival/survminer for the curve. ggplot2 draws the plot and the histogram.</td>
<td>Groups split by median, top/bottom 25%, or custom %.</td>
</tr>
<tr class="sec-5">
<td class="col-num">33</td>
<td>Clinical Data Analysis</td>
<td>Signature analysis &gt; Score Comparison</td>
<td>Signature score across subtypes</td>
<td>Box/Violin/Swarm plot</td>
<td>Signature score compared across a chosen metadata subgroup</td>
<td>Compare pathway/signature activity across clinical subtypes</td>
<td>GSVA or ssGSEA (GSVA package) for scoring; survival/survminer for the curve. ggplot2 draws the plot and the histogram.</td>
<td>Can restrict to exactly two subtypes.</td>
</tr>
<tr class="sec-5">
<td class="col-num">34</td>
<td>Clinical Data Analysis</td>
<td>Signature analysis &gt; Distirbution</td>
<td>Signature score distribution</td>
<td>Histogram</td>
<td>Distribution of signature scores across the cohort</td>
<td>Sanity-check the score distribution before choosing a group-split threshold</td>
<td>GSVA or ssGSEA (GSVA package) for scoring; survival/survminer for the curve. ggplot2 draws the plot and the histogram.</td>
<td>Helps decide an appropriate splitting criterion.</td>
</tr>
<tr class="sec-5">
<td class="col-num">35</td>
<td>Clinical Data Analysis</td>
<td>Deconvolution</td>
<td>Run deconvolution</td>
<td>Table</td>
<td>Table of estimated immune/stromal cell-type abundance scores per sample</td>
<td>Estimate immune cell composition from bulk RNA-seq for a cohort</td>
<td>MCPcounter or xCell packages (user-selectable).</td>
<td>Results feed the Heatmap/Barplot, Correlation with genes, and Association with mutations features below.</td>
</tr>
<tr class="sec-5">
<td class="col-num">36</td>
<td>Clinical Data Analysis</td>
<td>Deconvolution &gt; Heatmap/Barplot</td>
<td>Deconvolution Heatmap</td>
<td>Cluster heatmap</td>
<td>Heatmap of cell-type abundance across selected samples</td>
<td>Visualise immune composition patterns across samples/subtypes at a glance</td>
<td>No special library. ggplot2 draws the heatmap.</td>
<td></td>
</tr>
<tr class="sec-5">
<td class="col-num">37</td>
<td>Clinical Data Analysis</td>
<td>Deconvolution &gt; Heatmap/Barplot</td>
<td>Deconvolution stacked bar plot</td>
<td>Bar plot</td>
<td>Bar plot of cell-type abundance across selected samples</td>
<td>Compare immune cell-type proportions between samples</td>
<td>No special library. ggplot2 draws the heatmap.</td>
<td>&quot;Percentile plot&quot; option switches to percentile-scaled values.</td>
</tr>
<tr class="sec-5">
<td class="col-num">38</td>
<td>Clinical Data Analysis</td>
<td>Deconvolution &gt; Correlation with genes</td>
<td>Correlation with genes</td>
<td>Scatter plot</td>
<td>Scatter plot + correlation table relating gene expression to one cell type&#x27;s abundance</td>
<td>Test whether a gene&#x27;s expression tracks with a specific immune cell type&#x27;s abundance</td>
<td>Correlation via base R cor.test (Pearson/Spearman); ggplot2 for the scatter plot.</td>
<td>Table downloadable.</td>
</tr>
<tr class="sec-5">
<td class="col-num">39</td>
<td>Clinical Data Analysis</td>
<td>Deconvolution &gt; Association with mutations</td>
<td>Association with mutations</td>
<td>Box/Violin/Swarm plot</td>
<td>Statistical test table + plot comparing one cell type&#x27;s abundance between mutant and wild-type patients for each gene</td>
<td>See whether mutations in a gene are associated with the abundance of a specific immune cell type</td>
<td>No special library. Wilcoxon rank-sum test (base R); ggplot2/ggbeeswarm for plotting.</td>
<td>Plot type selectable: Box, Violin, Swarm, or Violin+Swarm. Mutant samples can be split by amino acid change (swarm plot). Table downloadable.</td>
</tr>
<tr class="sec-5">
<td class="col-num">40</td>
<td>Clinical Data Analysis</td>
<td>Compare cohorts &gt; Mutation Frequency</td>
<td>Cross-cohort Mutation frequency analysis</td>
<td>Bar plot</td>
<td>Bar plot comparing mutation frequency (count or %) for a gene across multiple cohorts</td>
<td>See whether a gene is more frequently mutated in some cancer cohorts than others</td>
<td>No special library. Base R tally; ggplot2 draws the  plot.</td>
<td>No cohort selection needed beforehand — this analysis picks its own cohorts.</td>
</tr>
<tr class="sec-5">
<td class="col-num">41</td>
<td>Clinical Data Analysis</td>
<td>Compare cohorts &gt; Gene expression</td>
<td>Cross-cohort Gene expression analysis</td>
<td>Box plot</td>
<td>Box plot comparing a gene&#x27;s expression levels across multiple cohorts</td>
<td>See whether a gene&#x27;s expression level differs systematically between cancer types</td>
<td>No special library. Base R tally; ggplot2 draws the  plot.</td>
<td>Can take several minutes for many cohorts (e.g. all TCGA).</td>
</tr>
<tr class="sec-5">
<td class="col-num">42</td>
<td>Clinical Data Analysis</td>
<td>COSMIC</td>
<td>Cancer Gene Census (COSMIC)</td>
<td>Table</td>
<td>Table of input genes matching the COSMIC Cancer Gene Census, with their annotation</td>
<td>Check whether candidate genes are known cancer predisposition genes</td>
<td>No special library. Table lookup against a bundled COSMIC reference file.</td>
<td>If no genes match, the full reference database is shown instead.</td>
</tr>
<tr class="sec-5">
<td class="col-num">43</td>
<td>Clinical Data Analysis</td>
<td>Upload data</td>
<td>Manage the cohort database</td>
<td>-</td>
<td>Editable registry of all cohorts; upload form for new cohorts with live previews</td>
<td>Upload your own cohort (expression, survival, metadata, optional mutation data), or edit/delete existing ones</td>
<td>No special library. Built-in R read/write/validation for the 4 file types.</td>
<td>Sample-ID column must be named &quot;sample&quot;, gene column &quot;id&quot;. Deleting a cohort is permanent.</td>
</tr>
<tr class="sec-6">
<td class="col-num">44</td>
<td>scRNAseq Analysis</td>
<td>Overview (UMAP)</td>
<td>Overview UMAP plot</td>
<td>UMAP plot</td>
<td>UMAP scatter plot of all cells, coloured by cluster or a chosen metadata column, with optional highlighting of one or more selected groups</td>
<td>Get a quick overview of a scRNA dataset&#x27;s cell clusters or cell types, or highlight groups of interest</td>
<td>No special library beyond Seurat (for the stored UMAP coordinates); ggplot2 draws the scatter plot.</td>
<td>Groups to highlight are selected from a table (multiple selection); with none selected, the UMAP is gray. Highlight and background colours can be changed.</td>
</tr>
<tr class="sec-6">
<td class="col-num">45</td>
<td>scRNAseq Analysis</td>
<td>Feature plots &gt; Feature Plot (UMAP)</td>
<td>Gene Expression Feature Plot </td>
<td>Feature plot</td>
<td>UMAP scatter plot of all cells, coloured by one gene&#x27;s expression level (gradient), with non-expressing cells shown in a background colour</td>
<td>Visualise which cells express a specific gene of interest, and where they sit within the UMAP</td>
<td>No special library. ggplot2 draws the UMAP scatter plot, coloured by the selected gene&#x27;s expression.</td>
<td></td>
</tr>
<tr class="sec-6">
<td class="col-num">46</td>
<td>scRNAseq Analysis</td>
<td>Feature plots &gt; Violin Plot</td>
<td>Gene Expression Violin Plot</td>
<td>Violin plot</td>
<td>Violin plot of one gene&#x27;s expression across cell groups, with optional jitter points</td>
<td>Compare a gene&#x27;s expression across cell groups (e.g. clusters or cell types)</td>
<td>No special library. ggplot2 draws the violin plot (geom_violin), with optional jitter points overlaid.</td>
<td>&quot;Hide jitter plots&quot; is on by default.</td>
</tr>
<tr class="sec-6">
<td class="col-num">47</td>
<td>scRNAseq Analysis</td>
<td>Feature plots &gt; Dot Plot</td>
<td>Gene Expression Dot Plot</td>
<td>Dot plot</td>
<td>Dot plot of average expression and percent-expressing per gene across cell groups</td>
<td>Compare expression of multiple genes across cell groups at a glance</td>
<td>Seurat package&#x27;s DotPlot function.</td>
<td></td>
</tr>
<tr class="sec-6">
<td class="col-num">48</td>
<td>scRNAseq Analysis</td>
<td>Feature plots &gt; Pie chart</td>
<td>Gene Expression Pie chart</td>
<td>Pie chart</td>
<td>One pie chart per cell group, showing the proportion of cells expressing vs. not expressing the selected gene</td>
<td>See what fraction of cells in each group express a gene of interest</td>
<td>No special library for the calculation. ggplot2 (coord_polar) draws each pie slice; cowplot arranges the per-group pies into a grid.</td>
<td>A cell counts as expressing a gene if its UMI count is 1 or greater.</td>
</tr>
<tr class="sec-6">
<td class="col-num">49</td>
<td>scRNAseq Analysis</td>
<td>Feature plots &gt; Gene Set Signature Feature Plot</td>
<td>Gene Set Signature Feature Plot</td>
<td>Feature Plot</td>
<td>UMAP scatter plot of all cells, coloured by each cell&#x27;s AUC signature score for the input gene set</td>
<td>Score each cell for activity of a gene set (e.g. a pathway or TF target set) and see where that activity is highest on the UMAP</td>
<td>AUCell package (AUCell_run) calculates the per-cell signature score; ggplot2 draws the feature plot from the scores.</td>
<td>Calculation takes 1-3 minutes depending on gene set and dataset size.</td>
</tr>
<tr class="sec-6">
<td class="col-num">50</td>
<td>scRNAseq Analysis</td>
<td>Feature plots &gt; Gene Set Signature Feature Plot</td>
<td>Gene Set Signature Violin Plot</td>
<td>Violin Plot</td>
<td>Violin plot of the AUC signature score across cell groups</td>
<td>Compare a gene set&#x27;s activity score across cell groups (e.g. clusters or cell types)</td>
<td>AUCell package (AUCell_run) calculates the per-cell signature score; ggplot2 draws the violin plot from the scores.</td>
<td>Shares the same AUC calculation as the Feature Plot output; only the grouping/visualisation differs.</td>
</tr>
<tr class="sec-6">
<td class="col-num">51</td>
<td>scRNAseq Analysis</td>
<td>Overview (UMAP) &gt; Data information &gt; QC</td>
<td>QC Violin Plot</td>
<td>Violin plot</td>
<td>Violin plots of the number of detected genes (nFeature_RNA), total counts (nCount_RNA) and mitochondrial read percentage (percent.mt) per cell, grouped by a selected metadata column (Identity)</td>
<td>Check the quality of a scRNA dataset, e.g. find clusters or samples with few detected genes or high mitochondrial content</td>
<td>Seurat package&#x27;s VlnPlot function.</td>
<td>Requires nFeature_RNA, nCount_RNA and percent.mt in the metadata; otherwise a warning is shown instead of the plot. Only categorical metadata columns can be chosen as Identity. Dots are hidden by default. Computed only when the QC tab is opened.</td>
</tr>
<tr class="sec-6">
<td class="col-num">52</td>
<td>scRNAseq Analysis</td>
<td>Overview (UMAP) &gt; Data information &gt; QC</td>
<td>QC FeatureScatter Plot</td>
<td>Scatter plot</td>
<td>Two scatter plots of per-cell QC metrics (nCount_RNA vs percent.mt, nCount_RNA vs nFeature_RNA), coloured by the selected Identity, with the Pearson correlation shown as each plot&#x27;s title</td>
<td>Spot low-quality cells (e.g. high mitochondrial content) or possible doublets (unusually high counts), and help choose QC filtering thresholds</td>
<td>Seurat package&#x27;s FeatureScatter function.</td>
<td>Same requirements as the QC Violin Plot. Computed only when the QC tab is opened.</td>
</tr>
<tr class="sec-7">
<td class="col-num">53</td>
<td>Epigenome Visualisation</td>
<td>Profile Plot</td>
<td>Profile Plot</td>
<td>Profile plot</td>
<td>Combined line plot (signal intensity) + heatmap of the same signal, one per selected bigWig file, across the specified region</td>
<td>Compare epigenetic signal intensity (e.g. ChIP-seq/ATAC-seq bigWig) across a genomic region for multiple samples at once</td>
<td>rtracklayer reads the bigWig signal; EnrichedHeatmap draws the combined profile line and heatmap.</td>
<td></td>
</tr>
<tr class="sec-7">
<td class="col-num">54</td>
<td>Epigenome Visualisation</td>
<td>Genome visualisation</td>
<td>Genome visualisation plot</td>
<td>Genome track plot</td>
<td>Genome browser-style track plot showing read coverage per selected dataset, aligned to the reference genome</td>
<td>Inspect raw sequencing coverage (bigwig/bam) at a specific locus alongside the reference genome</td>
<td>Gviz package draws the genome tracks.</td>
<td>BAM files over a wide range (~100-200kb+) can cause a memory error; colour/height/Y-axis-limit changes require re-plotting to take effect.</td>
</tr>
<tr class="sec-7">
<td class="col-num">55</td>
<td>Epigenome Visualisation</td>
<td>IGV</td>
<td>IGV</td>
<td>-</td>
<td>Embedded interactive IGV genome browser widget for the selected bed dataset</td>
<td>Browse an uploaded bed file interactively in a familiar IGV interface</td>
<td>igvShiny package embeds the IGV genome browser widget.</td>
<td>Only bed files are supported here (due to memory limits); use Genome visualisation above for bigwig/bam.</td>
</tr>
<tr class="sec-7">
<td class="col-num">56</td>
<td>Epigenome Visualisation</td>
<td>Find Enhancer/Promoter</td>
<td>Find enhancers/promoters</td>
<td>Table</td>
<td>Table of every tested gene-peak pair with its correlation coefficient and p-value</td>
<td>Screen many genes/peaks at once for genomic regions where chromatin accessibility tracks with nearby gene expression</td>
<td>Base R cor.test (Pearson or Spearman) calculates each gene-peak correlation.</td>
<td>&quot;Check only the same chromosomes of the target genes&quot; is on by default (restricts the search to peaks on the same chromosome as the gene); gene coordinates are looked up from a fixed GRCh38 (hg38) annotation regardless of the data&#x27;s own genome build.</td>
</tr>
<tr class="sec-7">
<td class="col-num">57</td>
<td>Epigenome Visualisation</td>
<td>Find Enhancer/Promoter</td>
<td>Find enhancers/promoters</td>
<td>Scatter plot</td>
<td>Scatter plot of one gene&#x27;s expression vs. one peak&#x27;s accessibility across matched samples, with an optional fitted correlation line</td>
<td>Inspect the relationship between one specific gene&#x27;s expression and one specific peak&#x27;s accessibility across samples</td>
<td>ggplot2 draws the scatter plot from the correlation results.</td>
<td></td>
</tr>
<tr class="sec-7">
<td class="col-num">58</td>
<td>Epigenome Visualisation</td>
<td>Find Enhancer/Promoter</td>
<td>Find enhancers/promoters</td>
<td>Bar plot</td>
<td>Bar plot of one gene&#x27;s correlation with every nearby peak it was tested against</td>
<td>See which peaks near a gene of interest are most correlated with its expression</td>
<td>ggplot2 draws the bar plot from the correlation results.</td>
<td>Bars marked with * have a p-value below the threshold set in the potential enhancer/promoter list panel.</td>
</tr>
<tr class="sec-7">
<td class="col-num">59</td>
<td>Epigenome Visualisation</td>
<td>Find Enhancer/Promoter</td>
<td>Find enhancers/promoters</td>
<td>Bar plot</td>
<td>Bar plot of one peak&#x27;s correlation with every gene it was tested against</td>
<td>See which genes near a peak of interest are most correlated with its accessibility</td>
<td>ggplot2 draws the bar plot from the correlation results.</td>
<td>Bars marked with * have a p-value below the threshold set in the potential enhancer/promoter list panel.</td>
</tr>
<tr class="sec-7">
<td class="col-num">60</td>
<td>Epigenome Visualisation</td>
<td>Find Enhancer/Promoter</td>
<td>Find enhancers/promoters</td>
<td>Peak list</td>
<td>Ranked list of peak IDs correlated with the selected gene(s), below a chosen P-value threshold</td>
<td>Get a ranked list of candidate enhancer/promoter peaks for a gene (or all genes) at a chosen significance threshold</td>
<td>No special library. Bespoke code filters the correlation results table by gene and p-value threshold.</td>
<td></td>
</tr>
<tr class="sec-7">
<td class="col-num">61</td>
<td>Epigenome Visualisation</td>
<td>Motif scan</td>
<td>Motif scan</td>
<td>Table</td>
<td>Table of motif enrichment results (raw.score, top.motif.prop) ranked by significance</td>
<td>Screen a set of genomic regions or sequences for known transcription factor binding motifs</td>
<td>PWMEnrich package, with the PWMEnrich.Hsapiens.background and MotifDb PWMLogn.hg19.MotifDb.Hsap datasets, scores motif enrichment.</td>
<td>Downloadable via &quot;Download motif table&quot;; a collapsible &quot;Significant motifs&quot; box lists motif names below a chosen threshold.</td>
</tr>
<tr class="sec-7">
<td class="col-num">62</td>
<td>Epigenome Visualisation</td>
<td>Motif scan</td>
<td>Motif scan</td>
<td>Motif logo</td>
<td>Sequence logo plot for the selected motif</td>
<td>Inspect the sequence logo of one specific motif hit</td>
<td>ggseqlogo package draws the motif logo plot.</td>
<td>Y-axis can show bits or probability.</td>
</tr>
<tr class="sec-8">
<td class="col-num">63</td>
<td>Custom Gene Sets</td>
<td>Custom Gene Sets</td>
<td>Browse the Custom Gene Sets</td>
<td>-</td>
<td>Editable table of all saved custom gene sets (name, description, cell type, data source, genes)</td>
<td>Browse, correct, or remove previously saved custom gene sets</td>
<td>No special library. Bespoke code reads/writes the underlying TSV file directly.</td>
<td>The geneset name (first column) cannot be edited; saving edits or deleting rows opens a confirmation dialog first.</td>
</tr>
<tr class="sec-8">
<td class="col-num">64</td>
<td>Custom Gene Sets</td>
<td>Add a Gene Set</td>
<td>Add a Gene Set</td>
<td>-</td>
<td>New custom gene set registered, appearing at the top of the Custom Gene Sets table</td>
<td>Save a personally curated gene list (e.g. a pathway or marker set) for reuse across the interface</td>
<td>No special library. Bespoke code appends a new row to the gene set TSV file.</td>
<td>Geneset name must be unique; line breaks inside any text box keep only the first line.</td>
</tr>
<tr class="sec-9">
<td class="col-num">65</td>
<td>Tools</td>
<td>Human &amp; Mouse</td>
<td>Human &amp; Mouse Gene Converter</td>
<td>Table</td>
<td>Table converting input gene identifiers between human and mouse orthologs; blank where no ortholog exists</td>
<td>Translate a human gene list into mouse orthologs (or vice versa) to compare across species datasets</td>
<td>No special library. Bespoke code looks up a pre-built BioMart ortholog mapping table (biomart_comparison_chart.tsv), not a live BioMart query.</td>
<td>A single gene may have multiple orthologous matches; downloadable via &quot;Download this table&quot;.</td>
</tr>
<tr class="sec-9">
<td class="col-num">66</td>
<td>Tools</td>
<td>Gene Symbol  Ensembl ID </td>
<td>Ensembl ID &amp; Gene Symbol Converter</td>
<td>Table</td>
<td>Table converting input gene identifiers between gene symbol and Ensembl ID; blank where no match exists</td>
<td>Convert a list of Ensembl IDs to gene symbols (or vice versa) for a chosen species</td>
<td>No special library. Bespoke code looks up a pre-built BioMart gene ID mapping table, not a live BioMart query.</td>
<td>Downloadable via &quot;Download this table&quot;.</td>
</tr>
<tr class="sec-9">
<td class="col-num">67</td>
<td>Tools</td>
<td>Find gene positions/annotations</td>
<td>Find gene positions/annotations</td>
<td>Table</td>
<td>Table of gene name (Ensembl ID + symbol), chromosome, start, end, and strand for the input genes or coordinates</td>
<td>Look up a gene&#x27;s genomic coordinates, or find which gene(s) sit at a specific locus</td>
<td>No special library. Bespoke code queries a GENCODE (GRCh38.p13) annotation file.</td>
<td>Downloadable via &quot;Download this table&quot;; human genome (hg38) only.</td>
</tr>
<tr class="sec-9">
<td class="col-num">68</td>
<td>Tools</td>
<td>Find gene positions/annotations &gt; Peak annotation</td>
<td>Peak annotation</td>
<td>Table</td>
<td>Table of each input peak (PeakID) with its genomic feature annotation (e.g. Promoter, Exon, Intron, Distal Intergenic) and nearest gene</td>
<td>Annotate a list of ChIPseq/ATACseq peaks with their genomic context and nearest gene</td>
<td>ChIPseeker package (annotatePeak) with a GENCODE v41 TxDb annotation.</td>
<td>Peaks that fail to annotate (bad format, chromosome not in genome, or too wide) are listed by name rather than dropped silently; downloadable via &quot;Download this table&quot;.</td>
</tr>
<tr class="sec-9">
<td class="col-num">69</td>
<td>Tools</td>
<td>Find gene positions/annotations &gt; Peak annotation</td>
<td>Peak annotation</td>
<td>Pie/Bar plot</td>
<td>Pie chart (default) or horizontal stacked bar chart of the proportion of peaks in each genomic feature category</td>
<td>Get a quick visual summary of where a peak set falls relative to genes (promoters vs. introns vs. intergenic, etc.)</td>
<td>Bespoke ggplot2 code, built from the ChIPseeker annotation summary (ChIPseeker&#x27;s own built-in plot functions don&#x27;t return a ggplot object).</td>
<td></td>
</tr>
<tr class="sec-9">
<td class="col-num">70</td>
<td>Tools</td>
<td>Find gene positions/annotations &gt; Peak annotation</td>
<td>Peak annotation</td>
<td>Gene list</td>
<td>Plain, copyable list of the nearest gene (Ensembl ID or symbol) for each annotated peak</td>
<td>Get a clean gene list from a peak set, ready to paste into another module (e.g. ORA/GSEA)</td>
<td>No special library. Bespoke code extracts the nearest-gene column from the annotation result.</td>
<td></td>
</tr>
<tr class="sec-9">
<td class="col-num">71</td>
<td>Tools</td>
<td>Cross-tabulation analysis</td>
<td>Cross-tabulation analysis</td>
<td>Bar plot</td>
<td>2x2 contingency table, a chi-square/Fisher&#x27;s exact test result, and a stacked or dodge bar plot of the table (as percentages or raw counts)</td>
<td>Test and visualise the association between two categorical variables (e.g. mutation status vs. treatment response) from manually entered counts</td>
<td>Base R chisq.test/fisher.test for the statistical test; ggplot2 draws the bar plot.</td>
<td>Only 3 plot methods exist: percentile+stacked (default), count+stacked, or count+dodge — there is no percentile+dodge option.</td>
</tr>
<tr class="sec-9">
<td class="col-num">72</td>
<td>Tools</td>
<td>Venn Diagram</td>
<td>Venn Diagram</td>
<td>Venn diagram</td>
<td>2-group or 3-group Venn diagram, with a copyable list of elements for any selected overlap/unique category</td>
<td>Check the overlap between 2 or 3 gene lists (or any other element lists) and pull out the shared or unique elements</td>
<td>eulerr package draws the Venn/Euler diagram.</td>
<td></td>
</tr>
<tr class="sec-9">
<td class="col-num">73</td>
<td>Tools</td>
<td>Network plot</td>
<td>Network Plot</td>
<td>Network plot</td>
<td>Interactive node-edge network graph</td>
<td>Visualise a custom from-to-weight relationship (e.g. a regulatory network or correlation network) as an interactive graph</td>
<td>visNetwork package (with igraph) renders the interactive network.</td>
<td></td>
</tr>
</tbody>
</table>
</div>
