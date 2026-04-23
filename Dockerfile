FROM openjdk:17
WORKDIR /app
COPY target/shree-bookstore-1.0-SNAPSHOT.jar app.jar
ENTRYPOINT ["java","-jar","app.jar"]
