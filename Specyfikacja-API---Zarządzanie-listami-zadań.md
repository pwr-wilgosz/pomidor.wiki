## Każdy użytkownik:

### Pobranie list zadań:

Założenie jest takie, że każdy użytkownik ma dostęp wyłącznie do swoich list.

    GET http://tomato-cal.herokuapp.com/lists?access_token="abc23@klj1309"

Wymagane argumenty

* access_token - token identyfikujący użytkownika

**Statusy:**

* 200 - ok
* 403 - not authorized

**Odpowiedzi:**

* Poprawna (200) - zwracana jest tablica list wraz z tablicami zadań danej listy

        {
            "lists_count": 9,
            "lists": [
                {
                    "id": 1,
                    "title": "This is sample list",
                    "created_at": "2013-05-30T13:47:41Z",
                    "status": "published",
                    "tasks": [
                      {
                        "id: 1,
                        "title: "Task 1",
                        "description": "Sample Text"
                        "start_time": "1-01-2015",
                        "end_time": "11-11-2015
                      }
                    ]
                }
            ]
        }

### Pobranie pojedynczej listy zadań:

    GET http://tomato-cal.herokuapp.com/lists/1?access_token="abc23@klj1309"

Wymagane argumenty

* access_token - token identyfikujący użytkownika
* id - id identyfikujące daną listę

**Statusy:**

* 200 - ok
* 403 - not authorized

**Odpowiedzi:**

* Poprawna (200) - zwracana jest pojedyncza lista wraz z tablicą zadań.

        {
            "list":
                {
                    "id": 1,
                    "title": "This is sample list",
                    "created_at": "2013-05-30T13:47:41Z",
                    "status": "published",
                    "tasks": [
                      {
                        "id: 1,
                        "title: "Task 1",
                        "description": "Sample Text"
                        "start_time": "1-01-2015",
                        "end_time": "11-11-2015
                      }
                    ]
                }
        }


## Tworzenie listy

    POST http://tomato-cal.herokuapp.com/lists.json

Wymagane argumenty

* access_token - token identyfikujący użytkownika
* title - unikalny tytuł

**Statuses:**

* 200 - ok
* 403 - forbidden
* 406 - not acceptable - validation error

**Odpowiedzi:**

* Correct (200)

        {
              "message": "Congratulations! You have added a new Post: %{name}",
                {
                    "id": 1,
                    "title": "This is sample list",
                    "created_at": "2013-05-30T13:47:41Z",
                    "status": "published",
                    "tasks": []
                }
        }
