## Autoryzacja użytkownika

### Logowanie

    POST http://tomato-cal.herokuapp.com/api/login

**Wymagane parametry:**

* user:
  * email
  * password

**Statusy odpowiedzi:**

* 200 - ok
* 401 - invalid data
* 403 - unauthorised
* 422 - unprocessable entity

**Odpowiedzi:**

* Correct (200)

    { 
        "message": "Sign in sucessfull", 
        "access_token" : "abcdefgh" 
    }

* Invalid (401)

        { 
            "message" : "Invalid email or password", 
            "access_token" : null 
        }

### Rejestracja

    POST http://tomato-cal.herokuapp.com/users

**Required params:**

* user
  * email
  * password
  * first_name
  * last_name

**Statuses:**

* 200 - ok
* 422 - unprocessable entity

**Correct (200)**

    {
        "id": 1,
        "username": "johnnybravo",
        "email": "johnybravo@example.com",
        "access_token": "abasdf2q3lsd"
        "status": 200
    }
