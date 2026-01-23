#!/bin/bash

# Define Maven settings and repository paths
MAVEN_SETTINGS="/home/pikaqiu/javaHome/maven/conf/settings.xml"
MAVEN_REPO="/home/pikaqiu/javaHome/maven_repository"

# Run Maven build with the specified settings
echo "🚀 Building Backend with custom Maven settings..."
echo "📄 Settings: $MAVEN_SETTINGS"
echo "📦 Repository: $MAVEN_REPO"

mvn clean install -DskipTests -s "$MAVEN_SETTINGS" -Dmaven.repo.local="$MAVEN_REPO"

if [ $? -eq 0 ]; then
    echo "✅ Build Successful!"
else
    echo "❌ Build Failed!"
    exit 1
fi
