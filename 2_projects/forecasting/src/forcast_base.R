library(forecast)
library(tidyverse)

load_data <- function(path) {
  read.csv(path)
}

run_arima <- function(series) {
  model <- auto.arima(series)
  forecast(model, h = 12)
}
