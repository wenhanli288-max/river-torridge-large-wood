# GEOM184 Practical 6
# River Torridge
# Server.R

# S1 Render leaflet map ----

output$map <- renderLeaflet({
  
  leaflet() %>%
    
    fitBounds(
      lng1 = as.numeric(st_bbox(river)["xmin"]),
      lat1 = as.numeric(st_bbox(river)["ymin"]),
      lng2 = as.numeric(st_bbox(river)["xmax"]),
      lat2 = as.numeric(st_bbox(river)["ymax"])
    ) %>%
    
    addProviderTiles(
      providers$OpenStreetMap,
      group = "Colour"
    ) %>%
    
    addPolylines(
      data = river,
      color = "blue",
      weight = 2,
      opacity = 0.8,
      group = "River"
    ) %>%
    
    addPolylines(
      data = nearest_lines,
      color = "black",
      weight = 1,
      opacity = 0.8,
      group = "Nearest distance"
    ) %>%
    
    addRasterImage(
      heatmap,
      colors = pal_heatmap,
      opacity = 0.7,
      layerId = "Heatmap",
      group = "Heatmap"
    ) %>%
    
    addRasterImage(
      slope,
      colors = pal_slope,
      opacity = 0.6,
      group = "Slope"
    ) %>%
    
    addRasterImage(
      aspect,
      colors = pal_aspect,
      opacity = 0.6,
      group = "Aspect"
    ) %>%
    
    addImageQuery(
      heatmap,
      layerId = "Heatmap",
      prefix = "KDE value: ",
      digits = 2,
      position = "bottomleft",
      type = "mousemove",
      options = queryOptions(position = "bottomleft"),
      group = "Heatmap"
    ) %>%
    
    addLayersControl(
      baseGroups = c("Colour"),
      overlayGroups = c(
        "River",
        "Bridges",
        "Large Wood",
        "Nearest distance",
        "Heatmap",
        "Slope",
        "Aspect",
        "LW Catchers"
      ),
      options = layersControlOptions(collapsed = FALSE)
    ) %>%
    
    hideGroup(c("Slope", "Aspect", "Nearest distance"))

  
})


# S2 Add interactive large wood points ----

observe({
  leafletProxy("map") %>%
    clearGroup("Large Wood") %>%
    addCircleMarkers(
      data = clusters,
      fillColor = ~pal_clusters(CLUSTER_ID),
      color = "black",
      weight = 1,
      radius = 5,
      stroke = TRUE,
      fillOpacity = 0.7,
      popup = ~paste(
        "<b>LW ID:</b>", id,
        "<br><b>Type:</b>", LW_Type,
        "<br><b>Cluster ID:</b>",
        ifelse(is.na(CLUSTER_ID),
               "Unclustered", CLUSTER_ID)
      ),
      group = "Large Wood"
    )
})


# S3 Add interactive bridges ----

observe({
  leafletProxy("map") %>%
    clearGroup("Bridges") %>%
    addCircleMarkers(
      data = bridges,
      color = "black",
      radius = 4,
      weight = 1,
      fillOpacity = 1,
      popup = ~paste(
        "<b>Bridge:</b>", BRIDGE.NAME,
        "<br><b>Upstream LW count:</b>", LW_upstream,
        "<br><b>Mean slope:</b>", round(mean_slope, 2), "°",
        "<br><b>Mean aspect:</b>", round(mean_aspect, 2), "°",
        "<br><b>Woodland cover:</b>", 
        round(tree_ratio * 100, 2), "%"
      ),
      group = "Bridges"
    )
})


# S4 Add large wood catchers ----

observe({
  leafletProxy("map") %>%
    clearGroup("LW Catchers") %>%
    addCircleMarkers(
      data = catchers,
      color = "darkred",
      fillColor = "red",
      radius = 8,
      weight = 2,
      fillOpacity = 0.9,
      popup = ~paste(
        "<b>Proposed LW catcher:</b>", Catcher_ID,
        "<br><b>Case ID:</b>", Case_ID,
        "<br><b>Reason:</b>", Reason
      ),
      group = "LW Catchers"
    )
})