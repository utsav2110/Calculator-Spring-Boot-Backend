# 🧮 Calculator Spring Boot Backend

A lightweight Spring Boot REST API for basic arithmetic operations (add, subtract, multiply, divide).

## 🌐 Live deployment

- Live link: https://calculator-spring-boot-backend-1.onrender.com/

## 🚀 API Endpoint

- GET `/api/calculate`

### Query parameters

- `num1` (double)
- `num2` (double)
- `operation` (String): one of `+`, `-`, `*`, `/`

### Examples

- Add: `GET /api/calculate?num1=10&num2=5&operation=+` → `15.0`
- Subtract: `GET /api/calculate?num1=10&num2=5&operation=-` → `5.0`
- Multiply: `GET /api/calculate?num1=10&num2=5&operation=*` → `50.0`
- Divide: `GET /api/calculate?num1=10&num2=5&operation=/` → `2.0`
- Divide by zero: `Error: Division by zero`
- Invalid operation: `Invalid operation`

## 🧩 Run locally

Prerequisites:

- Java 17+ (or the project JDK)
- Maven

Commands:

```bash
mvn clean install
mvn spring-boot:run
```

Then call the same `/api/calculate` endpoint at `http://localhost:8080/api/calculate`.