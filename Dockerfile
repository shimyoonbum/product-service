# Jenkins Build 단계(./gradlew bootJar)에서 만든 jar를 복사만 하는 단일 스테이지 이미지입니다.
# 이미지를 빌드하기 전에 반드시 jar를 먼저 빌드해야 합니다.
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY build/libs/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
