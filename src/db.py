import pandas as pd
from sqlalchemy import create_engine
from src.config import DB_CONFIG


def get_engine():
    """Tạo SQLAlchemy engine từ DB_CONFIG."""
    url = f"mysql+mysqlconnector://{DB_CONFIG['user']}:{DB_CONFIG['password']}@{DB_CONFIG['host']}/{DB_CONFIG['database']}"
    return create_engine(url)

def fetch_user_activity():
    engine = get_engine()
    query = "SELECT user_id, job_id, rating FROM user_job_rating"
    df = pd.read_sql(query, engine)
    engine.dispose()
    return df

def fetch_jobs():
    engine = get_engine()
    df = pd.read_sql("SELECT * FROM jobs", engine)
    engine.dispose()
    return df
