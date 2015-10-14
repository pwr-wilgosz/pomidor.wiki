Poniżej znajduje się lista akceptowanych przez serwer zapytań od aplikacji, oraz lista zwracanych obiektów w formacie JSON.

## Obsługa błędów

Serwer nie powinien zwracać nieprzechwytywanych wyjątków, lecz obiekt JSON z odpowiednim polem statusu oraz odpowiednim opisem błędu:

### Forbidden

Ten błąd zwracany jest w przypadku próby wykonania nieautoryzowanej akcji, np. próby utworzenia listy/zadania bez wcześniejszego zalogowania.

Format:

    {
        "message": "You are not authorized to access this resource.",
        "status": 403
    }

### Not found

Próba odwołania do zasobu nieistniejącego na serwerze.

Format:

    {
        "message": "Resource is not found.",
        "status": 404
    }

### Unprocessable entity (422)

Nieprawidłowy format zapytania, na przykład gdy w parametrach do zadania podamy argumenty bez nazwy obiektu:

    {
        "name": "Test 1"
    }

zamiast:

    {
        "task":
            {
                "name": "Test 1"
            }
    }

Format:

    {
        "message": "Unprocessable entity.",
        "status": 422
    }

### Invalid (unauthorized) (401)

Autoryzacja jest możliwa, ale się nie udała (przy logowaniu, jeśli podamy nieprawidłowe dane)

Format: 

    {
        "message": "Incorrect email or password",
        "access_token" : null 
        "status": 401
    }

###Invalid (406)

Występuje, gdy nie są spełnione wymogi walidacji, np

    {
        "message": "List cannot be saved - please, review the errors below.",
        "list": {
            "errors": {
                "title": [
                    "can't be blank",
                    "has already been taken, but 'List 2 is available'
                ]
            }   
        } 
    }