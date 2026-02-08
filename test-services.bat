@echo off
echo === Testing Microservices System ===
echo.

echo 1. Checking Discovery Server (Eureka)...
curl -s http://localhost:8761/actuator/health
echo.
echo.

echo 2. Checking Config Server...
curl -s http://localhost:8888/actuator/health
echo.
echo.

echo 3. Checking User Service...
curl -s http://localhost:8081/actuator/health
echo.
echo.

echo 4. Checking Notification Service...
curl -s http://localhost:8082/actuator/health
echo.
echo.

echo 5. Checking API Gateway...
curl -s http://localhost:8080/actuator/health
echo.
echo.

echo 6. Testing User Service via Gateway...
echo Creating a test user...
curl -X POST http://localhost:8080/user-service/api/users -H "Content-Type: application/json" -d "{\"name\": \"Test User\", \"email\": \"test@example.com\"}"
echo.
echo.

echo 7. Getting all users...
curl -s http://localhost:8080/user-service/api/users
echo.
echo.

echo === Test Complete ===
pause
