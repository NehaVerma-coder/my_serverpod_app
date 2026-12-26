# 🌐 Live Application 
⭐My Serverpod App – Flutter Full-Stack Application 

A full-stack application built using Flutter, Dart, and Serverpod, with PostgreSQL database integration and cloud deployment.
<p align="left">
  <a href="https://flutter.dev/">
    <img src="https://img.shields.io/badge/Flutter-0D47A1?style=flat-square&logo=flutter&logoColor=white" />
  </a>
  <a href="https://dart.dev/">
    <img src="https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white" />
  </a>
  <a href="https://serverpod.dev/">
    <img src="https://img.shields.io/badge/Serverpod-6C63FF?style=flat-square&logoColor=white" />
  </a>
  <a href="https://www.postgresql.org/">
    <img src="https://img.shields.io/badge/PostgreSQL-336791?style=flat-square&logo=postgresql&logoColor=white" />
  </a>
  <a href="https://www.docker.com/">
    <img src="https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white" />
  </a>
</p>

🚀 Live Demo: [Open My Serverpod App](https://my-serverpod-app.serverpod.space/)

📂 GitHub Repository: [View Source Code](https://github.com/NehaVerma-coder/my_serverpod_app)

🎥 Demo Video: [▶ Watch Full Project Demonstration](https://drive.google.com/drive/folders/1wADDyD9zHb_0JvqHO5OmFSnykQDIsk3R)

---

## 📌 Project Overview

My Serverpod App is a Flutter-based full-stack application developed to explore frontend and backend integration using Serverpod.

The project demonstrates a Flutter user interface connected to a Serverpod backend, with PostgreSQL database integration.

## ✨ Features

- Welcome screen
- User login interface
- User registration interface
- Home screen
- Flutter frontend and Serverpod backend integration
- PostgreSQL database integration
- Cloud deployment

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Flutter | Frontend development |
| Dart | Programming language |
| Serverpod | Backend development |
| PostgreSQL | Database |
| Docker | Containerization |
| Serverpod Cloud | Deployment |

---

## 🏗️ Project Architecture

This is a full-stack Dart application built with [Serverpod](https://serverpod.dev/) and [Flutter](https://flutter.dev/).

```mermaid
flowchart LR
    User([User]) --> Flutter

    subgraph App["my_serverpod_app"]
        Flutter["Flutter App<br/>(my_serverpod_app_flutter)"]
        Client["Generated Client<br/>(my_serverpod_app_client)"]
        Server["Serverpod Server<br/>(my_serverpod_app_server)"]
    end

    DB[(PostgreSQL)]

    Flutter -->|calls methods| Client
    Client <-->|HTTP / WebSocket| Server
    Server <--> DB
    Server -. serverpod generate .-> Client
```

### Components

| Package | Role |
|---|---|
| `my_serverpod_app_flutter` | Frontend: UI, screens and user interaction |
| `my_serverpod_app_client` | Auto-generated code the app uses to talk to the server |
| `my_serverpod_app_server` | Backend: endpoints, business logic, data models and database access |

### Request Flow

1. The user interacts with the Flutter app.
2. The app calls a method through the generated client.
3. The client sends the request to a server endpoint.
4. The server runs the business logic and reads or writes data if needed.
5. A typed response is returned to the app.

### Folder Structure

```text
my_serverpod_app/
├── .config/                    # Tooling configuration
├── .github/                    # GitHub configuration
├── .vscode/                    # VS Code settings
├── my_serverpod_app_client/    # Generated client library
├── my_serverpod_app_flutter/   # Flutter application
├── my_serverpod_app_server/    # Serverpod backend
├── .gitignore                  # Files ignored by Git
├── .scloudignore               # Files ignored by Serverpod Cloud deploys
├── AGENTS.md                   # Instructions for AI coding agents
├── pubspec.lock                # Locked dependency versions
├── pubspec.yaml                # Root Dart package/workspace configuration
└── README.md                   # Project documentation
```

---

## 🌐 Live Application

### 🚀 Deployment

The application is deployed using Serverpod Cloud.

- **Live Application:** https://my-serverpod-app.serverpod.space/
- **API Host:** https://my-serverpod-app.api.serverpod.space/
- **Local Host:** https://my-serverpod-app.api.serverpod.space/

---

## 📚 Learning Outcomes

- Understanding Flutter and Dart application development.
- Learning full-stack architecture using Serverpod.
- Connecting frontend applications with backend endpoints.
- Working with PostgreSQL databases.
- Understanding Docker and cloud deployment workflows.

## 👩‍💻 Author

**Neha Verma** ⭐

GitHub: [@NehaVerma-coder](https://github.com/NehaVerma-coder)
