# Pokemon ggplot2 Graphs
library(ggplot2)
library(dplyr)

# Read dataset (place pokemon_complete.csv in the working directory)
pokemon <- read.csv("pokemon_complete.csv")

# 1. Bar Chart – Number of Pokémon by Primary Type
ggplot(pokemon, aes(x = type_1)) +
  geom_bar(fill = "steelblue") +
  labs(title = "Number of Pokémon by Primary Type",
       x = "Primary Type", y = "Count") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

# 2. Scatter Plot – Attack vs Defense
ggplot(pokemon, aes(x = attack, y = defense, color = type_1)) +
  geom_point(size = 2, alpha = 0.7) +
  labs(title = "Attack vs Defense",
       x = "Attack", y = "Defense") +
  theme_minimal()

# 3. Histogram – HP Distribution
ggplot(pokemon, aes(x = hp)) +
  geom_histogram(binwidth = 10, fill = "orange", color = "black") +
  labs(title = "Distribution of HP",
       x = "HP", y = "Frequency") +
  theme_minimal()

# 4. Box Plot – Speed by Generation
ggplot(pokemon, aes(x = factor(generation), y = speed, fill = factor(generation))) +
  geom_boxplot() +
  labs(title = "Speed Distribution by Generation",
       x = "Generation", y = "Speed") +
  theme_minimal() +
  guides(fill = "none")

# 5. Line Chart – Average Base Stat Total by Generation
avg_stats <- pokemon %>%
  group_by(generation) %>%
  summarise(avg_total = mean(base_stat_total, na.rm = TRUE))

ggplot(avg_stats, aes(x = generation, y = avg_total)) +
  geom_line(color = "blue", linewidth = 1.2) +
  geom_point(color = "red", size = 3) +
  labs(title = "Average Base Stat Total by Generation",
       x = "Generation", y = "Average Base Stat Total") +
  theme_minimal()
