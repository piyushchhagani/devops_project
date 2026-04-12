FROM maven:3.9.9-eclipse-temurin-21
WORKDIR /app
COPY . .
RUN mvn clean install -DskipTests
RUN cp target/*.jar app.jar
EXPOSE 8081
ENTRYPOINT ["java","-jar","app.jar"]