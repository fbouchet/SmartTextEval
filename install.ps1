# Step 1: Create or reset venv
uv venv

# Step 2: Install dependencies
uv pip install -r pyproject.toml

# Step 3: Activate virtual environment
. .venv\Scripts\Activate.ps1

# Step 4: Ensure pip exists in this environment
python -m ensurepip --upgrade

# Step 5: Download the required spaCy model
python -m spacy download fr_core_news_sm

# Step 6: Create the sqlite DB and migrations
python ./backend/manage.py makemigrations
python ./backend/manage.py migrate
