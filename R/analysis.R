library(tidyverse)

seshdf <- readRDS("spotify-extended-streaming-history/seshdf.rds")

tfps <- seshdf |>
  group_by(UID) |>
  summarise(
    song_title = first(song_title),
    artist = first(artist),
    album = first(album),
    total_played = n(),
    total_hours_played = sum(hours_played)
  ) |>
  ungroup() |>
  select(-UID) |>
  slice_max(total_hours_played, prop = 0.05)

tfpa <- seshdf |>
  group_by(artist) |>
  summarise(
    artist = first(artist),
    total_hours_played = sum(hours_played)
  ) |>
  slice_max(total_hours_played, prop = 0.05)

