import redis, json
from src.config import REDIS_CONFIG, TOP_N

def save_topn_to_redis(algo, jobs_df, ratings_df):
    r = redis.Redis(**REDIS_CONFIG)
    r.flushdb()
    user_ids = ratings_df['user_id'].unique()
    for user_id in user_ids:
        recs = []
        for job_id in jobs_df['job_id']:
            score = algo.predict(user_id, job_id).est
            recs.append((job_id, score))
        recs.sort(key=lambda x: x[1], reverse=True)
        top_jobs = [jid for jid, score in recs[:TOP_N]]
        # Lưu dưới dạng JSON
        r.set(f"user:{user_id}:topn", json.dumps(top_jobs))
    print("Top-N saved to Redis.")

def get_topn_from_redis(user_id, jobs_df):
    r = redis.Redis(**REDIS_CONFIG)
    val = r.get(f"user:{user_id}:topn")
    if val:
        job_ids = json.loads(val)  # đọc JSON trở về list
        result = []
        for jid in job_ids:
            title = jobs_df.loc[jobs_df['job_id'] == jid, 'title'].values[0]
            result.append({"job_id": jid, "title": title})
        return result
    return []