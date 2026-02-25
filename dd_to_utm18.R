# Loading the "sf" package - manages spatial data really well
library(sf)

# Set your working directory to your file with lat/longs

# Bringing in the data
fish_data <- read.csv("fish_records.csv")

# Convert to sf object (using WGS84 lat/long)
fish_data_sf <- st_as_sf(fish_data,
                  coords = c("longitude", "latitude"),
                  crs = 4326)   # EPSG 4326 = WGS84

# Transforming to UTM Zone 18N
fish_data_utm <- st_transform(fish_data_sf, crs = 32618)

# Extract UTM coordinates
utm_coords <- st_coordinates(fish_data_utm)

# Add Easting and Northing to the end of the original dataframe
fish_data$UTM_Easting  <- utm_coords[,1]
fish_data$UTM_Northing <- utm_coords[,2]

# Exporting
write.csv(fish_data, file = "fish_records_UTM.csv")