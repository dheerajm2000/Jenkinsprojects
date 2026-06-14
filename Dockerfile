# Stage 1: Build the JAR
FROM eclipse-temurin:17-jdk AS build

WORKDIR /src

# Copy your Java source file
COPY HelloWorld.java .

# Compile Java file
RUN javac HelloWorld.java

# Create a manifest file
RUN echo "Main-Class: HelloWorld" > manifest.txt

# Package into a JAR
RUN jar cfm HelloWorld.jar manifest.txt HelloWorld.class

# Stage 2: Run the JAR
FROM eclipse-temurin:17-jre

WORKDIR /app

# Copy only the JAR from the build stage
COPY --from=build /src/HelloWorld.jar .

CMD ["java", "-jar", "HelloWorld.jar"]
