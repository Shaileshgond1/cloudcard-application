FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /workspace
COPY pom.xml .
COPY src ./src
RUN mvn clean install
FROM eclipse-temurin:17-jre
RUN usergroup -S non-root && useradd -S jboss -G non-root
WORKDIR /app
COPY --from=build /workspace/target/*.jar app.jar
RUN chown jboss:non-root /workspace/target/*.jar
USER jboss
EXPOSE 8080
ENTRYPOINT ["java","-jar","app.jar"]
