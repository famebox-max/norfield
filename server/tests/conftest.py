# Purpose: Keeps tests away from the real database.
import os

os.environ["DATABASE_URL"] = ""
