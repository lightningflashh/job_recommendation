import time
import pandas as pd
import redis
from fastapi import FastAPI
from src.config import DB_CONFIG, REDIS_CONFIG, TOP_N
from src.db import fetch_jobs, fetch_user_activity
from src.model import train_cf_model
from src.recommender import save_topn_to_redis, get_topn_from_redis
import mysql.connector

# ---------------------------
# Các hàm chờ service
# ---------------------------
def wait_mysql(timeout=30, interval=2):
    start = time.time()
    while True:
        try:
            conn = mysql.connector.connect(**DB_CONFIG)
            conn.close()
            print("MySQL is ready!")
            return
        except mysql.connector.Error:
            if time.time() - start > timeout:
                raise
            print("Waiting for MySQL...")
            time.sleep(interval)

def wait_redis(timeout=30, interval=1):
    r = redis.Redis(**REDIS_CONFIG)
    start = time.time()
    while True:
        try:
            if r.ping():
                print("Redis is ready!")
                return
        except redis.ConnectionError:
            if time.time() - start > timeout:
                raise
            print("Waiting for Redis...")
            time.sleep(interval)

# ---------------------------
# Chờ MySQL và Redis trước khi load dữ liệu
# ---------------------------
wait_mysql()
wait_redis()

# ---------------------------
# Khởi tạo FastAPI
# ---------------------------
app = FastAPI()

print("Fetching jobs and ratings...")
jobs_df = fetch_jobs()
ratings_df = fetch_user_activity()

print("Training CF model...")
algo = train_cf_model(ratings_df)

print("Saving top-N to Redis...")
save_topn_to_redis(algo, jobs_df, ratings_df)
print("Done!")

@app.get("/recommend/{user_id}")
def recommend(user_id: int):
    recommendations = get_topn_from_redis(user_id, jobs_df)
    return {"user_id": user_id, "recommendations": recommendations}