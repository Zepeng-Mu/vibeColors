# Test script for vibeColors package
# Demonstrates palette access and ggplot2 integration with mtcars dataset
library(ggplot2)
# library(vibeColors)
devtools::load_all()  # Load the vibeColors package from the current directory

# List available palettes
cat("Available palettes:\n")
print(list_vibe_palettes())

# Direct palette access (returns character vector)
cat("\nDirect palette access:\n")
pal <- vibe_palette("CBsafe1")
print(pal)

# Get reversed palette
cat("\nReversed palette:\n")
pal_rev <- vibe_palette("CBsafe1", reverse = TRUE)
print(pal_rev)

# Get interpolated palette (more colors than original)
cat("\nInterpolated palette (15 colors):\n")
pal_interp <- vibe_palette("CBsafe1", n = 15)
print(pal_interp)

# ggplot2 Integration Examples

# 1. Discrete color scale (number of cylinders)
p1 <- ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
  geom_point(size = 3) +
  scale_color_vibe("CBsafe1") +
  labs(
    title = "Discrete Color Scale",
    subtitle = "MPG vs Weight by Cylinders",
    color = "Cylinders"
  ) +
  theme_minimal()

print(p1)

# 2. Discrete fill scale (transmission type)
p2 <- ggplot(mtcars, aes(x = factor(cyl), fill = factor(cyl))) +
  geom_bar() +
  scale_fill_vibe("CBsafe1") +
  labs(
    title = "Discrete Fill Scale",
    subtitle = "Count by Cylinders",
    x = "Cylinders",
    fill = "Cylinders"
  ) +
  theme_minimal()

print(p2)

ggplot(mtcars, aes(x = factor(cyl), fill = factor(cyl))) +
  geom_bar() +
  scale_fill_vibe("CBsafe1", saturation = 0.7) +
  labs(
    title = "Discrete Fill Scale",
    subtitle = "Count by Cylinders",
    x = "Cylinders",
    fill = "Cylinders"
  ) +
  theme_minimal()

# 3. Continuous color scale (horsepower)
p3 <- ggplot(mtcars, aes(x = wt, y = mpg, color = hp)) +
  geom_point(size = 3) +
  scale_color_vibe_c("CBsafe1") +
  labs(
    title = "Continuous Color Scale",
    subtitle = "MPG vs Weight colored by Horsepower",
    color = "HP"
  ) +
  theme_minimal()

print(p3)

# 4. Continuous fill scale (with reversed palette)
p4 <- ggplot(mtcars, aes(x = factor(cyl), y = mpg, fill = mpg)) +
  geom_boxplot() +
  scale_fill_vibe_c("CBsafe1", reverse = TRUE) +
  labs(
    title = "Continuous Fill Scale (Reversed)",
    subtitle = "MPG Distribution by Cylinders",
    x = "Cylinders",
    fill = "MPG"
  ) +
  theme_minimal()

print(p4)

# 5. Using palette vector directly for custom visualization
cat("\nCustom color usage:\n")
colors <- vibe_palette("CBsafe1", n = 3)
barplot(
  table(mtcars$cyl),
  col = colors,
  main = "Direct Palette Vector Usage",
  xlab = "Cylinders",
  ylab = "Count"
)

# Avedon Palette Tests
cat("\n=== Testing Avedon Palette ===\n")

# Direct palette access
cat("\nAvedon palette:\n")
pal_avedon <- vibe_palette("Avedon")
print(pal_avedon)

# Reversed Avedon palette
cat("\nReversed Avedon palette:\n")
pal_avedon_rev <- vibe_palette("Avedon", reverse = TRUE)
print(pal_avedon_rev)

# 6. Discrete color scale with Avedon
p5 <- ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
  geom_point(size = 3) +
  scale_color_vibe("Avedon") +
  labs(
    title = "Avedon Palette - Discrete Color",
    subtitle = "MPG vs Weight by Cylinders",
    color = "Cylinders"
  ) +
  theme_minimal()

print(p5)

