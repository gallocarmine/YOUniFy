# Stage 1: build React/Vite frontend
FROM node:22-alpine AS frontend-build
WORKDIR /app/frontend

COPY frontend/package.json frontend/package-lock.json ./
RUN npm ci

COPY frontend/ ./
ENV VITE_API_URL=/api
RUN npm run build

# Stage 2: build Spring Boot backend with embedded frontend static files
FROM eclipse-temurin:25-jdk AS backend-build
WORKDIR /app/backend

RUN apt-get update \
    && apt-get install -y --no-install-recommends unzip \
    && rm -rf /var/lib/apt/lists/*

COPY backend/pom.xml ./
COPY backend/.mvn ./.mvn
COPY backend/mvnw ./
RUN chmod +x mvnw && ./mvnw -B dependency:go-offline

COPY backend/src ./src
COPY --from=frontend-build /app/frontend/dist ./src/main/resources/static
RUN ./mvnw -B clean package -DskipTests

# Stage 3: runtime image
FROM eclipse-temurin:25-jre
WORKDIR /app

COPY --from=backend-build /app/backend/target/YOUniFy-0.0.1-SNAPSHOT.war /app/app.war

ENV PORT=8080
EXPOSE 8080

ENTRYPOINT ["java", "-jar", "/app/app.war"]
