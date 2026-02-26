from pyspark.sql import SparkSession
import pyspark.sql.functions as F

spark = SparkSession.builder.appName("EcommerceAnalysis").getOrCreate()

# Load CSV
df_orders = spark.read.option("header", True).csv("/path/to/orders.csv")

# Aggregation
df_agg = df_orders.groupBy("product").agg(
    F.sum("total_amount").alias("total_revenue"),
    F.sum("tax_amount").alias("total_tax"),
    F.avg("total_amount").alias("avg_order_amount")
)

# Save aggregated data
df_agg.write.mode("overwrite").parquet("/path/to/output/product_summary")