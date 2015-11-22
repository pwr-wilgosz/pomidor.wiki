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
                    "user_id": 1,
                    "name": "This is sample list",
                    "identifier": "serv_cklsjef323sd3"
                    "created_at": "2013-05-30T13:47:41Z",
                    "updated_at": "2013-05-30T13:47:41Z"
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
                    "user_id": 1,
                    "user": {
                      "id"=>1, 
                      "created_at"=>"2015-11-22T15:47:22.701Z", 
                      "updated_at"=>"2015-11-22T15:47:22.768Z",
                      "email"=>"email1@example.com"
                    }
                    "name": "This is sample list",
                    "identifier": "serv_cklsjef323sd3"
                    "created_at": "2013-05-30T13:47:41Z",
                    "updated_at": "2013-05-30T13:47:41Z"
                    "tasks": [
                      {
                        "id: 1,
                        "name: "Task 1",
                        "identifier": "serv_cklsjef323sd3",
                        "description": "Sample Text",
                        "priority": 3,
                        "duration": 2, 
                        "position_x": 12,
                        "position_y": 84
                      }
                    ]
                }
        }


## Tworzenie listy

    POST http://tomato-cal.herokuapp.com/lists.json

Wymagane argumenty

* access_token - token identyfikujący użytkownika
* name - unikalny tytuł

**Statuses:**

* 200 - ok
* 403 - forbidden
* 406 - not acceptable - validation error

**Odpowiedzi:**

* Correct (201)

          {
            "list":
                {
                    "id": 1,
                    "user_id": 1,
                    "user": {
                      "id"=>1, 
                      "created_at"=>"2015-11-22T15:47:22.701Z", 
                      "updated_at"=>"2015-11-22T15:47:22.768Z",
                      "email"=>"email1@example.com"
                    }
                    "name": "This is sample list",
                    "identifier": "serv_cklsjef323sd3"
                    "created_at": "2013-05-30T13:47:41Z",
                    "updated_at": "2013-05-30T13:47:41Z"
                    "tasks": []
                }
          }
