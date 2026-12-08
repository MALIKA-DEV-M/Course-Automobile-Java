# Image officielle Java 17 légère contenant javac et java
FROM eclipse-temurin:17-jdk-alpine

# Dossier de travail dans le conteneur
WORKDIR /app

# Copie du code source Java
COPY src/ ./src/

# Compilation du projet avec javac
RUN mkdir -p bin && javac -d bin -sourcepath src src/courseauto/Main.java

# Lancement automatique de la course au démarrage du conteneur
ENTRYPOINT ["java", "-cp", "bin", "courseauto.Main", "--auto"]