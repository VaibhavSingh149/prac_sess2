FROM eclipse-termium:21-jdk-jammy-as-builder

WORKDIR /app

COPY src ./src

RUN javac src/main/java/com/example/Main.java -d out


#Stage-2 Runtime stage
FROM eclipse-temurin:17-jre-jammy

WORKDIR /app

COPY --from=builder /app/out .

CMD [ "java", "com.example.Main" ]