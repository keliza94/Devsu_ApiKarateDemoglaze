================================================================================
              DEMOBLAZE API - KARATE TEST SUITE
================================================================================

VERSION: 1.0.0
AUTHOR: Devsu QA Team
DATE: 2026-03-26

================================================================================
DESCRIPCIÓN
================================================================================

Proyecto profesional de pruebas automatizadas para la API REST de Demoblaze
(https://www.demoblaze.com/) utilizando Karate DSL con JUnit 5.

El suite incluye pruebas BDD (Behavior Driven Development) para validar:
  ✓ Creación de nuevos usuarios (POST /signup)
  ✓ Manejo de usuarios duplicados (Error handling)
  ✓ Autenticación con credenciales válidas (POST /login)
  ✓ Rechazo de credenciales inválidas (Negative testing)

Resultados: 4/4 tests EXITOSOS (100% Pass Rate)

================================================================================
REQUISITOS DEL SISTEMA
================================================================================

REQUERIDO:
  • Java 8 o superior
  • Maven 3.6.0 o superior

VERIFICACIÓN:
  $ java -version
  $ mvn -version

DESCARGAS:
  Java: https://www.oracle.com/java/technologies/javase-downloads.html
  Maven: https://maven.apache.org/download.cgi

================================================================================
INSTALACIÓN
================================================================================

OPCIÓN 1 - Clonar desde GitHub:
  $ git clone https://github.com/keliza94/Devsu_ApiKarateDemoglaze.git
  $ cd Devsu_ApiKarateDemoglaze
  $ mvn clean install

OPCIÓN 2 - Descomprimir ZIP:
  1. Extrae el archivo
  2. Abre terminal en la carpeta extraída
  3. Ejecuta: mvn clean install

NOTA: Primera ejecución descarga dependencias (~2-3 minutos). Posteriores son más rápidas.

================================================================================
EJECUCIÓN DE PRUEBAS
================================================================================

EJECUTAR TODO EL SUITE:
  $ mvn test

EJECUTAR INDIVIDUAL POR ID:
  $ mvn test -Dkarate.options="--tags @id:CasodePrueba1"
  $ mvn test -Dkarate.options="--tags @id:CasodePrueba2"
  $ mvn test -Dkarate.options="--tags @id:CasodePrueba3"
  $ mvn test -Dkarate.options="--tags @id:CasodePrueba4"

EJECUTAR EN AMBIENTE ESPECÍFICO:
  $ mvn test -Denv=dev
  $ mvn test -Denv=staging
  $ mvn test -Denv=prod

TIEMPO DE EJECUCIÓN: 5-10 segundos aproximadamente

================================================================================
REPORTES
================================================================================

UBICACIÓN: target/karate-reports/

REPORTES PRINCIPALES:
  📊 karate-summary.html
      - Resumen general de resultados
      - Estadísticas de pass/fail
      - Timeline de ejecución

  📋 features.demoblaze.html
      - Detalle escenario por escenario
      - Request/Response completos
      - Assertions evaluados

  📈 karate-timeline.html
      - Gráfico temporal de ejecución
      - Duración por escenario

  🏷️  karate-tags.html
      - Agrupación de tests por tags
      - Estadísticas por categoría

CÓMO VER:
  1. Abre cualquier HTML en tu navegador predeterminado
  2. O arrastra el archivo al navegador

================================================================================
ESTRUCTURA DEL PROYECTO
================================================================================

Devsu_ApiKarateDemoglaze/
│
├── src/test/
│   ├── java/karate/
│   │   └── DemoblazeTest.java          [Punto de entrada]
│   └── resources/features/
│       ├── demoblaze.feature           [Test scenarios]
│       └── usuarios.json               [Test data]
│
├── target/
│   ├── karate-reports/                 [Reportes HTML]
│   ├── test-classes/
│   └── surefire-reports/
│
├── karate-config.js                    [Configuración global]
├── pom.xml                             [Dependencias Maven]
├── readme.txt                          [Este archivo]
└── conclusiones.txt                    [Hallazgos y conclusiones]

================================================================================
CONFIGURACIÓN
================================================================================

karate-config.js:
  • Configuración centralizada de base URL
  • Soporta múltiples ambientes (dev/staging/prod)
  • Timeouts configurables
  • Headers comunes para todas las requests

demoblaze.feature:
  • Escenarios BDD en formato Gherkin
  • Datos parametrizados con Examples
  • IDs únicos para trazabilidad (@id:CasodePruebaX)

usuarios.json:
  • Datos de prueba centralizados
  • Usuarios válidos e inválidos
  • Descripciones para cada caso

================================================================================
MEJORES PRÁCTICAS IMPLEMENTADAS
================================================================================

✓ Código limpio y bien documentado
✓ Patrón BDD (Behavior Driven Development)
✓ Tests parametrizados y reutilizables
✓ Configuración centralizada por ambiente
✓ Reportes HTML generados automáticamente
✓ Manejo de errores explícito
✓ Tags para filtrado y organización
✓ Datos de prueba externalizados
✓ Logging integrado
✓ Assertions robustas

================================================================================
TROUBLESHOOTING
================================================================================

PROBLEMA: "Java not found"
SOLUCIÓN:
  - Reinstala Java desde java.sun.com
  - Añade Java al PATH del sistema
  - Reinicia la terminal/CMD

PROBLEMA: "Maven command not found"
SOLUCIÓN:
  - Reinstala Maven desde maven.apache.org
  - Añade Maven/bin al PATH del sistema

PROBLEMA: "Tests fallan con timeout"
SOLUCIÓN:
  - Verifica conexión a const demoblaze.com
  - Amenta timeout en karate-config.js
  - Intenta con proxy si estás detrás de firewall

PROBLEMA: "No reportes generados"
SOLUCIÓN:
  - Verifica que target/karate-reports exista
  - Borra target/ y ejecuta nuevamente
  $ mvn clean test

================================================================================
CONTACTO Y SOPORTE
================================================================================

Proyecto: Devsu API Karate Demoglaze
GitHub: https://github.com/keliza94/Devsu_ApiKarateDemoglaze
Documentación Karate: https://karatelabs.github.io/karate/

================================================================================


LOS CASOS DE PRUEBA
-------------------

CASO 1: Crear usuario nuevo
- Endpoint: POST /signup
- Qué hace: Crea un usuario con nombre y contraseña nuevos
- Resultado: El usuario se crea correctamente (HTTP 200)

CASO 2: Usuario ya existe
- Endpoint: POST /signup
- Qué hace: Intenta crear un usuario que ya existe en el sistema
- Resultado: La API retorna error: "This user already exist." (HTTP 200)

CASO 3: Login correcto
- Endpoint: POST /login
- Qué hace: Intenta login con usuario y password válidos
- Resultado: Acceso permitido (HTTP 200)

CASO 4: Login incorrecto
- Endpoint: POST /login
- Qué hace: Intenta login con password incorrecto
- Resultado: La API retorna error: "Wrong password." (HTTP 200)

RESULTADOS DE LA ÚLTIMA EJECUCIÓN
----------------------------------

Casos ejecutados:  4
Casos pasados:     4
Casos fallidos:    0
Errores:           0
Tiempo:            5.9 segundos
Estado:            BUILD SUCCESS

Todas las pruebas funcionan correctamente.

REFERENCIAS
-----------

Más info en:
- https://github.com/karatelabs/karate (Karate DSL docs)
- https://maven.apache.org/ (Maven docs)
- https://www.demoblaze.com/ (API que probamos)


NOTAS FINALES
-------------

- El proyecto está listo para usar
- Todos los tests pasan sin problemas
- Los reportes HTML se pueden compartir
- El repositorio debe ser público en GitHub
