# CloudCart — React + Spring Boot Microservices

A learning-oriented e-commerce MVP with six business services:
- User Service
- Product Service
- Cart Service
- Inventory Service
- Order Service
- Payment Service (mock only)

Infrastructure:
- Spring Cloud Gateway
- MySQL 8
- React + Vite
- Docker Compose
- GitHub Actions CI

## Prerequisites
- Docker Desktop + Docker Compose plugin
- Java 17 and Maven (only if running services outside Docker)
- Node.js 20+ and npm (only if running frontend outside Docker)

## Run everything
```bash
docker compose up --build
```
Frontend: http://localhost:5173  
Gateway: http://localhost:8080  
Health endpoints: `http://localhost:<service-port>/actuator/health`

## Stop
```bash
docker compose down
```
To also remove the local database volume:
```bash
docker compose down -v
```

## Local development
Each backend module is an independent Maven project:
```bash
cd backend/product-service
mvn spring-boot:run
```
Frontend:
```bash
cd frontend/cloudcart-frontend
npm ci
npm run dev
```

## API routes through the gateway
| Method | Route | Service |
|---|---|---|
| POST | `/api/users/register` | User |
| POST | `/api/users/login` | User |
| GET | `/api/products` | Product |
| POST | `/api/products` | Product |
| GET | `/api/cart/{userId}` | Cart |
| POST | `/api/cart/{userId}/items` | Cart |
| DELETE | `/api/cart/{userId}/items/{productId}` | Cart |
| GET | `/api/inventory/{productId}` | Inventory |
| PUT | `/api/inventory/{productId}` | Inventory |
| POST | `/api/orders` | Order |
| GET | `/api/orders/{userId}` | Order |
| POST | `/api/payments/mock` | Payment |

## Important MVP notes
This is a runnable starter for learning and local development, not a production commerce platform.
- Service data is held in memory in this first slice; MySQL is provisioned for the next persistence step.
- User login is a demo flow, not production authentication. Add Spring Security, password hashing, JWT validation and authorization before real use.
- Payment is simulated and must never be treated as a real payment.
- Order/inventory/payment orchestration is intentionally simplified. Production systems need idempotency, transactional outbox/saga compensation, retries, observability and security.
