import::from(magrittr,"%>%")

getNewData <- function(file,enddate=NA,fromCron=TRUE) {
  API_KEY <- "cf0065f5f0d74f068d530f65e7021ca79357ed7fd2c345da83015a58749194eb"
  APP_KEY <- "ecd3b59ad99a45fda620187838e12d53dc8f04abd79f48d49873570d312c54db"
  api_url <- paste0("https://api.ambientweather.net/v1/devices/B4:E6:2D:42:91:D6",
                    "?apiKey=",API_KEY,"&applicationKey=",APP_KEY)
  
  if (!is.na(enddate)) {
    api_url <- paste0(api_url,"&endDate=",enddate)
  }

  data <- httr::GET(url=api_url)
  
  # Check the status of the response
  if (httr::status_code(data) == 200) {
    # Parse the JSON content
    weather_data <- tibble::as_tibble(jsonlite::fromJSON(httr::content(data, "text"))) %>%
      dplyr::rename(c(Datestamp = dateutc,
               Indoor_Temp_F = tempinf,
               Indoor_Humidity = humidityin,
               Indoor_Relative_Barometer = baromrelin,
               Indoor_Absolute_Barometer = baromabsin,
               Outdoor_Temp_F = tempf,
               Relative_Humidity = humidity,
               Wind_Direction = winddir,
               Wind_Speed_MPH = windspeedmph,
               Wind_Gust_MPH = windgustmph,
               Max_Daily_Wind_Gust_MPH = maxdailygust, 
               Hourly_Rain_IN = hourlyrainin,
               Event_Rain_IN = eventrainin, 
               Daily_Rain_IN = dailyrainin,
               Weekly_Rain_IN = weeklyrainin, 
               Monthly_Rain_IN = monthlyrainin,
               Total_Rain_IN = totalrainin,
               Solar_Radiation = solarradiation, 
               Ultraviolet_Radiation = uv,
               Feels_Like_Temp = feelsLike,
               Indoor_Feels_Like_Temp = feelsLikein, 
               Dew_Point = dewPoint,
               Indoor_Dew_Point = dewPointin,
               Last_Rain = lastRain, 
               Date = date)) %>%
      dplyr::select(-batt_co2) %>%
      dplyr::mutate(Date = lubridate::as_datetime(Date), 
             Last_Rain = lubridate::as_datetime(Last_Rain)) %>%
      readr::write_csv(file,append=TRUE)
      if (fromCron) {
        print(paste(lubridate::now(),"Success:",httr::status_code(data)))
      }
  } else {
    if (fromCron) {
      print(paste(lubridate::now(),"Error:", httr::status_code(data)))
    }
  }

}