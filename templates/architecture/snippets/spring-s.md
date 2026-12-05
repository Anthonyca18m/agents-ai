# Spring Boot profile S

…/<feature>/web/<Feature>Controller.java
…/<feature>/web/dto/
…/<feature>/service/<Feature>Service.java
…/<feature>/repo/<Feature>Repository.java
…/<feature>/domain/   # entities

Flow: DTO → Controller → Service → Repository → Entity
Keep controllers thin; transactions/rules in services.
