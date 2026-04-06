# Karate BDD API Automation Framework

This project is a scalable API automation framework built using Karate DSL and Gradle.

It follows best practices for maintainability, readability, and reusability, similar to enterprise-level automation frameworks.

## Tech Stack

* Karate DSL
* Java
* Gradle
* JUnit 5

## Project Structure

```bash
src/test/
├── java/
│   └── runners/
│       └── TestRunner.java
│
└── resources/
    ├── karate-config.js
    └── features/
        ├── common/
        └── users/
```

## Features Covered

The framework automates CRUD operations for:

https://jsonplaceholder.typicode.com/users

* GET users
* POST create user
* PUT update user
* PATCH partial update
* DELETE user

## Setup Instructions

### 1. Clone repository

```bash
git clone <your-repo-url>
cd karate-bdd-framework
```

### 2. Run tests

```bash
./gradlew test
```

## Reports

Karate generates HTML reports automatically:

```
build/karate-reports/karate-summary.html
```

## Best Practices Applied

* Feature-based test organization
* Reusable configuration via karate-config.js
* Clean separation between runner and tests
* Gradle-based execution
* Classpath-based feature resolution