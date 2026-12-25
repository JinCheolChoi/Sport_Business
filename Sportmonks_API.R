rm(list=ls())

library(httr2)
library(jsonlite)
library(dplyr)
library(tidyr)
library(data.table)

token = "sPigTC6jwcWjLoYVXLCUS8DTpupPCQMwdMXj4X3WRovAU5QukLbqTlyIupz4"
# base_url="https://api.sportmonks.com/v3/football/seasons"

endpoints = c(
  "livescores",
  "fixtures",
  "leagues",
  "seasons",
  "stages",
  "rounds",
  "standings",
  "teams",
  "players",
  "coaches",
  "referees",
  "transfers",
  "venues",
  "tv-stations",
  "rivals",
  "commentaries"
)

# # these three endpoints keep failing
# endpoints = c(
#   "fixtures",
#   "seasons",
#   "transfers"
# )

datasets = list()

source(paste0("C:/Users/jchoi56/Desktop/Git/Sport_Business/Include_options.R"))

for (endpoint in endpoints) {
  
  # endpoint = endpoints[2]
  
  base_url=paste0("https://api.sportmonks.com/v3/football/", endpoint)
  
  ind = 1
  
  req = request(
    base_url
  ) |>
    req_url_query(
      api_token = token,
      # filters = "populate",
      per_page = 50,
      # page = 2,
      include = paste0(include_options[[endpoint]], collapse=";")
    ) |>
    req_error(is_error = function(resp) FALSE)
  
  tryCatch({
    
    repeat{
      
      response = req |> 
        req_perform()
      
      result = resp_body_json(
        response,
        simplifyVector = TRUE
      )
      
      datasets[[endpoint]] = rbind(
        as.data.table(datasets[[endpoint]]),
        as.data.table(result$data)
      )
      
      message(
        "endpoint: ", endpoint,
        " / Batch: ", ind,
        ": ", nrow(result$data),
        " observations retrieved"
      )
      
      if (!isTRUE(result$pagination$has_more)) {
        break
      }
      
      next_cursor = result$pagination$next_cursor
      
      if (is.null(next_cursor)) {
        stop("Next cursor is missing.")
      }
      
      req = request(
        next_cursor
      ) |>
        req_url_query(
          api_token = token
        ) |>
        req_error(is_error = function(resp) FALSE)
      
      ind = ind + 1
    }
    
    message(endpoint, ": Success")
    
  }, error = function(e) {
    
    message(endpoint, ": Failed")
    
  }, warning = function(w){
    
    message(endpoint, ": Warning")
    
  })
  
}

# # export
# for (endpoint in  ) {
#   saveRDS(
#     datasets[[endpoint]],
#     file =
#       paste0(
#         "C:/Users/jchoi56/Desktop/Git/Sport_Business/Data/",
#         endpoint,
#         ".rds"
#       )
#   )
# }
# 
datasets2=list()
for (endpoint in endpoints) {
  datasets2[[endpoint]]=
  readRDS(
    paste0(
      "C:/Users/jchoi56/Desktop/Git/Sport_Business/Data/",
      endpoint,
      ".rds"
    )
  )
}