# 7. Discrete fill scale with Avedon
p6 <- ggplot(mtcars, aes(x = factor(cyl), fill = factor(cyl))) +
  geom_bar() +
  scale_fill_vibe("Avedon") +
  labs(
    title = "Avedon Palette - Discrete Fill",
    subtitle = "Count by Cylinders",
    x = "Cylinders",
    fill = "Cylinders"
  ) +
  theme_minimal()

print(p6)

# 8. Continuous color scale with Avedon
p7 <- ggplot(mtcars, aes(x = wt, y = mpg, color = hp)) +
  geom_point(size = 3) +
  scale_color_vibe_c("Avedon") +
  labs(
    title = "Avedon Palette - Continuous Color",
    subtitle = "MPG vs Weight colored by Horsepower",
    color = "HP"
  ) +
  theme_minimal()

print(p7)

# 9. Continuous fill scale with Avedon (reversed)
p8 <- ggplot(mtcars, aes(x = factor(cyl), y = mpg, fill = mpg)) +
  geom_boxplot() +
  scale_fill_vibe_c("Avedon", reverse = TRUE) +
  labs(
    title = "Avedon Palette - Continuous Fill (Reversed)",
    subtitle = "MPG Distribution by Cylinders",
    x = "Cylinders",
    fill = "MPG"
  ) +
  theme_minimal()

print(p8)

# New Palettes Tests
cat("\n=== Testing New Palettes ===\n")

# Crimson Palette Tests
cat("\n=== Testing Crimson Palette ===\n")

# Direct palette access
cat("\nCrimson palette:\n")
pal_crimson <- vibe_palette("Crimson")
print(pal_crimson)

# Reversed Crimson palette
cat("\nReversed Crimson palette:\n")
pal_crimson_rev <- vibe_palette("Crimson", reverse = TRUE)
print(pal_crimson_rev)

# Interpolated Crimson palette (10 colors)
cat("\nInterpolated Crimson palette (10 colors):\n")
pal_crimson_interp <- vibe_palette("Crimson", n = 10)
print(pal_crimson_interp)

# 10. Discrete color scale with Crimson
p9 <- ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
  geom_point(size = 3) +
  scale_color_vibe("Crimson") +
  labs(
    title = "Crimson Palette - Discrete Color",
    subtitle = "MPG vs Weight by Cylinders",
    color = "Cylinders"
  ) +
  theme_minimal()

print(p9)

# 11. Discrete fill scale with Crimson
p10 <- ggplot(mtcars, aes(x = factor(cyl), fill = factor(cyl))) +
  geom_bar() +
  scale_fill_vibe("Crimson") +
  labs(
    title = "Crimson Palette - Discrete Fill",
    subtitle = "Count by Cylinders",
    x = "Cylinders",
    fill = "Cylinders"
  ) +
  theme_minimal()

print(p10)

# 12. Continuous color scale with Crimson
p11 <- ggplot(mtcars, aes(x = wt, y = mpg, color = hp)) +
  geom_point(size = 3) +
  scale_color_vibe_c("Crimson") +
  labs(
    title = "Crimson Palette - Continuous Color",
    subtitle = "MPG vs Weight colored by Horsepower",
    color = "HP"
  ) +
  theme_minimal()

print(p11)

# 13. Continuous fill scale with Crimson (reversed)
p12 <- ggplot(mtcars, aes(x = factor(cyl), y = mpg, fill = mpg)) +
  geom_boxplot() +
  scale_fill_vibe_c("Crimson", reverse = TRUE) +
  labs(
    title = "Crimson Palette - Continuous Fill (Reversed)",
    subtitle = "MPG Distribution by Cylinders",
    x = "Cylinders",
    fill = "MPG"
  ) +
  theme_minimal()

print(p12)

# Plum Palette Tests
cat("\n=== Testing Plum Palette ===\n")

# Direct palette access
cat("\nPlum palette:\n")
pal_plum <- vibe_palette("Plum")
print(pal_plum)

# Reversed Plum palette
cat("\nReversed Plum palette:\n")
pal_plum_rev <- vibe_palette("Plum", reverse = TRUE)
print(pal_plum_rev)

