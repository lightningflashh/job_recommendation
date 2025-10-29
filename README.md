<h1 align="center">🚀 Job Recommendation System</h1>

<p align="center">
  <img src="https://img.shields.io/badge/Python-3.11-blue?logo=python&logoColor=white" alt="Python"/>
  <img src="https://img.shields.io/badge/FastAPI-0.110+-009688?logo=fastapi&logoColor=white" alt="FastAPI"/>
  <img src="https://img.shields.io/badge/MySQL-8.0-orange?logo=mysql&logoColor=white" alt="MySQL"/>
  <img src="https://img.shields.io/badge/Redis-7.0-red?logo=redis&logoColor=white" alt="Redis"/>
  <img src="https://img.shields.io/badge/Docker-Enabled-2496ED?logo=docker&logoColor=white" alt="Docker"/>
  <img src="https://img.shields.io/badge/License-MIT-green" alt="License"/>
</p>

<p align="center">
  <b>🔍 Hệ thống gợi ý việc làm thông minh sử dụng Collaborative Filtering (CF)</b><br/>
  <i>Triển khai với FastAPI, MySQL, Redis, và Docker Compose</i>
</p>

---

## 🧩 Kiến trúc tổng quan

```
MySQL  ↔  FastAPI (CF Model)  ↔  Redis Cache
```

- **MySQL**: Lưu thông tin người dùng, công việc, và lịch sử đánh giá (`user_job_rating`)
- **FastAPI**: Huấn luyện mô hình CF, tính toán và cung cấp API gợi ý
- **Redis**: Cache top-N kết quả gợi ý để truy xuất nhanh

---

## 🛠️ Stack công nghệ

| Thành phần        | Công nghệ                                                                          |
| ----------------- | ---------------------------------------------------------------------------------- |
| 🐍 Ngôn ngữ       | Python 3.11                                                                        |
| ⚡ Framework      | FastAPI                                                                            |
| 📔️ CSDL          | MySQL 8                                                                            |
| 🧮 Gợi ý          | Collaborative Filtering (CF)                                                       |
| 🧠 Cache          | Redis 7                                                                            |
| 📦 Container      | Docker & Docker Compose                                                            |
| 📚 Thư viện chính | `pandas`, `numpy`, `scikit-learn`, `redis`, `sqlalchemy`, `mysql-connector-python` |

---

## 📂 Cấu trúc thư mục

```
.
├── app/
│   ├── main.py              # Entry point API
│   ├── routes/              # Các endpoint
│   └── models/              # Định nghĩa các entity (Job, User, Rating)
│
├── src/
│   ├── config.py            # Config DB & Redis
│   ├── db.py                # Kết nối và lấy dữ liệu từ MySQL
│   ├── model.py             # Huấn luyện mô hình CF
│   └─ recommender.py       # Cache top-N vào Redis
│
├── scripts/
│   ├── train_model.py       # Script huấn luyện định kỳ
│   └─ utils.py             # Hàm phụ trợ
│
├── data/                    # Lưu file mô hình (cf_model.pkl)
│
├── Dockerfile.dev
├── Dockerfile.prod
├── docker-compose.yml
├── environment.yml
├── .gitignore
└─ README.md
```

---

## ⚙️ Cách chạy dự án

### 🚧 1️⃣ Clone project

```bash
git clone https://github.com/yourname/job-recommendation.git
cd job-recommendation
```

### 🐳 2️⃣ Chạy bằng Docker Compose

```bash
docker compose up -d --build
```

🖉 Sau khi chạy thành công:

- **API:** [http://localhost:8000](http://localhost:8000)
- **MySQL:** localhost:3310
- **Redis:** localhost:6379

---

## 🧠 Huấn luyện mô hình CF thủ công

```bash
docker exec -it job-cf-api bash
python scripts/train_model.py
```

File mô hình được lưu tại:
📦 `data/cf_model.pkl`

---

## 🔥 API Endpoints

| Endpoint               | Method | Mô tả                                 |
| ---------------------- | ------ | ------------------------------------- |
| `/recommend/{user_id}` | GET    | Lấy danh sách việc làm gợi ý cho user |
| `/train`               | POST   | Huấn luyện lại mô hình CF             |
| `/health`              | GET    | Kiểm tra trạng thái API               |

---

## 🌍 Biến môi trường

| Biến          | Mô tả       | Giá trị mặc định |
| ------------- | ----------- | ---------------- |
| `DB_HOST`     | Host MySQL  | `mysql`          |
| `DB_USER`     | User DB     | `root`           |
| `DB_PASSWORD` | Mật khẩu DB | `123456`         |
| `DB_NAME`     | Tên DB      | `job_system`     |
| `REDIS_HOST`  | Host Redis  | `redis`          |
| `REDIS_PORT`  | Port Redis  | `6379`           |

---

## 🧱 Deploy Production

```bash
docker compose -f docker-compose.yml -f docker-compose.prod.yml up -d --build
```

---

## ⏱️ Cronjob Training (Tùy chọn)

Tự động train model hàng ngày trong container:

```bash
# Mở bash vào container
docker exec -it job-cf-api bash

# Thêm cron job (chạy mỗi 6 tiếng)
echo "0 */6 * * * python scripts/train_model.py" >> /etc/crontabs/root
```

---

## 📊 Ví dụ Output API

```json
{
  "user_id": 1,
  "recommendations": [
    { "job_id": 4, "title": "DevOps Engineer" },
    { "job_id": 1, "title": "Backend Developer" },
    { "job_id": 12, "title": "System Administrator" },
    { "job_id": 10, "title": "Security Analyst" },
    { "job_id": 11, "title": "UX Designer" }
  ]
}
```

---

## 🧑‍💻 Tác giả

**👋 cheesethank**
📧 [thanhchi0429@gmail.com](mailto:youremail@example.com)
🌐 [GitHub](https://github.com/lightningflashh)
