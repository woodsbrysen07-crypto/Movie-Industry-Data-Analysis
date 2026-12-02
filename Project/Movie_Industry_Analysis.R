# Movie Industry Data Analysis
# Run from the Project folder in RStudio. Keep movies.csv in ../Data/.
library(tidyverse)

movies <- read_csv("../Data/movies.csv", show_col_types = FALSE)

cat("Rows:", nrow(movies), " Columns:", ncol(movies), "\n")
cat("Year range:", min(movies$year, na.rm=TRUE), "-", max(movies$year, na.rm=TRUE), "\n")
cat("Duplicate rows:", sum(duplicated(movies)), "\n")

missing_counts <- movies %>%
  summarise(across(everything(), ~sum(is.na(.)))) %>%
  pivot_longer(everything(), names_to="variable", values_to="missing_count")
print(missing_counts)

analysis_movies <- movies %>%
  filter(!is.na(budget), !is.na(gross), budget > 0, gross > 0)

cat("Movies in budget/gross analysis:", nrow(analysis_movies), "\n")

numeric_summary <- analysis_movies %>%
  summarise(across(c(budget, gross, runtime, score, votes),
                   list(mean=~mean(., na.rm=TRUE),
                        median=~median(., na.rm=TRUE),
                        sd=~sd(., na.rm=TRUE),
                        min=~min(., na.rm=TRUE),
                        max=~max(., na.rm=TRUE))))
print(numeric_summary)

budget_gross_cor <- cor(analysis_movies$budget, analysis_movies$gross)
cat("Pearson correlation:", budget_gross_cor, "\n")
model <- lm(gross ~ budget, data=analysis_movies)
print(summary(model))

genre_summary <- analysis_movies %>%
  group_by(genre) %>%
  summarise(movie_count=n(),
            median_gross=median(gross),
            mean_gross=mean(gross),
            median_budget=median(budget),
            mean_budget=mean(budget),
            .groups="drop") %>%
  filter(movie_count >= 20) %>%
  arrange(desc(median_gross))
print(genre_summary)

p1 <- ggplot(analysis_movies, aes(budget/1e6)) +
  geom_histogram(bins=35) +
  labs(title="Distribution of Movie Production Budgets",
       x="Production budget (millions of dollars)", y="Number of movies") +
  theme_minimal()
ggsave("figures/budget_histogram.png", p1, width=8, height=4.6, dpi=180)

p2 <- ggplot(analysis_movies, aes(gross/1e6)) +
  geom_histogram(bins=35) +
  labs(title="Distribution of Box-Office Gross Revenue",
       x="Box-office gross (millions of dollars)", y="Number of movies") +
  theme_minimal()
ggsave("figures/gross_histogram.png", p2, width=8, height=4.6, dpi=180)

p3 <- ggplot(analysis_movies, aes(budget/1e6, gross/1e6)) +
  geom_point(alpha=.22) + geom_smooth(method="lm", se=TRUE) +
  labs(title="Production Budget and Box-Office Gross",
       x="Production budget (millions of dollars)",
       y="Box-office gross (millions of dollars)") +
  theme_minimal()
ggsave("figures/budget_vs_gross.png", p3, width=8, height=5, dpi=180)

p4 <- genre_summary %>%
  ggplot(aes(reorder(genre, median_gross), median_gross/1e6)) +
  geom_col() + coord_flip() +
  labs(title="Median Box-Office Gross by Genre",
       x="Genre", y="Median gross (millions of dollars)") +
  theme_minimal()
ggsave("figures/genre_median_gross.png", p4, width=9, height=5.5, dpi=180)

write_csv(missing_counts, "tables/missing_value_counts.csv")
write_csv(numeric_summary, "tables/descriptive_statistics.csv")
write_csv(genre_summary, "tables/genre_summary.csv")
