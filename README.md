# Course Registration System

A Java 21 and Spring Boot project for browsing courses, registering a student, and viewing enrollments. It’s an independent implementation inspired by the [CONQUER VICTORY tutorial](https://www.youtube.com/watch?v=gBpy3UqFuok).

## Features

- **Register a Course:** Choose a sample student and a course, then submit the registration.
- **Available Courses:** View each course’s ID, name, trainer, and duration.
- **Enrolled Students:** View saved enrollments. The app prevents duplicate registrations for the same student and course.

## Tech Stack

Java 21, Spring Boot, Spring JDBC, H2, HTML, CSS, and JavaScript.

## Run Locally

Install Java 21 and Maven 3.9+. From the folder containing `pom.xml`, run:

```bash
mvn spring-boot:run
```

Open [http://localhost:8080](http://localhost:8080). The Java demo uses fictional student names, does not collect email addresses, and resets its enrollments when the server restarts.

## Browser Preview

[Open Course Registration (private preview)](https://course-registration-tutorial-sujith.workspace-998404.chatgpt.site/)

This is a separate web preview with its own backend. It saves registrations online and returns you to Home after submission, where you can open **Enrolled Students**. It does not run the Spring Boot code in this repository. Only the site owner can open the preview.

## Deploy the Spring Boot App

Connect this repository to [Render](https://render.com/docs/docker) and create a Docker web service using the included `Dockerfile`. Set the health-check path to `/courses`, or use `render.yaml` as a Render Blueprint. This is a demo, not a production student system.
