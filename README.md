# Publishing House Manager

A Java 21 web application backed by MariaDB for managing publications, editions/issues, editors and payments, distributors and orders, and financial reports.

## Project Code and Where to Find It

| File / Directory | Purpose |
| :--- | :--- |
| [`.github/workflows/test-box.yml`](.github/workflows/test-box.yml) | **Spoke CI/CD workflow** — calls the central reusable workflow in [`Lliam-Rankins/test-box`](https://github.com/Lliam-Rankins/test-box/blob/master/.github/workflows/central-test.yml) |
| [`src/main/java/publishinghouse/`](src/main/java/publishinghouse/) | Application entry point (`Main.java`), database layer (`DBManager.java`), HTML/HTTP helpers (`HttpUtils.java`), domain classes, and HTTP handlers |
| [`src/test/java/publishinghouse/`](src/test/java/publishinghouse/) | JUnit 5 test suites (`DistributorTest.java`, `PeopleTest.java`, `PublicationTest.java`, `ReportsTest.java`) |
| [`pom.xml`](pom.xml) | Maven configuration (Java 21, JUnit 5, MariaDB JDBC driver, strict `-Xlint:all` compiler warnings) |
| [`Dockerfile`](Dockerfile) | Container build and entrypoint handling `LINT=true` (`mvn compile`), `TEST=true` (`mvn test`), or runtime startup |
| [`compose.yml`](compose.yml) | Local multi-container stack (`db` MariaDB 11 with healthcheck + `app` Java server) |
| [`.env.template`](.env.template) | Template for local environment variables |

## CI/CD Workflow ([`.github/workflows/test-box.yml`](.github/workflows/test-box.yml))

This repository acts as a spoke to the central `test-box` pipeline with `enable_lint: true`, `enable_deploy: true`, and `release_only: true`:

- **Push to `dev` or Pull Request (`main`, `dev`, `release`, `release/**`)**: Runs containerized `lint` (`mvn compile` with `-Xlint:all` and `failOnWarning`) and `test` (`mvn test` against MariaDB).
- **Push / Merge to `release` (or `release/**`)**: Runs `lint` and `test`, publishes a multi-architecture (`linux/amd64`, `linux/arm64`) Docker image to GHCR, and triggers automated Blue/Green deployment.

## Running Locally with Docker Compose

1. Create your environment file from the template:
   ```bash
   cp .env.template .env
   ```
2. Start MariaDB and the web application:
   ```bash
   docker compose up --build
   ```
3. Open `http://localhost:8080/` in your browser.
4. Run the test suite in containers:
   ```bash
   TEST=true docker compose up --build --abort-on-container-exit --exit-code-from app
   ```
