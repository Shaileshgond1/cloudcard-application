FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /workspace
COPY pom.xml .
RUN mvn dependency:go-offline
COPY src ./src
RUN mvn clean package -DskipTests

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=build /workspace/target/*.jar product-service.jar
RUN addgroup -S non-root && adduser -S jboss -G non-root
RUN chown jboss:non-root product-service.jar
USER jboss
EXPOSE 8080
ENTRYPOINT ["java","-jar","product-service.jar"]
