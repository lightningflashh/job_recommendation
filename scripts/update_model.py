from src.db import fetch_user_activity, fetch_jobs
from src.model import train_cf_model
from src.recommender import save_topn_to_redis

if __name__ == "__main__":
    print("Fetching data...")
    ratings_df = fetch_user_activity()
    jobs_df = fetch_jobs()

    print("Training CF model...")
    algo = train_cf_model(ratings_df)

    print("Saving top-N recommendations to Redis...")
    save_topn_to_redis(algo, jobs_df, ratings_df)

    print("Done!")
