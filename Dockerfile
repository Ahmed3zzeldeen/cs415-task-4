# Multi-stage build
FROM openjdk:11-jdk-slim as builder
WORKDIR .
COPY src/Test.java .
RUN javac Test.java

FROM openjdk:11-jre-slim
WORKDIR .
COPY --from=builder /Test.class .
CMD ["java", "Test"]