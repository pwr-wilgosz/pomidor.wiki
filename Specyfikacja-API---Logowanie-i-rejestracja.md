## Autoryzacja użytkownika

### Logowanie

    POST http://tomato-cal.herokuapp.com/login.json

**Wymagane parametry:**

* user:
  * email
  * password

**Statusy odpowiedzi:**

* 200 - ok
* 403 - unauthorised

**Odpowiedzi:**

* Correct (200)

    { 
        "status": 200, 
        "access_token" : "abcdefgh" 
    }

* Invalid (403)

        { 
            "message" : "Invalid email or password", 
            "status": 403
        }