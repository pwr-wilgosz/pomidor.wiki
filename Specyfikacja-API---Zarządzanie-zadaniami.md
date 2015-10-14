## Każdy użytkownik:

### Pobranie zadań danej listy:

Założenie jest takie, że każdy użytkownik ma dostęp wyłącznie do swoich zadań.

    GET http://tomato-cal.herokuapp.com/lists/1/tasks?access_token="abc23@klj1309"

Wymagane argumenty

* access_token - token identyfikujący użytkownika
* list_id - identyfikacja listy

**Statusy:**

* 200 - ok
* 403 - not authorized

**Odpowiedzi:**

* Poprawna (200) - zwracana jest tablica list wraz z tablicami zadań danej listy

        {
            "tasks_count": 9,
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

### Pobranie pojedynczego zadania:

    GET http://tomato-cal.herokuapp.com/lists/1/tasks/1?access_token="abc23@klj1309"

Wymagane argumenty

* access_token - token identyfikujący użytkownika
* list_id - id identyfikujące daną listę
* id - id identyfikujące dane zadanie

**Statusy:**

* 200 - ok
* 403 - not authorized

**Odpowiedzi:**

* Poprawna (200) - zwracana jest pojedyncza lista wraz z tablicą zadań.

        {
            "task": [
                  {
                    "id: 1,
                    "title: "Task 1",
                    "description": "Sample Text"
                    "start_time": "1-01-2015",
                    "end_time": "11-11-2015
                  }
            ]
        }


## Tworzenie zadania

    POST http://tomato-cal.herokuapp.com/lists/1/tasks.json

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
              "message": "Congratulations! You have added a new task: %{name}",
                {
                    "id: 1,
                    "title: "Task 1",
                    "description": "Sample Text"
                    "start_time": "1-01-2015",
                    "end_time": "11-11-2015                
                }
        }
