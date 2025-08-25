library(tidytransit)
library(sf)
library(mapview)

bus <- read_gtfs("/Users//Downloads/gtfs_public (2)/google_bus.zip")


bus_shapes <- gtfs_as_sf(bus)

bus_shapes <- bus_shapes$shapes

bus_shapes <- bus_shapes %>%
  st_as_sf() %>%
  st_transform(3364) %>%
  st_union() %>%
  st_as_sf() %>%
  st_buffer(1609.34)

rail_shapes <- get_route_geometry(rail)
