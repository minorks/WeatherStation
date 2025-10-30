source("/home/kyle/R/WeatherStation/utils.R")

getHistData <- function(file,start,end) {
  vec <- tibble::as_tibble_col(seq(
    lubridate::ymd(start),lubridate::ymd(end)),column_name = "Date")

  for (x in 1:nrow(vec)) {
    strDate = format(vec$Date[i],"%Y-%m-%d")
    # Need a tilde to identify the "getNewData" function as a formula
    # as a requirement of the later package
    later::later(~getNewData(file,enddate=strDate,fromCron=FALSE),delay = 5)
  }
  print("Complete!")
}