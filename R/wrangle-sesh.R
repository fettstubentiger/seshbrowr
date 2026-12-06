library(tidyverse)
library(jsonlite)
library(lubridate)

files <- list.files("Spotify Extended Streaming History/", "\\.json$", full.names = TRUE)

df <- do.call(rbind, (lapply(files, fromJSON))) |>
  mutate(
    datetime = ymd_hms(ts, tz = "Asia/Singapore"),
    UID = str_remove(spotify_track_uri, "spotify:track:"),
    hours_played = ms_played / 3600000 
  ) |>
  select(
    datetime,
    listening_location = conn_country,
    song_title = master_metadata_track_name,
    artist = master_metadata_album_artist_name,
    album = master_metadata_album_album_name,
    hours_played,
    skipped,
    UID
  )

saveRDS(df, "seshdf.rds")



