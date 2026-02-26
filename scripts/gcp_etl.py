from pyspark.sql import SparkSession
from pyspark.sql.functions import col

spark = SparkSession.builder.appName("EcommerceETL").getOrCreate()

# Read CSV
df = spark.read.csv("../data/orders.csv", header=True, inferSchema=True)

print("Original Data Count:", df.count())

# Remove duplicates
df_clean = df.dropDuplicates()

# Filter invalid amounts
df_clean = df_clean.filter(col("amount") > 0)

print("Cleaned Data Count:", df_clean.count())

# Save cleaned file
df_clean.write.mode("overwrite").csv("../data/processed_orders", header=True)

spark.stop()