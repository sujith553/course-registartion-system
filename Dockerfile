FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
COPY src src
RUN mvn -B -ntp verify
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/target/course-registration-1.0.0.jar app.jar
USER 10001
ENV PORT=10000
EXPOSE 10000
ENTRYPOINT ["java","-XX:MaxRAMPercentage=55","-jar","/app/app.jar"]
