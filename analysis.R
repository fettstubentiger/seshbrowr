seshdf <- readRDS("seshdf.rds")

most_listened <- seshdf |>
  group_by(UID) |>
  summarise(
    total_plays = n(),
    total_hours_played = sum(hours_played),
    across(everything(), first)
  ) |>
  select(song_title, artist, album, total_plays, total_hours_played) |>
  arrange(desc(total_hours_played)) |>
  slice_head(prop = 0.05)
