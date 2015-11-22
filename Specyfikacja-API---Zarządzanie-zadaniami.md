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
                "id" => 1,
                "name" => "Test task",
                "priority"=> 1,
                "created_at"=>"2015-11-22T15:47:22.701Z", 
                "updated_at"=>"2015-11-22T15:47:22.768Z",
                "identifier" => task.identifier,
                "x"=> 104,
                "y"=> 45,
                "duration" => 3,
                "list_id" => 1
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
            "id" => 1,
            "name" => "Test task",
            "priority"=> 1,
            "created_at"=>"2015-11-22T15:47:22.701Z",
            "updated_at"=>"2015-11-22T15:47:22.768Z",
            "identifier" => task.identifier,
            "x"=> 104,
            "y"=> 45,
            "duration" => 3,
            "list_id" => 1,
            "list" => {
              "id"=>1,
              "name"=>"Test list",
              "identifier"=>"serv_13llzyI2k",
              "created_at"=>"2015-11-22T15:47:22.701Z",
              "updated_at"=>"2015-11-22T15:47:22.768Z",
              "user_id"=>1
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
            "id" => 1,
            "name" => "Test task",
            "priority"=> 1,
            "created_at"=>"2015-11-22T15:47:22.701Z",
            "updated_at"=>"2015-11-22T15:47:22.768Z",
            "identifier" => task.identifier,
            "x"=> 104,
            "y"=> 45,
            "duration" => 3,
            "list_id" => 1,
            "list" => {
              "id"=>1,
              "name"=>"Test list",
              "identifier"=>"serv_13llzyI2k",
              "created_at"=>"2015-11-22T15:47:22.701Z",
              "updated_at"=>"2015-11-22T15:47:22.768Z",
              "user_id"=>1
            }
          }
        }
