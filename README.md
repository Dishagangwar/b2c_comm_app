# b2c_comm_app

A new Flutter project.

## Getting Started
This project is a B2C (Business-to-Consumer) E-Commerce Application built using a Microservices Architecture.
The backend is built using FastAPI, each service is containerized using Docker, and the entire system is orchestrated using Kubernetes (Minikube).
The frontend is built using Flutter.

Architecture Style:                                                
Microservices Architecture
REST-based communication
Containerized services
Kubernetes-based deployment

The system allows users to:
Register/Login as a user
Browse products by category
Add products to cart
Place orders
Track orders


| Layer                       | Technology            |
| --------------------------- | --------------------- |
| Frontend                    | Flutter               |
| Backend                     | FastAPI (Python)      |
| Database                    | MongoDB Atlas         |
| Containerization            | Docker                |
| Orchestration               | Kubernetes (Minikube) |
| Inter-service Communication | REST (HTTP)           |

Microservices Breakdown:
1.User Service
Responsibility:
Manages user accounts
Handles user identification
Stores user information

2.Product Service
Responsibility:
Manages product catalog
Maintains stock
Reduces stock when order is placed

3.Order Service
Responsibility:
Creates orders
Validates product availability
Communicates with Product Service
Saves order details

4.Delivery Service
Responsibility:
Creates delivery record for placed order
Tracks delivery status
Updates delivery progress

Docker Setup
Each service contains:
Dockerfile
requirements.txt
main.py

Assumptions Made:
Each service has its own MongoDB database.
Services communicate using internal Kubernetes DNS.
User authentication is simplified (no JWT implemented).
Product ID uniqueness is assumed.
Network latency and failures are not handled with retries.

Known Limitations
No centralized API Gateway.
No authentication or authorization.
No service-to-service authentication.
No distributed transaction management.
Order contains single product per entry.
No payment integration.
No load balancing tuning.

Conclusion

This project demonstrates:
Microservices design
RESTful API communication
Containerization with Docker
Kubernetes orchestration
Frontend-backend integration
Database-per-service architecture
It simulates a real-world scalable B2C E-commerce platform.


