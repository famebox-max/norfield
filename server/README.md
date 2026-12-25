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

## Accounts

Addresses start with `/api/v1/auth`: `register`, `login` and `logout` (all POST).

- A login lasts 7 days. `logout` needs `Authorization: Bearer <token>` and answers 204.
- 5 wrong passwords in a row block that account's login for 15 minutes.
- `logout` is not yet in the API contract.

**Data is temporary.** `app/store.py` keeps it in memory until Supabase is ready.
Supabase will also need `users.failed_login_count`, `users.locked_until`
and a `login_tokens` table (`id`, `user_id`, `token_hash`, `expires_at`,
`revoked_at`, `created_at`).
