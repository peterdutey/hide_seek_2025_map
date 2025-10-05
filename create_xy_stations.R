
library(dplyr)

# Query data taken from TfL API
# https://api.tfl.gov.uk/stationdata/tfl-stationdata-detailed.zip

load_csvs <- function(dir = "./tfl-stationdata-detailed") {
  vector_files <- list.files(path = dir, pattern = ".*[.]csv")
  for (file in vector_files) {
    assign(
      x = paste0("dt_", gsub("[.]csv$", "", file)),
      value = read.csv(file.path(dir, file)),
      envir = .GlobalEnv
    )
  }
}

load_csvs()

# Exclude Overground and National Rail
tfl_service_subset <- dt_ModesAndLines |> 
  filter(Mode %in% c("elizabeth-line", "tube", "dlr")) |> 
  select(Line = Name)

# Find stations for those services in Zones 1 and/or 2
dt_PlatformServices |> 
  inner_join(tfl_service_subset) |> 
  select(UniqueId = PlatformUniqueId) |> 
  left_join(dt_Platforms) |> 
  distinct(StationUniqueId) |> 
  left_join(dt_Stations, by = c("StationUniqueId" = "UniqueId")) |> 
  filter(FareZones %in% c("1", "2", "1|2", "2|3")) |> 
  select(StationUniqueId, Name) |> 
  left_join(
    dt_StationPoints |> 
      group_by(StationUniqueId) |> 
      summarise(lat = mean(Lat), lon = mean(Lon))
  ) |> 
  write.csv("./stations_lat_long.csv", row.names = FALSE)



  
  