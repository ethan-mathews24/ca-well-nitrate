# Nitrate Contamination in California Groundwater Wells


<p align ="center">
<img src="images/caag.png" width="75%">
</p>

<p align ="center">
<a href ="https://water.ca.gov/News/News-Releases/2025/Jun-25/DWR-Highlights-Successful-Partnership-with-Californias-Farming-Community-to-Protect-Groundwater">Groundwater Pumping</a>
</p>



## Purpose of this Repository

This repository uses statistical modeling to examine how well depth, well type, and land use are associated with nitrate concentrations in California groundwater wells. Nitrate is the focus because it is one of the most widespread groundwater contaminants in California's agricultural regions, largely from fertilizer and manure, and because the EPA's 10 mg/L nitrate-nitrogen standard exists to protect infants from methemoglobinemia (EPA, 2026). Private domestic wells are not regulated under the Safe Drinking Water Act, so owners are responsible for their own testing. Understanding which factors are associated with nitrate contamination can help target testing and reduce exposure risk. 



## Package Dependencies

* `tidyverse` 

* `here`

* `terra`

* `sf`

* `fs` 



## File Structure 

```
TREE HERE
```



## Repository Contents
This repository houses multiple folders and files (scripts) that are necessary for replicating the analysis.


The [`data`](data/) folder contains the raw data downloaded from GAMA online hub, including a metadata file that was requested via email.

The [`docs`](docs/) folder contains the .html file used to create a webpage in GitHub Pages.

The [`images`](images/) folder contains .png files used in the README and blog section.

The [`output`](output/) folder contains one .csv file, [`clean_data.csv`](output/clean_data.csv), that contains the average nitrate concentrations for each well across California that was examined.

The [`reports`](reports/) folder contains a Quarto markdown file that contains all of the analysis and resulting figure as a rendered output.

The `01_clean_data.R` script is cleaning and wrangling the data. This script acts as the intermediate connection that will populate the `output` folder with a .csv of the cleaned data from the analysis.  

The `scratch.R` file is where all of the pre-analysis and spaghetti code took place. This is a brief insight into my workflow and how I approached the final steps of the analysis. 



## Results

The below graph shows ...

![]()



## Data Information/Access

### Groundwater Ambient Monitoring and Assessment (GAMA) Program

Nitrate and well data come from the [GAMA Groundwater Information System](https://gamagroundwater.waterboards.ca.gov/gama/gamamap/public/), maintained by the California State Water Resources Control Board. GAMA compiles groundwater quality data from multiple state and federal sources into one public database.

- **Data used:** Nitrate results for domestic and monitoring wells within California
- **Accessed:** October 7, 2026
- **File(s):** `data/WELL_NO3N.csv`
- **To reproduce:**
  1. Go to the GAMA Groundwater Information System link above
  2. Select Map Filter to statewide "Counties", Well Category to "Domestic" and "Monitoring", Chemical to "Nitrate as N", and TimeFrame to "All Years"
  3. Select Download Data with Source Fields
  4. Save the file to `data/` as `WELL_NO3N.csv`


### Land Use Data



## Authors and Contributors

Author - [Ethan Mathews](https://github.com/ethan-mathews24) 

Contributor - [Max Czapanskiy](https://github.com/FlukeAndFeather)



## Citations

**The README** refers to:

Environmental Protection Agency. (2026). *Estimated Nitrate Concentrations in Groundwater Used for Drinking*. EPA. https://www.epa.gov/nutrientpollution/estimated-nitrate-concentrations-groundwater-used-drinking


**The Analysis** uses the datasets:



California State Water Resources Control Board. (n.d.). GAMA Groundwater Information System [Data set]. Retrieved [October 7, 2026], from https://gamagroundwater.waterboards.ca.gov/gama/gamamap/public/

*NOTE:* The GAMA data is in the raw form. Within this repository you can find which datasets were used for the analysis as well as the script to clean and bind the datasets. In turn, this makes the analysis easier to replicate. The raw data will be found in the `data` folder and the cleaned data in `01_clean_data.R`. 
