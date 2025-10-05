
download.file(
  url = "https://api.tfl.gov.uk/stationdata/tfl-stationdata-detailed.zip",
  destfile = "./tfl-stationdata-detailed.zip"
)

unzip(
  "./tfl-stationdata-detailed.zip", 
  exdir = "tfl-stationdata-detailed", 
  overwrite = TRUE
)
