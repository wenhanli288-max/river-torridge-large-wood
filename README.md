# Instream Large Wood on the River Torridge

## GEOM184 – Open Source GIS

This interactive Shiny application visualises the spatial distribution of instream large wood (LW), its relationship with bridges, and potential mitigation locations along the River Torridge.

## Application features

- Distribution of 230 large wood observations
- DBSCAN clustering
- Kernel density estimation (KDE)
- Nearest-distance analysis
- Bridge locations and upstream spatial statistics
- Slope and aspect visualisation
- Three proposed large wood catcher locations
- Interactive pop-ups, layer controls and raster queries

## How to run the application

1. Download this repository using Code > Download ZIP.
2. Extract the ZIP file.
3. Open RStudio and set the working directory to the extracted folder.
4. Install the required R packages if necessary:

```r
install.packages(c("shiny", "leaflet", "sf", "raster", "ggplot2", "ggiraph", "RColorBrewer", "terra", "leafem"))
```

5. Run the application:

```r
shiny::runApp(".")
```

## Project structure

- `app.R`: Main application
- `global_data.R`: Spatial data loading and colour palettes
- `map_ui.R`: User interface components
- `map_server.R`: Interactive mapping operations
- `data/`: Spatial datasets required by the application

The application has been tested locally in RStudio using R 4.6.1. Online hosting encountered runtime issues; the repository provides the locally tested version.
