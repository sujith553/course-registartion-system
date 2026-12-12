# Course Registration System

An independent Java 21 / Spring Boot implementation of the three-screen workflow from the [CONQUER VICTORY tutorial](https://www.youtube.com/watch?v=gBpy3UqFuok). No creator source files are bundled. It uses Spring JDBC and H2 rather than JPA/MySQL. The demo accepts only fictional student aliases, stores no emails, and clears registrations on restart.

## Local

With Java 21 and Maven 3.9+, run `mvn spring-boot:run` and open http://localhost:8080. Choose a sample student and a course, register, then confirm it appears under Enrolled Students. Repeating that registration should show a duplicate message.

## Deploy

Import this source directory as a Git repo on Render. Create a Docker web service using the Free plan and set its health check to `/courses`, or import `render.yaml` as a Blueprint. Wait for the built app to respond before sharing its URL. Free hosting can sleep and this H2 demo is intentionally nonpersistent. It is not a production student system.
