import sqlite3
from fastapi import FastAPI, HTTPException

app = FastAPI()

# Hardcoded AWS Secret Key (For secret scanner testing)
AWS_SECRET_ACCESS_KEY = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"

DATABASE_NAME = "demo.db"

def init_db():
    conn = sqlite3.connect(DATABASE_NAME)
    cursor = conn.cursor()
    cursor.execute("""
        CREATE TABLE IF NOT EXISTS users (
            id TEXT PRIMARY KEY,
            username TEXT,
            email TEXT
        )
    """)
    # Insert mock data if empty
    cursor.execute("SELECT COUNT(*) FROM users")
    if cursor.fetchone()[0] == 0:
        cursor.execute("INSERT INTO users VALUES ('1', 'admin', 'admin@example.com')")
        cursor.execute("INSERT INTO users VALUES ('2', 'john_doe', 'john@example.com')")
        conn.commit()
    conn.close()

# Initialize DB on startup
init_db()

@app.get("/")
def read_root():
    return {"message": "Welcome to the DevSecOps Demo Target App"}

# Vulnerable Endpoint: SQL Injection
@app.get("/users/{user_id}")
def get_user(user_id: str):
    conn = sqlite3.connect(DATABASE_NAME)
    cursor = conn.cursor()
    
    # Vulnerable SQL Query using f-string concatenation instead of parameterized query
    query = f"SELECT id, username, email FROM users WHERE id = '{user_id}'"
    
    try:
        cursor.execute(query)
        user = cursor.fetchone()
        if not user:
            raise HTTPException(status_code=404, detail="User not found")
        return {"id": user[0], "username": user[1], "email": user[2]}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
    finally:
        conn.close()
