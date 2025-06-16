## ✅ SmartTextEval — Installation Guide (Windows)

### 💡 Requirements

- [Python 3.12](https://www.python.org/downloads/)
- [uv](https://github.com/astral-sh/uv) (fast dependency manager)

To install `uv`:

```powershell
pip install uv
```

---

### 🚀 Installation Steps

Open PowerShell in the project root (`SmartTextEval`) and run:

```powershell
.\install.ps1
```

This script will:

1. Create the virtual environment (`.venv`)
2. Install project dependencies from `pyproject.toml`
3. Activate the virtual environment
4. Ensure `pip` is available inside it
5. Download the `fr_core_news_sm` spaCy model
6. Apply Django migrations
7. Use the pre-filled `db.sqlite3` (already includes 100 test students)

---

### ▶️ Running the App

After installation:

```powershell
. .venv\Scripts\Activate.ps1
python backend/manage.py runserver
```

Then open your browser and visit: [http://127.0.0.1:8000](http://127.0.0.1:8000)

---

### 🧪 Post-Installation Test

To confirm the app is working properly:

1. Log in with the following credentials:
   - **Username:** `student99`
   - **Password:** `Testtest1234!`

2. Type some text in an exercise field and click **Valider**.

3. Run this command to verify that the typing event was recorded:

```powershell
.\check_last_typing_event.ps1
```

✅ You should see the timestamp of the last recorded typing event from the database.

> ⚠️ **Warning for Firefox users (normal mode)**  
> Some privacy extensions (like uBlock Origin, Ghostery, Qwant VIPrivacy) or strict privacy settings may block requests required to save typed text.  
> **Solution:** test in private browsing mode or use Chrome, or temporarily disable extensions for `localhost`.  
> A script (`check_typing_event.ps1` or `check_typing_event.sh`) is provided to verify whether typing events are being saved to the database.
