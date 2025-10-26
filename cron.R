library(cronR)

cmd <- cron_rscript(paste0(getwd(),"/dataGetter.R"))
cron_add(command = cmd, frequency="daily", at = "01:00",
         id="GetWeatherData",
         description = "Daily grab from weather station data")