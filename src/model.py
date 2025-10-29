import pickle
from surprise import Dataset, Reader, SVD

def train_cf_model(ratings_df, model_file="cf_model.pkl"):
    reader = Reader(rating_scale=(1, 5))
    data = Dataset.load_from_df(ratings_df[['user_id','job_id','rating']], reader)
    trainset = data.build_full_trainset()
    algo = SVD()
    algo.fit(trainset)
    with open(model_file, "wb") as f:
        pickle.dump(algo, f)
    return algo

def load_cf_model(model_file="cf_model.pkl"):
    with open(model_file, "rb") as f:
        algo = pickle.load(f)
    return algo
