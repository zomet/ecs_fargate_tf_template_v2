FROM eclipse-temurin:21-jdk-noble AS build
WORKDIR /build
COPY src/Main.java ./src/Main.java
RUN javac --release 21 --add-modules jdk.httpserver -d /build/classes /build/src/Main.java

FROM eclipse-temurin:21-jre-noble AS runtime
WORKDIR /app
COPY --from=build --chown=10001:10001 /build/classes /app/classes
USER 10001:10001

EXPOSE 8080

ENTRYPOINT ["java", "--add-modules", "jdk.httpserver", "-cp", "/app/classes", "Main"]