# 14. Discrete color scale with Plum
p13 <- ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
  geom_point(size = 3) +
  scale_color_vibe("Plum") +
  labs(
    title = "Plum Palette - Discrete Color",
    subtitle = "MPG vs Weight by Cylinders",
    color = "Cylinders"
  ) +
  theme_minimal()

print(p13)

# Azure Palette Tests
cat("\n=== Testing Azure Palette ===\n")

# Direct palette access
cat("\nAzure palette:\n")
pal_azure <- vibe_palette("Azure")
print(pal_azure)

# Reversed Azure palette
cat("\nReversed Azure palette:\n")
pal_azure_rev <- vibe_palette("Azure", reverse = TRUE)
print(pal_azure_rev)

# 15. Discrete color scale with Azure
p14 <- ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
  geom_point(size = 3) +
  scale_color_vibe("Azure") +
  labs(
    title = "Azure Palette - Discrete Color",
    subtitle = "MPG vs Weight by Cylinders",
    color = "Cylinders"
  ) +
  theme_minimal()

print(p14)

# Turquoise Palette Tests
cat("\n=== Testing Turquoise Palette ===\n")

# Direct palette access
cat("\nTurquoise palette:\n")
pal_turquoise <- vibe_palette("Turquoise")
print(pal_turquoise)

# Reversed Turquoise palette
cat("\nReversed Turquoise palette:\n")
pal_turquoise_rev <- vibe_palette("Turquoise", reverse = TRUE)
print(pal_turquoise_rev)

# 16. Discrete color scale with Turquoise
p15 <- ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
  geom_point(size = 3) +
  scale_color_vibe("Turquoise") +
  labs(
    title = "Turquoise Palette - Discrete Color",
    subtitle = "MPG vs Weight by Cylinders",
    color = "Cylinders"
  ) +
  theme_minimal()

print(p15)

# Emerald Palette Tests
cat("\n=== Testing Emerald Palette ===\n")

# Direct palette access
cat("\nEmerald palette:\n")
pal_emerald <- vibe_palette("Emerald")
print(pal_emerald)

# Reversed Emerald palette
cat("\nReversed Emerald palette:\n")
pal_emerald_rev <- vibe_palette("Emerald", reverse = TRUE)
print(pal_emerald_rev)

# 17. Discrete color scale with Emerald
p16 <- ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
  geom_point(size = 3) +
  scale_color_vibe("Emerald") +
  labs(
    title = "Emerald Palette - Discrete Color",
    subtitle = "MPG vs Weight by Cylinders",
    color = "Cylinders"
  ) +
  theme_minimal()

print(p16)

# Sunshine Palette Tests
cat("\n=== Testing Sunshine Palette ===\n")

# Direct palette access
cat("\nSunshine palette:\n")
pal_sunshine <- vibe_palette("Sunshine")
print(pal_sunshine)

# Reversed Sunshine palette
cat("\nReversed Sunshine palette:\n")
pal_sunshine_rev <- vibe_palette("Sunshine", reverse = TRUE)
print(pal_sunshine_rev)

# 18. Discrete color scale with Sunshine
p17 <- ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
  geom_point(size = 3) +
  scale_color_vibe("Sunshine") +
  labs(
    title = "Sunshine Palette - Discrete Color",
    subtitle = "MPG vs Weight by Cylinders",
    color = "Cylinders"
  ) +
  theme_minimal()

print(p17)

# Tangerine Palette Tests
cat("\n=== Testing Tangerine Palette ===\n")

# Direct palette access
cat("\nTangerine palette:\n")
pal_tangerine <- vibe_palette("Tangerine")
print(pal_tangerine)

# Reversed Tangerine palette
cat("\nReversed Tangerine palette:\n")
pal_tangerine_rev <- vibe_palette("Tangerine", reverse = TRUE)
print(pal_tangerine_rev)

# 19. Discrete color scale with Tangerine
p18 <- ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
  geom_point(size = 3) +
  scale_color_vibe("Tangerine") +
  labs(
    title = "Tangerine Palette - Discrete Color",
    subtitle = "MPG vs Weight by Cylinders",
    color = "Cylinders"
  ) +
  theme_minimal()

print(p18)

cat("\nAll tests completed successfully!\n")