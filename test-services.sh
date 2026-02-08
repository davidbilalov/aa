#!/bin/bash

echo "=== Testing Microservices System ==="
echo ""

echo "1. Checking Discovery Server (Eureka)..."
curl -s http://localhost:8761/actuator/health | jq '.' || echo "Discovery Server not ready"
echo ""

echo "2. Checking Config Server..."
curl -s http://localhost:8888/actuator/health | jq '.' || echo "Config Server not ready"
echo ""

echo "3. Checking User Service..."
curl -s http://localhost:8081/actuator/health | jq '.' || echo "User Service not ready"
echo ""

echo "4. Checking Notification Service..."
curl -s http://localhost:8082/actuator/health | jq '.' || echo "Notification Service not ready"
echo ""

echo "5. Checking API Gateway..."
curl -s http://localhost:8080/actuator/health | jq '.' || echo "API Gateway not ready"
echo ""

echo "6. Testing User Service via Gateway..."
echo "Creating a test user..."
curl -X POST http://localhost:8080/user-service/api/users \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test User",
    "email": "test@example.com"
  }' | jq '.' || echo "Failed to create user"
echo ""

echo "7. Getting all users..."
curl -s http://localhost:8080/user-service/api/users | jq '.' || echo "Failed to get users"
echo ""

echo "=== Test Complete ==="
