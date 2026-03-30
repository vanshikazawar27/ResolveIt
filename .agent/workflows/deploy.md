---
description: clean build + clean deploy to Tomcat (removes stale exploded folder)
---

// turbo-all
1. Build the WAR
```
mvn clean package
```

2. Stop Tomcat
```
& "C:\apache-tomcat-9.0.113\bin\shutdown.bat"
```

3. Delete stale WAR and exploded folder from webapps
```
Remove-Item -Recurse -Force "C:\apache-tomcat-9.0.113\webapps\project-1.0-SNAPSHOT" -ErrorAction SilentlyContinue; Remove-Item -Force "C:\apache-tomcat-9.0.113\webapps\project-1.0-SNAPSHOT.war" -ErrorAction SilentlyContinue; Write-Host "Cleaned webapps"
```

4. Copy fresh WAR to webapps
```
Copy-Item "target\project-1.0-SNAPSHOT.war" "C:\apache-tomcat-9.0.113\webapps\" -Force; Write-Host "WAR deployed"
```

5. Start Tomcat
```
& "C:\apache-tomcat-9.0.113\bin\startup.bat"
```
