# Use official lightweight OpenJDK image
FROM openjdk:17-jdk-slim




# Create app directory
WORKDIR /app

# Copy source code into the container
COPY . .

# Compile Java source
RUN javac src/*.java -d out

# Run the main class
WORKDIR /app/out
CMD ["java", "Main"]



