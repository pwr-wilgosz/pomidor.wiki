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
                "id" => task.id,
                "name" => task.name,
                "list_id" => task.list_id,
                "priority"=>1,
                "created_at" => task.created_at.strftime("%FT%T.%3NZ"),
                "updated_at" => task.updated_at.strftime("%FT%T.%3NZ"),
                "identifier" => task.identifier,
                "x"=>task.x,
                "y"=>task.y,
                "duration" => task.duration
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

* Poprawna (200) - zwracane jest pojedyncze zadanie.

        {
          "task" => {
            "id" => task.id,
            "name" => task.name,
            "list_id" => task.list_id,
            "priority"=>1,
            "created_at" => task.created_at.strftime("%FT%T.%3NZ"),
            "updated_at" => task.updated_at.strftime("%FT%T.%3NZ"),
            "identifier" => task.identifier,
            "x"=>task.x,
            "y"=>task.y,
            "duration" => task.duration,
            "list" => {
              "id"=>list.id,
              "name"=>list.name,
              "identifier"=>list.identifier,
              "created_at"=>list.created_at.strftime("%FT%T.%3NZ"),
              "updated_at"=>list.updated_at.strftime("%FT%T.%3NZ"),
              "user_id"=>list.user_id
            }
          }
        }

## Tworzenie zadania

    POST http://tomato-cal.herokuapp.com/lists/1/tasks.json

Wymagane argumenty

* access_token - token identyfikujący użytkownika
* title - unikalny tytuł

**Statuses:**

* 201 - created
* 403 - forbidden
* 406 - not acceptable - validation error

**Odpowiedzi:**

* Correct (201)

        {
          "task" => {
            "id" => task.id,
            "name" => task.name,
            "list_id" => task.list_id,
            "priority"=>1,
            "created_at" => task.created_at.strftime("%FT%T.%3NZ"),
            "updated_at" => task.updated_at.strftime("%FT%T.%3NZ"),
            "identifier" => task.identifier,
            "x"=>task.x,
            "y"=>task.y,
            "duration" => task.duration,
            "list" => {
              "id"=>list.id,
              "name"=>list.name,
              "identifier"=>list.identifier,
              "created_at"=>list.created_at.strftime("%FT%T.%3NZ"),
              "updated_at"=>list.updated_at.strftime("%FT%T.%3NZ"),
              "user_id"=>list.user_id
            }
          }
        }