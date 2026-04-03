# read both sheets
pre <- read_excel(params$input_file, sheet = "pre_data")
post <- read_excel(params$input_file, sheet = "post_data")

# expand pre_data: one row per UID
pre_expanded <- pre %>%
  rowwise() %>%
  mutate(UID = list(seq(UID_start, UID_end))) %>%
  unnest(UID) %>%
  select(-UID_start, -UID_end) %>%
  rename_with(~paste0("pre_", .), 
              .cols = c(tracks, active, pctActive, speedAll, speedActive, straightness, version))

# rename post columns
post_renamed <- post %>%
  rename_with(~paste0("post_", .), 
              .cols = c(tracks, active, pctActive, speedAll, speedActive, straightness, viable, version))

# join on UID
merged <- pre_expanded %>%
  left_join(post_renamed, by = "UID")