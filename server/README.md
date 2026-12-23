<!-- Purpose: How to run and test the server. -->
# Server: FastAPI server

## Run the server

From the repo folder (made with Python 3.14.4):

~~~bash
cd server
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
cp -n .env.example .env
python -m uvicorn app.main:app --reload
~~~

Open http://127.0.0.1:8000/health to see `{"status":"ok"}`.

## Run the test

With the virtual environment active, inside `server/`:

~~~bash
python -m pytest -v
~~~
