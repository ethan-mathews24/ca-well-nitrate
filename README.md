# Nitrate Contamination in California Groundwater Wells


<p align ="center">
<img src="images/caag.png" width="75%">
</p>

<p align ="center">
<a href ="https://water.ca.gov/News/News-Releases/2025/Jun-25/DWR-Highlights-Successful-Partnership-with-Californias-Farming-Community-to-Protect-Groundwater">Image: California Department of Water Resources</a>
</p>



## Purpose of this Repository

This repository uses statistical modeling to examine how well depth, well type, and land use are associated with nitrate concentrations in California groundwater wells. Nitrate is the focus because it is one of the most widespread groundwater contaminants in California's agricultural regions, largely from fertilizer and manure, and because the EPA's 10 mg/L nitrate-nitrogen standard exists to protect infants from methemoglobinemia (EPA, 2026). Private domestic wells are not regulated under the Safe Drinking Water Act, so owners are responsible for their own testing. Understanding which factors are associated with nitrate contamination can help target testing and reduce exposure risk. 

Read the blog post [HERE](https://ethan-mathews24.github.io/ca-well-nitrate/reports/blog-post.html)


## Package Dependencies

* `tidyverse`        # Data manipulation and visualization

* `lubridate`        # Date and time handling

* `sf`               # Spatial data handling

* `tmap`             # Thematic mapping

* `terra`            # Raster data processing

* `broom`            # Organize data frame

* `knitr`            # Table creation 




## File Structure 

```
CA-WELL-NITRATE
|
├── _quarto.yml
├── 01_clean_data.R
├── data
│   ├── Annual_NLCD_LndCov_2025_CU_C1V2
│   │   ├── Annual_NLCD_LndCov_2025_CU_C1V2.tif
│   │   ├── Annual_NLCD_LndCov_2025_CU_C1V2.tif.aux.xml
│   │   └── Annual_NLCD_LndCov_2025_CU_C1V2.xml
│   └── GAMA_wells
│       ├── GAMA_Data_Dictionary.xlsx
│       └── WELL_NO3N.csv
├── docs
│   ├── images
│   │   └── dag.png
│   └── reports
│       ├── blog-post_files
│       ├── blog-post.html
│       └── blog-post.pdf
├── images
│   ├── caag.png
│   └── dag.png
├── output
│   └── clean_GAMA.csv
├── README.md
├── reports
│   ├── blog-post_files
│   └── blog-post.qmd
└── scratch.qmd
```



## Repository Contents
This repository houses multiple folders and files (scripts) that are necessary for replicating the analysis.

The `data/` folder is not tracked because of file size. See Data Information/Access to download the raw files.

The [`docs`](docs/) folder contains the .html file used to create a webpage in GitHub Pages.

The [`images`](images/) folder contains .png files used in the README and blog section.

The [`output`](output/) folder contains one .csv file, [`clean_GAMA.csv`](output/clean_GAMA.csv), that contains the average nitrate concentrations for each well across California that was examined.

The [`reports`](reports/) folder contains a Quarto markdown file that contains all of the analysis and resulting figure as a rendered output.

The `01_clean_data.R` script is cleaning and wrangling the data. This script acts as the intermediate connection that will populate the `output` folder with a .csv of the cleaned data from the analysis.  

The `scratch.qmd` file is where all of the pre-analysis and spaghetti code took place. This is a very unorganized, but brief, insight into my workflow and how I approached the final steps of the analysis. 



## Results

![](images/final.png)



## Data Information/Access

### Groundwater Ambient Monitoring and Assessment (GAMA) Program

Nitrate and well data come from the [GAMA Groundwater Information System](https://gamagroundwater.waterboards.ca.gov/gama/gamamap/public/), maintained by the California State Water Resources Control Board. GAMA compiles groundwater quality data from multiple state and federal sources into one public database.

A data dictionary describing the GAMA fields is available by request from the GAMA Program (California State Water Resources Control Board). It is not included in this repository.

- **Data used:** Nitrate results for domestic and monitoring wells within California
- **Accessed:** October 7, 2026
- **File(s):** `data/WELL_NO3N.csv`
- **To reproduce:**
  1. Go to the GAMA Groundwater Information System link above
  2. Select Map Filter to statewide "Counties", Well Category to "Domestic" and "Monitoring", Chemical to "Nitrate as N", and TimeFrame to "All Years"
  3. Select Download Data with Source Fields
  4. Save the file to `data/` as `WELL_NO3N.csv`


### USGS Annual National Land Cover Database (NLCD)

Land cover data comes from the [Multi-Resolution Land Characteristics (MRLC) Consortium](https://www.mrlc.gov/data), maintained by a group of federal agencies who coordinate and generate consistent and relevant land cover information at the national scale for a wide variety of environmental, land management and modeling applications. 

- **Data Used** Land Cover (CONUS)
- **Accessed** November 23, 2026
- **File(s)** `data/Annual_NLCD_LndCov_2025_CU_C1V2/Annual_NLCD_LndCov_2025_CU_C1V2.tif`
- **To Reproduce**
  1. In the Product panel, select **"Land Cover"**
  2. Download **"Land Cover (CONUS)"** for 2025. 
  3. Unzip the download and save the `.tif` file to `data/`.

Note: the CONUS raster is large (30 m resolution for the entire conterminous U.S.). In this analysis, it is cropped and masked to California before further processing.



## Authors and Contributors

Author - [Ethan Mathews](https://github.com/ethan-mathews24) 

Contributor - [Max Czapanskiy](https://github.com/FlukeAndFeather)



## References

California State Water Resources Control Board. (2025). *A guide for private domestic well owners.* Groundwater Ambient Monitoring and Assessment (GAMA) Program. Accessed October 7 2026. https://www.waterboards.ca.gov/gama/docs/wellowner_guide.pdf

Environmental Protection Agency. (2026). *Estimated Nitrate Concentrations in Groundwater Used for Drinking*. EPA. https://www.epa.gov/nutrientpollution/estimated-nitrate-concentrations-groundwater-used-drinking

Johnson, C. J. and Kross, B. C. (1990). *Continuing importance of nitrate contamination of groundwater and wells in rural areas*. American Journal of Industrial Medicine. 18: 449-456. https://doi.org/10.1002/ajim.4700180416

Ransom, K. M., Nolan, B. T., Stackelberg, P. E., Belitz, K., & Fram, M. S. (2022). Machine learning predictions of nitrate in groundwater used for drinking supply in the conterminous United States. Science of the Total Environment, 807(Pt. 3), 151065. https://doi.org/10.1016/j.scitotenv.2021.151065

Shelton, J., and Tejeda, E. (2024). *California Groundwater Ambient Monitoring and Assessment (GAMA) Program Priority Basin Project—Domestic-Supply Assessment: U.S. Geological Survey Fact Sheet 2024–3002*, https://doi.org/10.3133/fs20243002

U.S. Geological Survey. (2024). *Annual NLCD Collection 1 Science Products: U.S. Geological Survey data release (ver. 1.2, June 2026)*. Accessed November 23, 2026. https://doi.org/10.5066/P94UXNTS

