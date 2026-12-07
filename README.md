# Lekker Fix

[![CI/CD](https://github.com/JessicaM-coder/lekker-fix/actions/workflows/ci.yml/badge.svg)](https://github.com/JessicaM-coder/lekker-fix/actions/workflows/ci.yml)
![.NET](https://img.shields.io/badge/.NET-11-512BD4?logo=dotnet)
![Docker](https://img.shields.io/badge/Docker-ready-2496ED?logo=docker&logoColor=white)

**Lekker Fix** is an IT helpdesk and ticketing system built with ASP.NET Core. Users log IT problems as tickets, and support staff track, assign and resolve them, so nothing gets lost in an inbox.

> *"Lekker"* is South African slang for *nice* or *great*. A lekker fix is one that just works.

---

## Features

- **Create tickets:** log an IT issue with a title, description, category and priority
- **Track status:** follow each ticket from *Open* → *In Progress* → *Resolved* → *Closed*
- **Assign technicians:** route tickets to the right person
- **Filter and search:** find tickets by status, priority or assignee
- **Automated tests:** run on every push and pull request

<!-- Edit this list to match what the API does today, and mark planned features with "(planned)". -->

---

## Tech stack

| Layer      | Technology                         |
|------------|------------------------------------|
| Backend    | C# · ASP.NET Core Web API (.NET 11) |
| Testing    | xUnit · `dotnet test`              |
| CI/CD      | GitHub Actions                     |
| Containers | Docker · GitHub Container Registry |

---

## Project structure

```
lekker-fix/
├── .github/workflows/ci.yml   # CI/CD pipeline
├── LekkerFix.Api/             # ASP.NET Core Web API
│   ├── Program.cs
│   ├── appsettings.json
│   └── LekkerFix.Api.http     # sample requests you can send from your IDE
├── LekkerFix.Tests/           # unit tests
├── Dockerfile
└── LekkerFix.slnx             # solution file
```

---

## Getting started

### Prerequisites
- [.NET 11 SDK](https://dotnet.microsoft.com/download)
- [Docker](https://www.docker.com/) (optional, only needed to run the container)

### Run locally
```bash
git clone https://github.com/JessicaM-coder/lekker-fix.git
cd lekker-fix
dotnet restore
dotnet run --project LekkerFix.Api
```
The terminal shows the local URL the API is running on. To try the endpoints, open `LekkerFix.Api/LekkerFix.Api.http` in VS Code or Visual Studio and send the sample requests.

### Run the tests
```bash
dotnet test
```

### Run with Docker
```bash
docker build -t lekker-fix .
docker run -p 8080:8080 lekker-fix
```
The API is then available at `http://localhost:8080`.

---

## CI/CD pipeline

Every push and pull request to `main` runs through GitHub Actions:

1. **Build:** restores and compiles the solution in Release mode
2. **Test:** runs the test suite and saves the results and code coverage
3. **Security check:** fails the build if any NuGet package has a known vulnerability
4. **Publish:** on `main` only, builds a Docker image and pushes it to GitHub Container Registry
5. **Deploy:** releases the new image to production

---

## Roadmap

- [ ] Authentication and roles (user, technician, admin)
- [ ] Email notifications when a ticket changes status
- [ ] Frontend dashboard
- [ ] Deploy to the cloud

---

## Author

**Jessica Marodi**, Computer Science student at the University of Pretoria

[![GitHub](https://img.shields.io/badge/GitHub-JessicaM--coder-181717?logo=github)](https://github.com/JessicaM-coder)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Jessica%20M-0A66C2?logo=linkedin)](https://linkedin.com/in/jessica-m-9722a3380)