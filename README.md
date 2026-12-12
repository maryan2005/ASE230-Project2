\# Task Tracker API — Project 2



\## Project Overview



This project implements a Task Tracker REST API using Laravel 13, PHP 8.4, MySQL 8.0, Docker Compose, and NGINX. It also includes a browser-based API test client and a Hugo documentation website.



The API allows users to create and manage projects and tasks. It uses Laravel Eloquent ORM for database operations and Laravel Sanctum for token-based authentication.



\## Prerequisites



Before running the project, install:



\- Docker Desktop

\- Git Bash or another Bash-compatible terminal

\- Git



Make sure Docker Desktop is running before starting the setup.



\## Start the Application



1\. Open Git Bash in the project folder.

2\. Navigate to the code directory:



&#x20;  ```bash

&#x20;  cd code

&#x20;  ```



3\. Run the setup script:



&#x20;  ```bash

&#x20;  bash setup.sh

&#x20;  ```



The setup script checks Docker, creates the Laravel application when needed, configures the environment, builds and starts the containers, installs API support, runs database migrations, and seeds sample data.



\### Application URLs



\- API base URL: http://localhost:8000/api

\- Browser test client: http://localhost:8000/test\_client.html



\### Demo Login



\- Email: `demo@example.com`

\- Password: `password123`



Use the demo credentials to obtain a Sanctum Bearer token through the login endpoint.



\## Docker Services



The application uses three Docker services:



| Service | Purpose |

|---|---|

| NGINX | Receives HTTP requests on port 8000 and forwards PHP requests |

| PHP | Runs the Laravel application using PHP-FPM 8.4 |

| MySQL | Stores project, task, and user data using MySQL 8.0 |



MySQL includes a health check. PHP waits for MySQL to become healthy, and NGINX waits for PHP to become healthy.



\## API Endpoints



\### Authentication



| Method | Endpoint | Description |

|---|---|---|

| POST | `/api/login` | Authenticate and receive a Bearer token |

| POST | `/api/logout` | Revoke the current token (protected) |



\### Projects



| Method | Endpoint | Description |

|---|---|---|

| GET | `/api/projects` | Retrieve all projects |

| GET | `/api/projects/{project}` | Retrieve one project |

| POST | `/api/projects` | Create a project (protected) |

| PUT | `/api/projects/{project}` | Update a project (protected) |

| DELETE | `/api/projects/{project}` | Delete a project |



\### Tasks



| Method | Endpoint | Description |

|---|---|---|

| GET | `/api/tasks` | Retrieve all tasks |

| GET | `/api/tasks/{task}` | Retrieve one task |

| POST | `/api/tasks` | Create a task (protected) |

| PUT | `/api/tasks/{task}` | Update a task (protected) |

| DELETE | `/api/tasks/{task}` | Delete a task |



The API uses JSON responses. Validation errors return HTTP 422, missing resources return HTTP 404, and missing or invalid authentication tokens return HTTP 401.



\## Authentication



The API uses Laravel Sanctum personal access tokens.



To authenticate:



1\. Send a POST request to `/api/login`.

2\. Include the demo email and password in the JSON request body.

3\. Copy the returned token.

4\. Include the token in the Authorization header for protected endpoints:



&#x20;  ```text

&#x20;  Authorization: Bearer YOUR\_TOKEN

&#x20;  ```



The logout endpoint revokes the current access token.



\## Running the Tests



From the `code` directory, run:



```bash

bash test\_curl.sh

```



The test script checks login, project and task operations, protected requests, missing and invalid tokens, validation errors, missing resources, and logout.



The browser test client is also available at:



http://localhost:8000/test\_client.html



It provides a browser interface for testing authentication and project and task operations.



\## Stop the Application



From the `code` directory, run:



```bash

docker compose down

```



To stop the containers and remove the database volume and its stored data, run:



```bash

docker compose down -v

```



\*\*Warning:\*\* The second command deletes the database data. The setup script can recreate the database and seed sample records.



\## Project Structure



```text

project2/

├── README.md

├── project2\_rubric.md

├── code/

│   ├── setup.sh

│   ├── docker-compose.yml

│   ├── env.example

│   ├── test\_curl.sh

│   ├── docker/

│   │   ├── nginx/

│   │   ├── php/

│   │   └── mysql/

│   └── api-src/

│       ├── app/

│       ├── routes/

│       ├── database/

│       └── public/

├── plan/

│   └── plan.md

└── presentation/

&#x20;   ├── hugo.toml

&#x20;   ├── content/

&#x20;   ├── layouts/

&#x20;   ├── static/

&#x20;   ├── github/

&#x20;   └── gitignore

```



\## Sources and Adaptations



\- Used the Project 2 assignment instructions, rubric, and provided starter materials as references.

\- Built the Task Tracker API using Laravel, Eloquent models, migrations, seeders, and Sanctum authentication.

\- Adapted the Docker configuration to run NGINX, PHP-FPM, and MySQL together.

\- Created a setup script to automate application setup and database initialization.

\- Created a Bash test script and browser-based test client to verify API functionality.

\- Used AI assistance for guidance, troubleshooting, code organization, and documentation.



\## Project Links



Add your actual links before submitting:



\- Code repository: \[Add your GitHub code repository URL]

\- Hugo repository: \[Add your GitHub Pages repository URL]

\- Published documentation website: \[Add your published website URL]



