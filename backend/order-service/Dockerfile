FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /workspace/target/*.jar orderservice.jar
EXPOSE 8081
ENTRYPOINT ["java","-jar","orderservice.jar"]
