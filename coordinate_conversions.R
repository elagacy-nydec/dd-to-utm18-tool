# Loading the "sf" package - manages spatial data really well
library(sf)

## DD to UTM18
# Set your working directory to your file with lat/longs

# Bringing in the data
data <- read.csv("conversion.csv")

# Convert to sf object (using WGS84 lat/long)
data_sf <- st_as_sf(data,
                  coords = c("Long", "Lat"),  # Make sure these match what you named the DD columns
                  crs = 4326)   # EPSG 4326 = WGS84

# Transforming to UTM Zone 18N
data_utm <- st_transform(data_sf, crs = 32618)

# Extract UTM coordinates
utm_coords <- st_coordinates(data_utm)

# Add Easting and Northing to the end of the original dataframe
data$UTM_Easting  <- utm_coords[,1]
data$UTM_Northing <- utm_coords[,2]

# Exporting
write.csv(data, file = "conversion_finished.csv")



## UTM18 to DD
# Set your working directory to your file with lat/longs

# Bringing in the data
data <- read.csv("conversion.csv")

# Convert to sf object using UTM Zone 18
data_sf <- st_as_sf(data,
                    coords = c("UTM_EASTING", "UTM_NORTHING"),  # Make sure these match what you named the UTM columns
                    crs = 32618)   # UTM Zone 18 (WGS84)

# Transforming to lat/long
data_latlong <- st_transform(data_sf, crs = 4326)

# Extract lat/long coordinates
latlong_coords <- st_coordinates(data_latlong)

# Add Latitude and Longitude to the end of the original dataframe
data$Longitude  <- latlong_coords[,1]
data$Latitude <- latlong_coords[,2]

# Exporting
write.csv(data, file = "conversion_finished.csv")