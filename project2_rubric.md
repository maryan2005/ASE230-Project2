# Project 2 Grading and Self-Assessment

**Total: 100 points**

> Submit **one ZIP file** that contains everything, including this completed rubric and your `README.md`. **If the rubric or `README.md` is missing, the submission cannot be graded.**

## Rules

- Fill in the score and the short answers yourself before you submit. The instructor may adjust any score after checking the actual result.
- Credit is for **working behavior**, not for the presence of files. TODO placeholders, a script that exits with an error, and tests that send no requests earn no credit.
- Use **your own Project 1 domain**. The same `students` / `courses` domain from course example gives **0** for the Laravel REST API section.
- Individual work. AI may help you understand or debug your own code. AI-generated work that you cannot explain is an academic integrity violation and the project receives zero.
- **Cite** every Module 2 and Module 3 file you adapted in the README (Sources and Adaptations).
- **No hidden files in the ZIP** (names that start with a dot, such as `.git`, `.env`, `.DS_Store`, `.github`, `.gitignore`, and `__MACOSX`). A ZIP with hidden files can lose **up to 50%** of the total points.

## Links

- Code repository:
- Hugo repository (`yourusername.github.io`):
- Published site URL:
- ZIP file name and size:
- Screenshot paths (deployment, Actions run, published site):

---

## 1. Laravel REST API (35)

| Item | Points | Earned |
|---|---:|---:|
| At least 10 resource endpoints work, using my own Project 1 domain, with validated input and JSON errors (1.5 each) | 15 | [ /15] |
| Eloquent models, migrations, and seeders (no raw SQL for application data) | 10 | [ /10] |
| Sanctum: login and logout work, and at least 2 of the 10 endpoints are protected (`401` for a missing or invalid token) | 10 | [ /10] |

- Errors return JSON with proper status codes (`404`, `422`, ...).
- Endpoints (and any changes from Project 1):
- Models and tables:
- Protected endpoints:

## 2. API Tests (10)

| Item | Points | Earned |
|---|---:|---:|
| `code/test_curl.sh` tests all endpoints and login, and each protected endpoint with a valid, a missing, and an invalid token | 5 | [ /5] |
| `code/api-src/public/test_client.html` does the same and is opened through nginx (`http://localhost:8000/test_client.html`), not `file://` | 5 | [ /5] |

## 3. Docker, NGINX, and `setup.sh` (25)

| Item | Points | Earned |
|---|---:|---:|
| `docker-compose.yml` runs nginx, php (PHP-FPM), and mysql; MySQL has a healthcheck and php waits for it; Laravel `^13.0`, PHP `8.4-fpm`, and MySQL `8.0` are pinned; `env.example` has demo `MYSQL_*` values only, and `setup.sh` creates the Laravel `.env` with matching `DB_*` values; my API responds at `http://localhost:8000` | 8 | [ /8] |
| `bash setup.sh` builds and starts everything from a fresh copy (no `code/laravel/`, no Docker volumes) and again on the running stack; stops with an error if a step fails; no absolute paths | 10 | [ /10] |
| Code pushed to a GitHub repository (valid link) | 3 | [ /3] |
| `README.md` has prerequisites, start, demo account, tests, stop and reset, and **Sources and Adaptations** | 2 | [ /2] |
| Screenshot shows `docker compose ps` and an API response through nginx | 2 | [ /2] |

- Docker files:
- Course example adapted for `setup.sh`:

## 4. Hugo and GitHub Actions (30)

| Item | Points | Earned |
|---|---:|---:|
| Project 1 documents converted to Hugo pages: API tutorial (every endpoint with a request and a response) and Deployment (`setup.sh`, three containers, screenshot) | 10 | [ /10] |
| Home, About, and Projects pages describe **my own work** (no sample names or links) | 5 | [ /5] |
| Complete Hugo source and `.github/workflows/hugo.yml` are on GitHub; `hugo --minify` builds all pages without `-D` | 10 | [ /10] |
| Site is published and the required pages are reachable (Actions run and site screenshots) | 3 | [ /3] |
| A second content change appeared on the live site | 2 | [ /2] |

- Page file names:
- Course workflow adapted:

---

## Final Checklist

- [ ] I completed this project myself and can explain every part, including `setup.sh`.
- [ ] My API uses my own Project 1 domain, not `students` / `courses`.
- [ ] I tested `bash setup.sh` in a fresh copy after `docker compose down -v`, and it ended with all three containers running. I ran it a second time on the running stack.
- [ ] I tested the README instructions exactly as written.
- [ ] I cited the course files I adapted, other sources, and any AI help in the README.
- [ ] I pushed both GitHub repositories and verified the published site and a second update.
- [ ] I copied the contents of `presentation/` to the root of my `yourusername.github.io` repository and renamed `gitignore` to `.gitignore` and `github/` to `.github/` there; `hugo.toml` and `.github/workflows/hugo.yml` are at that repository's root.
- [ ] I started from a copy of `submission_example/` renamed to `project2/`, and my ZIP contains the folder `project2/` (not `submission_example/`).
- [ ] My ZIP includes `code/api-src/`, `env.example`, `gitignore`, and `github/workflows/hugo.yml`, and excludes `vendor/`, `node_modules/`, `code/laravel/`, `presentation/public/`, and real secrets.
- [ ] My ZIP contains **no hidden files** (no names starting with a dot, no `__MACOSX`): `unzip -l project2.zip | grep -E '/\.|__MACOSX'` prints nothing.
- [ ] I updated my HW4 `plan.md`.

## Total

| Section | Points | Earned |
|---|---:|---:|
| Laravel REST API | 35 | [ /35] |
| API Tests | 10 | [ /10] |
| Docker, NGINX, and `setup.sh` | 25 | [ /25] |
| Hugo and GitHub Actions | 30 | [ /30] |
| **Total** | **100** | [ /100] |
