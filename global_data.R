# GEOM184 Practical 6
# River Torridge
# Global.R

# G1 Load spatial data ----

library(sf)
library(terra)
library(raster)
library(leaflet)
library(RColorBrewer)
library(ggplot2)
library(ggiraph)
library(leafem)


lw_points <- st_read("data/LargeWood.gpkg")

river <- st_read("data/River.gpkg")

bridges <- st_read("data/Bridges.gpkg")


# G2 Load DBSCAN clusters ----

clusters <- st_read("data/Clusters.gpkg")


# G3 Create colour palette for clusters ----

num_clusters <- length(
  unique(na.omit(clusters$CLUSTER_ID))
)

pal_clusters <- colorFactor(
  palette = colorRampPalette(
    brewer.pal(12, "Paired")
  )(num_clusters),
  domain = clusters$CLUSTER_ID,
  na.color = "#808080"
)


# G4 Load nearest distance lines ----

nearest_lines <- st_read("data/NearestDistance.gpkg")


# G5 Load heatmap ----

heatmap <- rast("data/Heatmap.tif")

pal_heatmap <- colorNumeric(
  palette = "inferno",
  domain = na.omit(values(heatmap)),
  na.color = "transparent"
)


# G6 Load slope and aspect ----

slope <- rast("data/Slope.tif")

aspect <- rast("data/Aspect.tif")

pal_slope <- colorNumeric(
  palette = "YlOrRd",
  domain = c(0, 90),
  na.color = "transparent"
)

pal_aspect <- colorNumeric(
  palette = c("red", "yellow", "green",
              "cyan", "blue", "magenta", "red"),
  domain = c(0, 360),
  na.color = "transparent"
)


# G7 Convert heatmap for raster query ----

heatmap <- raster(heatmap)


# G8 Load large wood catchers ----

catchers <- st_read("data/Catchers.gpkg")