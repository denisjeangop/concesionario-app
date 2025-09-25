# Concesionario App - Arquitectura Hexagonal

Este es un proyecto Spring Boot que implementa arquitectura hexagonal (patrón de puertos y adaptadores) para fines educativos.

## Estructura del Proyecto

### 📁 application (Capa de Aplicación)
- **dto/**: Data Transfer Objects para transferir datos entre capas
- **port/in/**: Puertos de entrada (casos de uso)
- **port/out/**: Puertos de salida (interfaces hacia la infraestructura)  
- **service/**: Servicios de aplicación que implementan los casos de uso

### 📁 domain (Capa de Dominio)
- **model/**: Modelos de dominio (entidades del negocio)
- **service/**: Servicios de dominio con lógica de negocio

### 📁 infrastructure (Capa de Infraestructura)
- **controller/**: Controladores REST (adaptadores de entrada)
- **persistence/**: Repositorios y adaptadores de persistencia

## Tecnologías

- **Spring Boot 3.1.4**
- **Spring Web** - Para crear APIs REST
- **Spring Data JPA** - Para persistencia de datos
- **MySQL** - Base de datos principal
- **Hibernate** - ORM
- **Lombok** - Para reducir código boilerplate
- **H2** - Base de datos en memoria para pruebas

## Arquitectura Hexagonal

La arquitectura hexagonal separa la lógica de negocio de los detalles de implementación:

- **Centro (Domain)**: Contiene la lógica de negocio pura
- **Puertos**: Interfaces que definen contratos
- **Adaptadores**: Implementaciones concretas de los puertos

## Configuración

1. Asegúrate de tener MySQL instalado y corriendo
2. Crea una base de datos llamada `concesionario_db`
3. Ajusta las credenciales en `application.properties` si es necesario

## Comandos Útiles

```bash
# Compilar el proyecto
mvn clean compile

# Ejecutar pruebas
mvn test

# Ejecutar la aplicación
mvn spring-boot:run
```

## Principios Aplicados

- **Inversión de Dependencias**: Las capas externas dependen de las internas
- **Separación de Responsabilidades**: Cada capa tiene una responsabilidad específica
- **Testabilidad**: La lógica de negocio es independiente de la infraestructura