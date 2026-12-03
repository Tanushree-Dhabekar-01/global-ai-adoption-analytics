# =================================================
# GLOBAL AI ADOPTION ANALYSIS - CLUSTERING ANALYSIS
# =================================================

#Data preparation for clustering
cluster_data <- ai_data[, c(
  "adoption_rate",
  "daily_active_users"
)]

cluster_scaled <- scale(cluster_data)

head(cluster_scaled)

#Finding the optimal number of clusters using the Elbow Method
set.seed(123)

wss <- vector()

for (k in 1:10) {
  model <- kmeans(
    cluster_scaled,
    centers = k,
    nstart = 10
  )
  
  wss[k] <- model$tot.withinss
}

elbow_data <- data.frame(
  Clusters = 1:10,
  WSS = wss
)

print(elbow_data)

#Elbow Plot
ggplot(elbow_data, aes(x = Clusters, y = WSS)) +
  geom_line() +
  geom_point(size = 3) +
  labs(
    title = "Elbow Method for Optimal Clusters",
    x = "Number of Clusters (K)",
    y = "Within-Cluster Sum of Squares"
  ) +
  theme_minimal()

#Build K-means clustering model
set.seed(123)

kmeans_model <- kmeans(
  cluster_scaled,
  centers = 4,
  nstart = 25
)

print(kmeans_model)

#Add cluster label
ai_data$cluster <- as.factor(kmeans_model$cluster)

table(ai_data$cluster)

#Cluster average
cluster_summary <- aggregate(
  cbind(adoption_rate, daily_active_users) ~ cluster,
  data = ai_data,
  FUN = mean
)

print(cluster_summary)

#Cluster Visualization
set.seed(123)

cluster_plot_data <- ai_data[, c(
  "adoption_rate",
  "daily_active_users",
  "cluster"
)]

cluster_plot_sample <- cluster_plot_data[
  sample(nrow(cluster_plot_data), 5000),
]

library(ggplot2)

ggplot(cluster_plot_sample,
       aes(x = adoption_rate,
           y = daily_active_users,
           color = cluster)) +
  geom_point(alpha = 0.5, size = 1.5) +
  labs(
    title = "K-means Clustering of AI Adoption Data",
    x = "Adoption Rate (%)",
    y = "Daily Active Users",
    color = "Cluster"
  ) +
  theme_minimal()

write.csv(
  cluster_summary,
  "Documentation/kmeans_cluster_summary.csv",
  row.names = FALSE
)

file.exists("Documentation/kmeans_cluster_summary.csv")

#Save the complete dataset with cluster labels
write.csv(
  ai_data,
  "data/ai_adoption_with_clusters.csv",
  row.names = FALSE
)

file.exists("data/ai_adoption_with_clusters.csv")