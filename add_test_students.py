# run with python ./backend/manage.py shell < ./add_test_students.py
from myproject.accounts.models import CustomUser

# This is the hashed version of 'test', as already stored in the DB (password: Testtest1234!)
hashed_password = 'pbkdf2_sha256$1000000$Dk8Fprw9DeS8asz1xfiVKk$7Go0glABjs+7CnaZ4c2S196FV5jMlfuzOcu5eCpZOHM='

for i in range(1, 100):
    username = f'student{i}'
    email = f'{username}@example.com'

    if not CustomUser.objects.filter(username=username).exists():
        user = CustomUser(
            username=username,
            email=email,
            password=hashed_password,
            role='student',
            is_active=True
        )
        user.save()
        print(f'✅ Created {username}')
    else:
        print(f'⚠️ {username} already exists')
