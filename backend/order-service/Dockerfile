FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
RUN addgroup -S non-root && adduser -S jboss -G non-root
COPY target/*.jar orderservice.jar
RUN chown jboss:non-root orderservice.jar
USER jboss
EXPOSE 8081
ENTRYPOINT ["java","-jar","orderservice.jar"]
