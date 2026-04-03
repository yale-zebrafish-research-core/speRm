intParams <- ordered(c("tracks", "active", "pctActive", "speedActive", "straightness"))

# reshape to long format
merged_long <- merged %>%
  select(UID, desc.x, all_of(paste0("pre_", intParams)), all_of(paste0("post_", intParams))) %>%
  pivot_longer(
    cols = -c(UID, desc.x),
    names_to = c("timepoint", "parameter"),
    names_sep = "_",
    values_to = "value"
  ) %>%
  mutate(timepoint = factor(timepoint, levels = c("pre", "post")))

# plot

beforeafter <- ggplot(merged_long, aes(x = timepoint, y = value, group = UID)) +
  geom_line(alpha = 0.5) +
  geom_point() +
  facet_wrap(~parameter, scales = "free_y")