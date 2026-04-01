@echo off
title Lancement Microservices Kafka

:: S'assurer que Maven est accessible meme si le terminal n'a pas ete redemarre
set PATH=C:\maven\apache-maven-3.9.6\bin;%PATH%

echo ==============================================================
echo     Demarrage de l'architecture Microservices Spring Boot
echo ==============================================================
echo.



echo.
echo [1/3] Lancement du serveur d'enregistrement (Eureka)...
:: La commande 'start' ouvre une nouvelle fenetre pour chaque microservice
start "Eureka Server" cmd /k "cd eureka-server && mvn spring-boot:run"

echo.
echo Attente de 15 secondes pour laisser le temps a Eureka de s'initialiser...
timeout /t 15 /nobreak > nul

echo.
echo [2/3] Lancement de la passerelle API (API Gateway)...
start "API Gateway" cmd /k "cd api-gateway && mvn spring-boot:run"

echo.
echo Attente de 10 secondes...
timeout /t 10 /nobreak > nul

echo.
echo [3/3] Lancement des microservices metiers (Parcour Client & Parcour Conseiller)...
start "Parcour Client" cmd /k "cd parcour-client && mvn spring-boot:run"
start "Parcour Conseiller" cmd /k "cd parcour-conseiller && mvn spring-boot:run"

echo.
echo ==============================================================
echo Termine ! Tous les services demarrent dans des fenetres separees.
echo (Vous pouvez voir les logs de chaque service dans sa propre fenetre)
echo ==============================================================
echo.
pause
