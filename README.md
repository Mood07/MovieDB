# 🎬 MovieDB — Movie Database with MySQL

A relational movie database built with MySQL — covering movies, directors, actors and cast relationships. Includes SQL queries for analysis and a Jupyter notebook for visualisations.

---

## 📋 Table of Contents

- 🎯 Project Overview
- 🧱 Tech Stack
- 📁 Project Structure
- 🗄️ Database Schema
- 🚀 How to Run
- 🔍 Example Queries
- 📊 Visualizations
- 👨‍💻 Author

---

## 🎯 Project Overview

MovieDB is a structured relational database containing 20 movies, 10 directors, 12 actors and their cast relationships. The project demonstrates:

- Relational database design with foreign keys
- SQL queries: JOINs, GROUP BY, HAVING, subqueries
- Python + MySQL integration via `mysql-connector-python`
- Visual analysis with Pandas, Matplotlib and Seaborn

---

## 🧱 Tech Stack

| Layer         | Tool                        |
| ------------- | --------------------------- |
| Database      | MySQL 8.0                   |
| GUI           | MySQL Workbench             |
| Language      | Python 3.8+                 |
| DB Connector  | mysql-connector-python      |
| Data wrangling| Pandas                      |
| Visualization | Matplotlib, Seaborn         |
| Environment   | Jupyter Notebook            |

---

## 📁 Project Structure

```
MovieDB/
├── README.md
├── sql/
│   ├── schema.sql        # Table definitions
│   ├── seed_data.sql     # Sample data (20 movies, 10 directors, 12 actors)
│   └── queries.sql       # 10 example SQL queries
└── notebooks/
    └── analysis.ipynb    # Visual analysis notebook
```

---

## 🗄️ Database Schema

Four tables linked by foreign keys:

**`directors`** — film directors.

| Column  | Type         | Notes       |
| ------- | ------------ | ----------- |
| id      | INT          | Primary key |
| name    | VARCHAR(100) | Director name |
| country | VARCHAR(50)  | Country of origin |

**`movies`** — one row per film.

| Column      | Type           | Notes                        |
| ----------- | -------------- | ---------------------------- |
| id          | INT            | Primary key                  |
| title       | VARCHAR(150)   | Movie title                  |
| year        | YEAR           | Release year                 |
| genre       | VARCHAR(50)    | Genre                        |
| rating      | DECIMAL(3,1)   | IMDb-style rating (0–10)     |
| duration    | INT            | Duration in minutes          |
| director_id | INT            | Foreign key → directors.id   |

**`actors`** — actors.

| Column  | Type         | Notes       |
| ------- | ------------ | ----------- |
| id      | INT          | Primary key |
| name    | VARCHAR(100) | Actor name  |
| country | VARCHAR(50)  | Country     |

**`movie_cast`** — many-to-many: movies ↔ actors.

| Column   | Type         | Notes                      |
| -------- | ------------ | -------------------------- |
| movie_id | INT          | Foreign key → movies.id    |
| actor_id | INT          | Foreign key → actors.id    |
| role     | VARCHAR(100) | Character name             |

---

## 🚀 How to Run

### 1. Set up the database

Open MySQL Workbench, connect to your local instance, then run:

```sql
-- Step 1: Create tables
source sql/schema.sql

-- Step 2: Insert sample data
source sql/seed_data.sql
```

Or copy-paste the contents of each file into the Query Editor and execute.

### 2. Install Python dependencies

```bash
pip install mysql-connector-python pandas matplotlib seaborn jupyter
```

### 3. Run the notebook

Open `analysis.ipynb`, update the password field in the connection cell, then run all cells.

```bash
jupyter notebook notebooks/analysis.ipynb
```

---

## 🔍 Example Queries

**Top rated movies:**
```sql
SELECT title, rating, genre
FROM movies
WHERE rating > 8.5
ORDER BY rating DESC;
```

**Average rating per director:**
```sql
SELECT d.name AS director, ROUND(AVG(m.rating), 2) AS avg_rating
FROM movies m
JOIN directors d ON m.director_id = d.id
GROUP BY d.id
ORDER BY avg_rating DESC;
```

**Most cast actors:**
```sql
SELECT a.name, COUNT(*) AS appearances
FROM movie_cast mc
JOIN actors a ON mc.actor_id = a.id
GROUP BY a.id
ORDER BY appearances DESC
LIMIT 5;
```

---

## 📊 Visualizations

### Number of Movies by Genre
![Movies by Genre](outputs/movies_by_genre.png)

### Average Rating by Director
![Average Rating by Director](outputs/avg_rating_by_director.png)

### Movie Rating Distribution
![Rating Distribution](outputs/rating_distribution.png)

### Movies Released by Year
![Movies by Year](outputs/movies_by_year.png)

---

## 👨‍💻 Author

**Berke Arda Turk**
Data Science & AI Enthusiast | Computer Science (B.ASc)
[🌐 Portfolio](https://berkeardaturk.com) · [💼 LinkedIn](https://www.linkedin.com/in/berke-arda-turk/) · [🐙 GitHub](https://github.com/BerkeArdaTurk21)
