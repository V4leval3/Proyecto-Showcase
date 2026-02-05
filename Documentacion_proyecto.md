# Documentacion Completa del Proyecto: TECSUP Proyectos

## Fecha de Documentacion
5 de febrero de 2026

---

## Indice de Contenidos

1. [Descripcion General](#1-descripcion-general)
2. [Arquitectura del Sistema](#2-arquitectura-del-sistema)
3. [Tecnologias Utilizadas](#3-tecnologias-utilizadas)
4. [Estructura Detallada del Proyecto](#4-estructura-detallada-del-proyecto)
5. [Modelos de Datos (Entidades)](#5-modelos-de-datos-entidades)
6. [API REST - Endpoints Detallados](#6-api-rest---endpoints-detallados)
7. [Sistema de Seguridad y Autenticacion JWT](#7-sistema-de-seguridad-y-autenticacion-jwt)
8. [Configuracion del Entorno](#8-configuracion-del-entorno)
9. [Guia de Ejecucion del Proyecto](#9-guia-de-ejecucion-del-proyecto)
10. [Guia de Pruebas](#10-guia-de-pruebas)
11. [Despliegue con Docker](#11-despliegue-con-docker)
12. [Integracion con Stripe (Pagos)](#12-integracion-con-stripe-pagos)
13. [Problemas Comunes y Soluciones](#13-problemas-comunes-y-soluciones)
14. [Anexos](#14-anexos)

---

## 1. Descripcion General

### 1.1 Proposito del Sistema

**TECSUP Proyectos** es una plataforma integral que permite:

- **Exposicion de proyectos estudiantiles**: Los estudiantes de TECSUP pueden mostrar sus proyectos con detalles tecnicos, integrantes y nivel de complejidad.
- **Lista de interes**: Sistema tipo "carrito" donde usuarios pueden guardar proyectos de su interes (maximo 3).
- **Donaciones**: Recibir donaciones para proyectos via Stripe.
- **Inversiones**: Gestionar solicitudes de inversion en proyectos con decremento automatico de cupos.
- **Reclutamiento empresarial**: Empresas pueden registrar solicitudes para reclutar talento estudiantil.
- **Contacto via WhatsApp**: Generacion automatica de enlaces de WhatsApp para comunicacion directa.
- **Sistema de tickets**: Soporte tecnico mediante tickets (backend Django).

### 1.2 Audiencia del Sistema

| Usuario | Funcionalidades |
|---------|-----------------|
| Estudiantes | Exponer proyectos, definir disponibilidad para patrocinio |
| Patrocinadores | Explorar proyectos, donar, invertir |
| Empresas | Solicitar contacto para reclutamiento |
| Administradores | Gestionar reclutamientos, ver metricas |

---

## 2. Arquitectura del Sistema

### 2.1 Diagrama de Arquitectura General

```
                    ┌─────────────────────────────────────────────┐
                    │           USUARIO / NAVEGADOR               │
                    │      (React Frontend - localhost:5173)       │
                    └──────────────────┬──────────────────────────┘
                                       │
                    ┌──────────────────▼──────────────────────────┐
                    │              NGINX (Produccion)              │
                    │         (Reverse Proxy + Static Files)       │
                    └─────────┬─────────────────────┬─────────────┘
                              │                     │
           ┌──────────────────▼─────────┐  ┌───────▼────────────────┐
           │   BACKEND JAVA (Spring)    │  │   BACKEND PYTHON       │
           │      localhost:8080        │  │   (Django) :8000       │
           │                            │  │                        │
           │  - Proyectos API           │  │  - Tickets/Soporte     │
           │  - Lista de Interes        │  │  - Usuarios Django     │
           │  - Checkout/Donaciones     │  │  - Autenticacion       │
           │  - Inversiones             │  │                        │
           │  - Reclutamiento           │  │                        │
           │  - Autenticacion JWT       │  │                        │
           └──────────────┬─────────────┘  └───────────┬────────────┘
                          │                            │
                          └──────────────┬─────────────┘
                                         │
                    ┌────────────────────▼────────────────────────┐
                    │              POSTGRESQL 15                   │
                    │          Base de Datos: proyectos_tecsup     │
                    │              localhost:5432                  │
                    └──────────────────────────────────────────────┘
                                         │
                                         │
                    ┌────────────────────▼────────────────────────┐
                    │              SERVICIOS EXTERNOS              │
                    │  - Stripe API (Pagos)                       │
                    │  - WhatsApp Web (Enlaces de contacto)       │
                    └──────────────────────────────────────────────┘
```

### 2.2 Patron de Arquitectura

El backend Java sigue el patron **MVC para APIs REST**:

- **Model**: Entidades JPA (`Proyecto`, `ListaInteres`, `Reclutamiento`)
- **View**: Respuestas JSON (no hay vistas HTML)
- **Controller**: Controladores REST que manejan las peticiones HTTP

### 2.3 Flujo de una Peticion Tipica

```
1. Usuario hace peticion HTTP
         ↓
2. Spring Security Filter (JwtAuthenticationFilter)
   - Verifica si hay token JWT en header Authorization
   - Si es valido, establece el contexto de seguridad
         ↓
3. Controller recibe la peticion
   - Valida parametros
   - Llama al Repository
         ↓
4. Repository (JPA)
   - Ejecuta query en PostgreSQL
   - Retorna entidades
         ↓
5. Controller retorna ResponseEntity<JSON>
```

---

## 3. Tecnologias Utilizadas

### 3.1 Backend Java (Spring Boot)

| Tecnologia | Version | Proposito |
|------------|---------|-----------|
| Spring Boot | 4.0.0 | Framework principal |
| Java | 17 | Lenguaje de programacion |
| Spring Data JPA | Incluido | ORM y acceso a datos |
| Spring Security | Incluido | Autenticacion y autorizacion |
| PostgreSQL Driver | Runtime | Conexion a base de datos |
| Lombok | - | Reduccion de boilerplate |
| Auth0 java-jwt | 4.4.0 | Generacion y validacion JWT |
| Stripe Java SDK | 22.21.0 | Integracion de pagos |

### 3.2 Backend Python (Django)

| Tecnologia | Version | Proposito |
|------------|---------|-----------|
| Django | 5.2.8 | Framework principal |
| Django REST Framework | 3.16.1 | API REST |
| Simple JWT | 5.5.1 | Autenticacion JWT |
| psycopg2-binary | 2.9.11 | Driver PostgreSQL |
| django-cors-headers | 4.9.0 | Manejo de CORS |

### 3.3 Frontend (React)

| Tecnologia | Version | Proposito |
|------------|---------|-----------|
| React | 19.2.0 | Libreria UI |
| Vite | - | Build tool |
| React Router DOM | 7.9.6 | Navegacion SPA |
| Bootstrap | 5.3.8 | Framework CSS |
| React Bootstrap | 2.10.10 | Componentes Bootstrap |
| Axios | 1.13.2 | Cliente HTTP |
| Stripe React JS | 2.9.0 | Integracion pagos frontend |

### 3.4 Infraestructura

| Tecnologia | Version | Proposito |
|------------|---------|-----------|
| Docker | - | Contenedores |
| Docker Compose | - | Orquestacion |
| PostgreSQL | 15 Alpine | Base de datos |
| Nginx | Alpine | Servidor web produccion |

---

## 4. Estructura Detallada del Proyecto

### 4.1 Estructura del Backend Java

```
tecsup_proyectos/
├── src/
│   ├── main/
│   │   ├── java/com/example/tecsup_proyectos/
│   │   │   │
│   │   │   ├── TecsupProyectosApplication.java     # Punto de entrada
│   │   │   │   - Clase principal con @SpringBootApplication
│   │   │   │   - Inicia el servidor Spring Boot
│   │   │   │
│   │   │   ├── config/
│   │   │   │   └── DataInitializer.java            # Inicializacion de datos
│   │   │   │       - Implementa CommandLineRunner
│   │   │   │       - Crea proyecto de ejemplo si DB esta vacia
│   │   │   │       - NO sobreescribe si ya hay datos
│   │   │   │
│   │   │   ├── controller/
│   │   │   │   ├── AuthController.java             # POST /api/auth/login
│   │   │   │   │   - Recibe username/password
│   │   │   │   │   - Valida con AuthenticationManager
│   │   │   │   │   - Genera y retorna JWT
│   │   │   │   │
│   │   │   │   ├── ProyectoController.java         # /api/proyectos
│   │   │   │   │   - GET / -> Lista todos los proyectos
│   │   │   │   │   - GET /{id} -> Proyecto por ID
│   │   │   │   │   - CORS habilitado para localhost:5173
│   │   │   │   │
│   │   │   │   ├── ListaInteresController.java     # /api/lista-interes
│   │   │   │   │   - GET /{usuarioId} -> Lista del usuario
│   │   │   │   │   - POST /add/{usuarioId}/{proyectoId} -> Agregar
│   │   │   │   │   - POST /checkout/{usuarioId} -> Simular contacto
│   │   │   │   │   - DELETE /remove/{itemId} -> Eliminar item
│   │   │   │   │   - Limite de 3 proyectos por usuario
│   │   │   │   │
│   │   │   │   └── CheckoutController.java         # /api/checkout
│   │   │   │       - POST /donar -> Donacion simulada
│   │   │   │       - POST /contacto -> Genera enlace WhatsApp
│   │   │   │       - POST /contacto-reclutamiento -> Registra empresa
│   │   │   │       - GET /reclutamientos -> Lista (solo admin)
│   │   │   │       - PUT /reclutamientos/{id}/status -> Actualizar estado
│   │   │   │       - POST /create-payment-intent -> Stripe
│   │   │   │       - POST /invertir -> Solicitar inversion
│   │   │   │
│   │   │   ├── model/
│   │   │   │   ├── Proyecto.java                   # Entidad principal
│   │   │   │   │   - @Entity, @Table(name="proyectos")
│   │   │   │   │   - Campos: nombre, descripcion, tecnologias, etc.
│   │   │   │   │   - Usa @Data de Lombok
│   │   │   │   │
│   │   │   │   ├── ListaInteres.java               # Carrito de proyectos
│   │   │   │   │   - @ManyToOne con Proyecto
│   │   │   │   │   - usuarioId como Long (referencia externa)
│   │   │   │   │
│   │   │   │   └── Reclutamiento.java              # Solicitud de empresas
│   │   │   │       - Estados: PENDIENTE, CONFIRMADO, RECHAZADO
│   │   │   │       - Getters/setters manuales (sin Lombok)
│   │   │   │
│   │   │   ├── repository/
│   │   │   │   ├── ProyectoRepository.java         # JpaRepository<Proyecto, Long>
│   │   │   │   ├── ListaInteresRepository.java     # Con metodos custom:
│   │   │   │   │   - findByUsuarioId(Long)
│   │   │   │   │   - findByUsuarioIdAndProyectoId(Long, Long)
│   │   │   │   └── ReclutamientoRepository.java    # JpaRepository basico
│   │   │   │
│   │   │   └── security/
│   │   │       ├── SecurityConfig.java             # Configuracion Spring Security
│   │   │       │   - Define usuario admin en memoria
│   │   │       │   - Configura endpoints publicos/protegidos
│   │   │       │   - Registra JwtAuthenticationFilter
│   │   │       │
│   │   │       ├── JwtUtil.java                    # Utilidades JWT
│   │   │       │   - generateToken(username, roles)
│   │   │       │   - verifyToken(token)
│   │   │       │   - Usa HMAC256, expira en 6 horas
│   │   │       │
│   │   │       └── JwtAuthenticationFilter.java    # Filtro de peticiones
│   │   │           - Extiende OncePerRequestFilter
│   │   │           - Extrae y valida JWT del header Authorization
│   │   │           - Establece SecurityContext
│   │   │
│   │   └── resources/
│   │       └── application.properties              # Configuracion
│   │           - Conexion PostgreSQL
│   │           - Puerto 8080
│   │           - ddl-auto=update
│   │
│   └── test/
│       └── java/.../TecsupProyectosApplicationTests.java
│           - Test basico de carga de contexto
│
├── pom.xml                                         # Dependencias Maven
├── Dockerfile                                      # Imagen Docker
├── mvnw / mvnw.cmd                                # Maven Wrapper
└── .mvn/wrapper/                                  # Archivos del wrapper
```

### 4.2 Explicacion de Archivos Clave

#### TecsupProyectosApplication.java
```java
@SpringBootApplication
public class TecsupProyectosApplication {
    public static void main(String[] args) {
        SpringApplication.run(TecsupProyectosApplication.class, args);
    }
}
```
- Punto de entrada de la aplicacion
- `@SpringBootApplication` habilita auto-configuracion

#### SecurityConfig.java (Configuracion de Seguridad)
```java
@Configuration
@EnableMethodSecurity
public class SecurityConfig {
    // Usuario admin definido por variables de entorno
    @Value("${ADMIN_USER:admin}")
    private String adminUser;

    @Value("${ADMIN_PASSWORD:admin}")
    private String adminPassword;

    // Crea usuario en memoria con rol ADMIN
    @Bean
    public UserDetailsService userDetailsService(PasswordEncoder encoder) {
        InMemoryUserDetailsManager mgr = new InMemoryUserDetailsManager();
        mgr.createUser(User.withUsername(adminUser)
                .password(encoder.encode(adminPassword))
                .roles("ADMIN")
                .build());
        return mgr;
    }

    // Configuracion de endpoints
    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http.csrf(csrf -> csrf.disable())
            .authorizeHttpRequests(auth -> auth
                .requestMatchers("/api/checkout/reclutamientos/**").permitAll()
                .requestMatchers("/api/auth/**", "/api/proyectos/**", ...).permitAll()
                .anyRequest().permitAll()
            )
            .addFilterBefore(jwtAuthenticationFilter(), UsernamePasswordAuthenticationFilter.class);
        return http.build();
    }
}
```

---

## 5. Modelos de Datos (Entidades)

### 5.1 Diagrama Entidad-Relacion

```
┌─────────────────────────────────────────────────────────────────┐
│                          PROYECTOS                               │
├─────────────────────────────────────────────────────────────────┤
│ PK │ id                    │ BIGSERIAL                          │
│    │ nombre                │ VARCHAR(255)                       │
│    │ descripcion_corta     │ VARCHAR(255)                       │
│    │ tecnologias_usadas    │ VARCHAR(255)                       │
│    │ integrantes_detalle   │ TEXT (JSON)                        │
│    │ complejidad_nivel     │ INTEGER                            │
│    │ vistas_contador       │ INTEGER DEFAULT 0                  │
│    │ disponible_para_pat.  │ BOOLEAN DEFAULT true               │
│    │ miembros_disponibles  │ INTEGER DEFAULT 3                  │
│    │ cuenta_bancaria       │ VARCHAR(255)                       │
└─────────────────────────────────────────────────────────────────┘
                              │
                              │ 1:N
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                        LISTA_INTERES                             │
├─────────────────────────────────────────────────────────────────┤
│ PK │ id                    │ BIGSERIAL                          │
│    │ usuario_id            │ BIGINT (referencia externa)        │
│ FK │ proyecto_id           │ BIGINT -> proyectos(id)            │
│    │ cantidad              │ INTEGER DEFAULT 1                  │
│    │ fecha_adicion         │ TIMESTAMP                          │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│                         RECLUTAMIENTO                            │
├─────────────────────────────────────────────────────────────────┤
│ PK │ id                    │ BIGSERIAL                          │
│    │ nombre                │ VARCHAR(255)                       │
│    │ empresa               │ VARCHAR(255)                       │
│    │ email                 │ VARCHAR(255)                       │
│    │ telefono              │ VARCHAR(255)                       │
│    │ industria             │ VARCHAR(255)                       │
│    │ perfiles              │ TEXT                               │
│    │ estado                │ VARCHAR(50) DEFAULT 'PENDIENTE'    │
│    │ creado_en             │ TIMESTAMP                          │
└─────────────────────────────────────────────────────────────────┘
```

### 5.2 Detalle de la Entidad Proyecto

| Campo | Tipo Java | Tipo SQL | Descripcion |
|-------|-----------|----------|-------------|
| `id` | Long | BIGSERIAL | Clave primaria auto-incrementada |
| `nombre` | String | VARCHAR(255) | Nombre del proyecto |
| `descripcionCorta` | String | VARCHAR(255) | Descripcion breve |
| `tecnologiasUsadas` | String | VARCHAR(255) | Lista de tecnologias (ej: "Arduino, Python") |
| `integrantesDetalle` | String | TEXT | JSON con datos de integrantes |
| `complejidadNivel` | Integer | INTEGER | Nivel 1-5 de complejidad |
| `vistasContador` | Integer | INTEGER | Contador de vistas (default: 0) |
| `disponibleParaPatrocinio` | boolean | BOOLEAN | Si acepta inversiones (default: true) |
| `miembrosDisponibles` | Integer | INTEGER | Cupos para inversores (default: 3) |
| `cuentaBancaria` | String | VARCHAR(255) | Cuenta para recibir donaciones |

#### Formato de integrantesDetalle (JSON):
```json
[
  {
    "nombre": "Juan Perez",
    "carrera": "Ingenieria de Software",
    "ciclo": 6
  },
  {
    "nombre": "Maria Garcia",
    "carrera": "Ingenieria Electronica",
    "ciclo": 5
  }
]
```

### 5.3 Detalle de la Entidad ListaInteres

| Campo | Tipo Java | Descripcion |
|-------|-----------|-------------|
| `id` | Long | Clave primaria |
| `usuarioId` | Long | ID del usuario (de sistema externo Django) |
| `proyecto` | Proyecto | Relacion ManyToOne con Proyecto |
| `cantidad` | Integer | Siempre 1 (simulacion de carrito) |
| `fechaAdicion` | LocalDateTime | Momento en que se agrego |

### 5.4 Detalle de la Entidad Reclutamiento

| Campo | Tipo Java | Descripcion |
|-------|-----------|-------------|
| `id` | Long | Clave primaria |
| `nombre` | String | Nombre del contacto |
| `empresa` | String | Nombre de la empresa |
| `email` | String | Correo electronico |
| `telefono` | String | Telefono de contacto |
| `industria` | String | Sector de la empresa |
| `perfiles` | String | Perfiles que buscan (TEXT) |
| `estado` | String | PENDIENTE, CONFIRMADO, RECHAZADO |
| `creadoEn` | LocalDateTime | Fecha de creacion |

---

## 6. API REST - Endpoints Detallados

### 6.1 Resumen de Endpoints

| Grupo | Base Path | Descripcion |
|-------|-----------|-------------|
| Autenticacion | `/api/auth` | Login y generacion de JWT |
| Proyectos | `/api/proyectos` | CRUD de proyectos |
| Lista Interes | `/api/lista-interes` | Carrito de proyectos |
| Checkout | `/api/checkout` | Donaciones, inversiones, reclutamiento |

### 6.2 Autenticacion (`/api/auth`)

#### POST `/api/auth/login`
Inicia sesion y obtiene un token JWT.

**Request:**
```http
POST /api/auth/login HTTP/1.1
Host: localhost:8080
Content-Type: application/json

{
  "username": "admin",
  "password": "admin"
}
```

**Response Exitosa (200 OK):**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJhZG1pbiIsInJvbGVzIjpbIkFETUlOIl0sImlhdCI6MTczODc2MDAwMCwiZXhwIjoxNzM4NzgxNjAwfQ.xxxxx"
}
```

**Response Error (401 Unauthorized):**
```json
{
  "status": 401,
  "error": "Unauthorized",
  "message": "Credenciales invalidas"
}
```

**cURL de ejemplo:**
```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"admin"}'
```

---

### 6.3 Proyectos (`/api/proyectos`)

#### GET `/api/proyectos`
Lista todos los proyectos.

**Request:**
```http
GET /api/proyectos HTTP/1.1
Host: localhost:8080
```

**Response (200 OK):**
```json
[
  {
    "id": 1,
    "nombre": "Sistema IoT para Agricultura",
    "descripcionCorta": "Monitoreo de cultivos con sensores",
    "tecnologiasUsadas": "Arduino, Python, AWS IoT",
    "integrantesDetalle": "[{\"nombre\":\"Juan\",\"carrera\":\"Software\",\"ciclo\":6}]",
    "complejidadNivel": 4,
    "vistasContador": 150,
    "disponibleParaPatrocinio": true,
    "miembrosDisponibles": 2,
    "cuentaBancaria": "123-456-789"
  },
  {
    "id": 2,
    "nombre": "App de Delivery",
    ...
  }
]
```

**cURL:**
```bash
curl -X GET http://localhost:8080/api/proyectos
```

---

#### GET `/api/proyectos/{id}`
Obtiene un proyecto por su ID.

**Request:**
```http
GET /api/proyectos/1 HTTP/1.1
Host: localhost:8080
```

**Response Exitosa (200 OK):**
```json
{
  "id": 1,
  "nombre": "Sistema IoT para Agricultura",
  "descripcionCorta": "Monitoreo de cultivos con sensores",
  "tecnologiasUsadas": "Arduino, Python, AWS IoT",
  "integrantesDetalle": "[{\"nombre\":\"Juan Perez\",\"carrera\":\"Ing. Software\",\"ciclo\":6}]",
  "complejidadNivel": 4,
  "vistasContador": 150,
  "disponibleParaPatrocinio": true,
  "miembrosDisponibles": 2,
  "cuentaBancaria": "123-456-789"
}
```

**Response No Encontrado (404 Not Found):**
Cuerpo vacio con status 404.

**cURL:**
```bash
curl -X GET http://localhost:8080/api/proyectos/1
```

---

### 6.4 Lista de Interes (`/api/lista-interes`)

#### GET `/api/lista-interes/{usuarioId}`
Obtiene la lista de interes de un usuario.

**Request:**
```http
GET /api/lista-interes/1 HTTP/1.1
Host: localhost:8080
```

**Response (200 OK):**
```json
[
  {
    "id": 5,
    "usuarioId": 1,
    "proyecto": {
      "id": 3,
      "nombre": "App de Delivery",
      ...
    },
    "cantidad": 1,
    "fechaAdicion": "2026-02-05T10:30:00"
  }
]
```

**cURL:**
```bash
curl -X GET http://localhost:8080/api/lista-interes/1
```

---

#### POST `/api/lista-interes/add/{usuarioId}/{proyectoId}`
Agrega un proyecto a la lista de interes del usuario.

**Validaciones:**
1. Maximo 3 proyectos por usuario
2. El proyecto debe estar disponible para patrocinio
3. No se permite duplicar proyectos en la lista

**Request:**
```http
POST /api/lista-interes/add/1/3 HTTP/1.1
Host: localhost:8080
```

**Response Exitosa (201 Created):**
```json
{
  "id": 10,
  "usuarioId": 1,
  "proyecto": {
    "id": 3,
    "nombre": "App de Delivery",
    ...
  },
  "cantidad": 1,
  "fechaAdicion": "2026-02-05T14:00:00"
}
```

**Respuestas de Error (400 Bad Request):**

Limite alcanzado:
```json
"Limite de proyectos alcanzado. Solo se permiten 3 en la lista."
```

Proyecto no disponible:
```json
"El proyecto no esta disponible para patrocinio (Stock agotado)."
```

Ya existe en lista:
```json
"Este proyecto ya se encuentra en tu Lista de Interes."
```

**cURL:**
```bash
curl -X POST http://localhost:8080/api/lista-interes/add/1/3
```

---

#### POST `/api/lista-interes/checkout/{usuarioId}`
Simula una peticion de contacto (no modifica datos).

**Request:**
```http
POST /api/lista-interes/checkout/1 HTTP/1.1
Host: localhost:8080
```

**Response Exitosa (200 OK):**
```json
"Peticion de contacto enviada con exito. No se modifico el estado de los proyectos ni se vacio la lista."
```

**Response Error (400 Bad Request):**
```json
"La lista de interes esta vacia. No hay proyectos para contactar."
```

---

#### DELETE `/api/lista-interes/remove/{itemId}`
Elimina un item de la lista de interes.

**Request:**
```http
DELETE /api/lista-interes/remove/5 HTTP/1.1
Host: localhost:8080
```

**Response (204 No Content):**
Cuerpo vacio con status 204.

**cURL:**
```bash
curl -X DELETE http://localhost:8080/api/lista-interes/remove/5
```

---

### 6.5 Checkout (`/api/checkout`)

#### POST `/api/checkout/donar`
Registra una donacion (simulada, sin pasarela real).

**Request:**
```http
POST /api/checkout/donar HTTP/1.1
Host: localhost:8080
Content-Type: application/json

{
  "monto": 100.00,
  "proyectoId": 1,
  "cuentaDestino": "123-456-789"
}
```

**Response (200 OK):**
```json
{
  "transactionId": "550e8400-e29b-41d4-a716-446655440000",
  "monto": 100.0,
  "proyectoId": 1,
  "mensaje": "Donacion registrada (simulada) - integrar pasarela para produccion"
}
```

---

#### POST `/api/checkout/contacto`
Genera un enlace de WhatsApp con informacion de contacto.

**Request:**
```http
POST /api/checkout/contacto HTTP/1.1
Host: localhost:8080
Content-Type: application/json

{
  "proyectoId": 1,
  "nombre": "Maria Empresa",
  "telefono": "999888777",
  "mensaje": "Me interesa conocer mas sobre el proyecto"
}
```

**Response (200 OK):**
```json
{
  "enlaceWhatsApp": "https://wa.me/51976421323?text=Hola%2C%20necesito%20informacion%20sobre%20el%20proyecto%20ID%201.%20Nombre%3A%20Maria%20Empresa%2C%20Telefono%3A%20999888777.%20Mensaje%3A%20Me%20interesa%20conocer%20mas%20sobre%20el%20proyecto",
  "mensaje": "Enlace de contacto generado"
}
```

**Numero de WhatsApp configurado:** +51 976 421 323

---

#### POST `/api/checkout/contacto-reclutamiento`
Registra una solicitud de reclutamiento empresarial.

**Request:**
```http
POST /api/checkout/contacto-reclutamiento HTTP/1.1
Host: localhost:8080
Content-Type: application/json

{
  "nombre": "Carlos Recruiter",
  "empresa": "TechCorp Peru",
  "email": "carlos@techcorp.pe",
  "telefono": "987654321",
  "industria": "Tecnologia",
  "perfiles": "Desarrolladores Java, Ingenieros de Datos"
}
```

**Response (201 Created):**
```json
{
  "id": 15,
  "mensaje": "Peticion de contacto para reclutamiento registrada exitosamente. Pendiente revision.",
  "estado": "PENDIENTE"
}
```

---

#### GET `/api/checkout/reclutamientos`
Lista todas las solicitudes de reclutamiento (requiere admin).

**Autenticacion requerida:**
- Header `X-Is-Admin: true`, O
- JWT con rol `ROLE_ADMIN`

**Request con Header:**
```http
GET /api/checkout/reclutamientos HTTP/1.1
Host: localhost:8080
X-Is-Admin: true
```

**Request con JWT:**
```http
GET /api/checkout/reclutamientos HTTP/1.1
Host: localhost:8080
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**Response (200 OK):**
```json
[
  {
    "id": 1,
    "nombre": "Carlos Recruiter",
    "empresa": "TechCorp Peru",
    "email": "carlos@techcorp.pe",
    "telefono": "987654321",
    "industria": "Tecnologia",
    "perfiles": "Desarrolladores Java",
    "estado": "PENDIENTE",
    "creadoEn": "2026-02-05T10:00:00"
  }
]
```

**Response Error (403 Forbidden):**
```json
{
  "error": "Acceso denegado"
}
```

---

#### PUT `/api/checkout/reclutamientos/{id}/status`
Actualiza el estado de una solicitud de reclutamiento.

**Estados validos:** `PENDIENTE`, `CONFIRMADO`, `RECHAZADO`

**Request:**
```http
PUT /api/checkout/reclutamientos/1/status HTTP/1.1
Host: localhost:8080
Content-Type: application/json
X-Is-Admin: true

{
  "status": "CONFIRMADO"
}
```

**Response (200 OK):**
```json
{
  "id": 1,
  "estado": "CONFIRMADO"
}
```

---

#### POST `/api/checkout/create-payment-intent`
Crea un PaymentIntent de Stripe para procesar pagos reales.

**Requiere:** Variable de entorno `STRIPE_SECRET_KEY` configurada.

**Request:**
```http
POST /api/checkout/create-payment-intent HTTP/1.1
Host: localhost:8080
Content-Type: application/json

{
  "monto": 50.00,
  "proyectoId": 1,
  "currency": "pen"
}
```

**Response (200 OK):**
```json
{
  "clientSecret": "pi_3xxx_secret_xxx",
  "id": "pi_3xxx"
}
```

**Response Error - Stripe no configurado (500):**
```json
{
  "error": "Stripe no esta configurado en el servidor"
}
```

**Response Error - Monto invalido (400):**
```json
{
  "error": "Monto invalido"
}
```

---

#### POST `/api/checkout/invertir`
Solicita invertir en un proyecto. Decrementa automaticamente los cupos disponibles.

**Request:**
```http
POST /api/checkout/invertir HTTP/1.1
Host: localhost:8080
Content-Type: application/json

{
  "proyectoId": 1,
  "nombre": "Inversor Ejemplo",
  "email": "inversor@email.com",
  "telefono": "999111222",
  "monto": "5000",
  "experiencia": "5 anos en startups tecnologicas",
  "motivo": "Me interesa el sector AgTech"
}
```

**Response (200 OK):**
```json
{
  "enlaceWhatsApp": "https://wa.me/51976421323?text=Hola%2C%20tengo%20interes%20en%20invertir%20en%20el%20proyecto%20ID%201...",
  "mensaje": "Solicitud de inversion generada y proyecto actualizado",
  "miembrosDisponibles": 1
}
```

**Comportamiento:**
1. Valida que el proyecto existe
2. Verifica que `disponibleParaPatrocinio` sea true
3. Verifica que `miembrosDisponibles` > 0
4. Decrementa `miembrosDisponibles` en 1
5. Si `miembrosDisponibles` llega a 0, pone `disponibleParaPatrocinio` = false
6. Genera enlace de WhatsApp con datos del inversor

**Errores posibles:**
- 400: `proyectoId es requerido`
- 404: `Proyecto no encontrado`
- 400: `Proyecto no disponible para inversion`

---

## 7. Sistema de Seguridad y Autenticacion JWT

### 7.1 Flujo Completo de Autenticacion

```
┌──────────────────┐                              ┌──────────────────┐
│     CLIENTE      │                              │     BACKEND      │
│    (Frontend)    │                              │   (Spring Boot)  │
└────────┬─────────┘                              └────────┬─────────┘
         │                                                 │
         │  1. POST /api/auth/login                        │
         │     {username, password}                        │
         │────────────────────────────────────────────────>│
         │                                                 │
         │                    2. AuthenticationManager     │
         │                       valida credenciales       │
         │                                                 │
         │                    3. JwtUtil.generateToken()   │
         │                       genera JWT con:           │
         │                       - subject: username       │
         │                       - claim roles: ["ADMIN"]  │
         │                       - expiracion: 6 horas     │
         │                                                 │
         │  4. Response: {token: "eyJhbG..."}              │
         │<────────────────────────────────────────────────│
         │                                                 │
         │  5. Cliente guarda token en localStorage        │
         │                                                 │
         │  6. GET /api/checkout/reclutamientos            │
         │     Authorization: Bearer eyJhbG...             │
         │────────────────────────────────────────────────>│
         │                                                 │
         │                    7. JwtAuthenticationFilter:  │
         │                       - Extrae token del header │
         │                       - JwtUtil.verifyToken()   │
         │                       - Establece SecurityContext│
         │                                                 │
         │                    8. Controller verifica       │
         │                       ROLE_ADMIN en authorities │
         │                                                 │
         │  9. Response: [...lista de reclutamientos...]   │
         │<────────────────────────────────────────────────│
         │                                                 │
```

### 7.2 Estructura del Token JWT

**Header:**
```json
{
  "alg": "HS256",
  "typ": "JWT"
}
```

**Payload:**
```json
{
  "sub": "admin",
  "roles": ["ADMIN"],
  "iat": 1738760000,
  "exp": 1738781600
}
```

**Signature:**
```
HMACSHA256(
  base64UrlEncode(header) + "." + base64UrlEncode(payload),
  JWT_SECRET
)
```

### 7.3 Configuracion de Seguridad

| Parametro | Valor | Variable de Entorno |
|-----------|-------|---------------------|
| Usuario Admin | admin | `ADMIN_USER` |
| Password Admin | admin | `ADMIN_PASSWORD` |
| Algoritmo JWT | HMAC256 | - |
| Expiracion JWT | 6 horas | - |
| Secreto JWT | change-this-secret-in-prod | `JWT_SECRET` |
| Encoder Password | BCrypt | - |

### 7.4 Endpoints y Permisos

| Endpoint | Acceso |
|----------|--------|
| `/api/auth/**` | Publico |
| `/api/proyectos/**` | Publico |
| `/api/lista-interes/**` | Publico |
| `/api/checkout/donar` | Publico |
| `/api/checkout/contacto` | Publico |
| `/api/checkout/contacto-reclutamiento` | Publico |
| `/api/checkout/create-payment-intent` | Publico |
| `/api/checkout/invertir` | Publico |
| `/api/checkout/reclutamientos/**` | Requiere Admin (JWT o Header) |

---

## 8. Configuracion del Entorno

### 8.1 Archivo application.properties

```properties
# Nombre de la aplicacion
spring.application.name=tecsup_proyectos

# ===================
# CONEXION POSTGRESQL
# ===================
spring.datasource.url=jdbc:postgresql://localhost:5432/proyectos_tecsup
spring.datasource.username=postgres
spring.datasource.password=7630

# ===================
# JPA / HIBERNATE
# ===================
# update: actualiza el esquema segun las entidades
# validate: solo valida, no modifica
# create: crea las tablas cada vez (CUIDADO: borra datos)
# create-drop: crea al iniciar, borra al cerrar
spring.jpa.hibernate.ddl-auto=update

# Dialecto de PostgreSQL
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.PostgreSQLDialect

# ===================
# SERVIDOR
# ===================
server.port=8080
```

### 8.2 Variables de Entorno

| Variable | Requerida | Valor por Defecto | Descripcion |
|----------|-----------|-------------------|-------------|
| `ADMIN_USER` | No | admin | Usuario administrador |
| `ADMIN_PASSWORD` | No | admin | Password del admin |
| `JWT_SECRET` | Si (prod) | change-this-secret-in-prod | Secreto para firmar JWT |
| `STRIPE_SECRET_KEY` | Si (pagos) | - | API Secret Key de Stripe |

### 8.3 Configurar Variables en Diferentes Entornos

**Windows PowerShell:**
```powershell
$env:JWT_SECRET = "mi-secreto-super-seguro"
$env:STRIPE_SECRET_KEY = "sk_test_xxx"
$env:ADMIN_USER = "administrador"
$env:ADMIN_PASSWORD = "password-seguro-123"
```

**Windows CMD:**
```cmd
set JWT_SECRET=mi-secreto-super-seguro
set STRIPE_SECRET_KEY=sk_test_xxx
```

**Linux/Mac:**
```bash
export JWT_SECRET="mi-secreto-super-seguro"
export STRIPE_SECRET_KEY="sk_test_xxx"
```

### 8.4 Crear la Base de Datos

1. Abrir pgAdmin o terminal psql
2. Ejecutar:
```sql
CREATE DATABASE proyectos_tecsup;
```

3. Verificar conexion:
```sql
\c proyectos_tecsup
\dt  -- Lista tablas (estara vacia inicialmente)
```

---

## 9. Guia de Ejecucion del Proyecto

### 9.1 Requisitos Previos

- **Java 17** o superior (verificar: `java -version`)
- **Maven 3.x** o usar el wrapper incluido
- **PostgreSQL** instalado y corriendo
- **Git** (opcional)

### 9.2 Opcion A: Ejecucion con Maven Wrapper (Recomendado)

#### Paso 1: Navegar al directorio
```bash
cd c:\Users\Valeria\Desktop\Integrador\tecsup_proyectos
```

#### Paso 2: Verificar PostgreSQL
Asegurate de que PostgreSQL este corriendo y la base de datos `proyectos_tecsup` exista.

#### Paso 3: Compilar el proyecto
```bash
# Windows
.\mvnw.cmd clean compile

# Linux/Mac
./mvnw clean compile
```

#### Paso 4: Ejecutar la aplicacion
```bash
# Windows
.\mvnw.cmd spring-boot:run

# Linux/Mac
./mvnw spring-boot:run
```

#### Paso 5: Verificar que funciona
Abrir en el navegador: `http://localhost:8080/api/proyectos`

### 9.3 Opcion B: Generar JAR y Ejecutar

```bash
# Compilar y empaquetar (sin ejecutar tests)
.\mvnw.cmd clean package -DskipTests

# Ejecutar el JAR
java -jar target/tecsup_proyectos-0.0.1-SNAPSHOT.jar
```

### 9.4 Opcion C: Ejecucion con Docker

Ver seccion 11 para instrucciones detalladas.

### 9.5 Logs de Inicio Esperados

```
  .   ____          _            __ _ _
 /\\ / ___'_ __ _ _(_)_ __  __ _ \ \ \ \
( ( )\___ | '_ | '_| | '_ \/ _` | \ \ \ \
 \\/  ___)| |_)| | | | | || (_| |  ) ) ) )
  '  |____| .__|_| |_|_| |_\__, | / / / /
 =========|_|==============|___/=/_/_/_/
 :: Spring Boot ::                (v4.0.0)

INFO  --- Starting TecsupProyectosApplication
INFO  --- Tomcat initialized with port 8080
INFO  --- Starting Servlet engine: Apache Tomcat/xxx
INFO  --- HikariPool-1 - Starting...
INFO  --- HikariPool-1 - Added connection
INFO  --- Started TecsupProyectosApplication in X.XXX seconds
[DataInitializer] DB already has X projects. Skipping seeding.
```

---

## 10. Guia de Pruebas

### 10.1 Pruebas Automatizadas

#### Ejecutar todos los tests:
```bash
.\mvnw.cmd test
```

#### Test existente:
El proyecto incluye un test basico de carga de contexto en:
`src/test/java/com/example/tecsup_proyectos/TecsupProyectosApplicationTests.java`

```java
@SpringBootTest
class TecsupProyectosApplicationTests {
    @Test
    void contextLoads() {
        // Verifica que el contexto de Spring cargue correctamente
    }
}
```

### 10.2 Pruebas Manuales con cURL

#### 10.2.1 Listar Proyectos
```bash
curl -X GET http://localhost:8080/api/proyectos
```

#### 10.2.2 Obtener Proyecto por ID
```bash
curl -X GET http://localhost:8080/api/proyectos/1
```

#### 10.2.3 Login y Obtener JWT
```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d "{\"username\":\"admin\",\"password\":\"admin\"}"
```

#### 10.2.4 Agregar Proyecto a Lista de Interes
```bash
curl -X POST http://localhost:8080/api/lista-interes/add/1/1
```

#### 10.2.5 Ver Lista de Interes
```bash
curl -X GET http://localhost:8080/api/lista-interes/1
```

#### 10.2.6 Registrar Donacion
```bash
curl -X POST http://localhost:8080/api/checkout/donar \
  -H "Content-Type: application/json" \
  -d "{\"monto\":100,\"proyectoId\":1}"
```

#### 10.2.7 Generar Enlace WhatsApp
```bash
curl -X POST http://localhost:8080/api/checkout/contacto \
  -H "Content-Type: application/json" \
  -d "{\"proyectoId\":1,\"nombre\":\"Test\",\"telefono\":\"999888777\",\"mensaje\":\"Hola\"}"
```

#### 10.2.8 Registrar Solicitud de Reclutamiento
```bash
curl -X POST http://localhost:8080/api/checkout/contacto-reclutamiento \
  -H "Content-Type: application/json" \
  -d "{\"nombre\":\"Recruiter\",\"empresa\":\"Corp\",\"email\":\"test@test.com\",\"telefono\":\"999\",\"industria\":\"Tech\",\"perfiles\":\"Java Dev\"}"
```

#### 10.2.9 Listar Reclutamientos (Admin)
```bash
# Con header legacy
curl -X GET http://localhost:8080/api/checkout/reclutamientos \
  -H "X-Is-Admin: true"

# Con JWT (reemplazar TOKEN con el token obtenido del login)
curl -X GET http://localhost:8080/api/checkout/reclutamientos \
  -H "Authorization: Bearer TOKEN"
```

#### 10.2.10 Actualizar Estado de Reclutamiento
```bash
curl -X PUT http://localhost:8080/api/checkout/reclutamientos/1/status \
  -H "Content-Type: application/json" \
  -H "X-Is-Admin: true" \
  -d "{\"status\":\"CONFIRMADO\"}"
```

#### 10.2.11 Solicitar Inversion
```bash
curl -X POST http://localhost:8080/api/checkout/invertir \
  -H "Content-Type: application/json" \
  -d "{\"proyectoId\":1,\"nombre\":\"Inversor\",\"email\":\"inv@test.com\",\"telefono\":\"999\",\"monto\":\"5000\",\"experiencia\":\"10 years\",\"motivo\":\"Interested\"}"
```

### 10.3 Pruebas con Postman

1. Crear una nueva coleccion "TECSUP Proyectos API"
2. Configurar variable de entorno `baseUrl` = `http://localhost:8080`
3. Para endpoints admin, agregar header `Authorization: Bearer {{token}}`

### 10.4 Pruebas de Integracion con Frontend

El backend esta configurado con CORS para:
- `http://localhost:5173`
- `http://127.0.0.1:5173`

Si el frontend React esta corriendo, deberia conectar automaticamente.

---

## 11. Despliegue con Docker

### 11.1 Dockerfile del Proyecto

```dockerfile
FROM eclipse-temurin:17-jdk-alpine
WORKDIR /app

COPY target/tecsup_proyectos-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
```

### 11.2 Construir la Imagen

```bash
# Primero compilar el JAR
.\mvnw.cmd clean package -DskipTests

# Construir imagen Docker
cd tecsup_proyectos
docker build -t tecsup-proyectos:latest .
```

### 11.3 Ejecutar el Contenedor

```bash
docker run -d \
  --name tecsup-api \
  -p 8080:8080 \
  -e SPRING_DATASOURCE_URL=jdbc:postgresql://host.docker.internal:5432/proyectos_tecsup \
  -e SPRING_DATASOURCE_USERNAME=postgres \
  -e SPRING_DATASOURCE_PASSWORD=7630 \
  -e JWT_SECRET=mi-secreto-seguro-produccion \
  -e STRIPE_SECRET_KEY=sk_test_xxx \
  -e ADMIN_USER=admin \
  -e ADMIN_PASSWORD=admin-seguro \
  tecsup-proyectos:latest
```

### 11.4 Docker Compose Completo

Crear archivo `docker-compose.yml` en la raiz del proyecto:

```yaml
version: '3.8'

services:
  # Base de Datos PostgreSQL
  db:
    image: postgres:15-alpine
    container_name: tecsup-postgres
    environment:
      POSTGRES_DB: proyectos_tecsup
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: 7630
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U postgres"]
      interval: 10s
      timeout: 5s
      retries: 5

  # Backend Java Spring Boot
  backend-java:
    build: ./tecsup_proyectos
    container_name: tecsup-api
    ports:
      - "8080:8080"
    depends_on:
      db:
        condition: service_healthy
    environment:
      SPRING_DATASOURCE_URL: jdbc:postgresql://db:5432/proyectos_tecsup
      SPRING_DATASOURCE_USERNAME: postgres
      SPRING_DATASOURCE_PASSWORD: 7630
      JWT_SECRET: ${JWT_SECRET:-cambiar-en-produccion}
      ADMIN_USER: ${ADMIN_USER:-admin}
      ADMIN_PASSWORD: ${ADMIN_PASSWORD:-admin}
      STRIPE_SECRET_KEY: ${STRIPE_SECRET_KEY}
    restart: unless-stopped

  # Backend Python Django (si aplica)
  backend-python:
    build: ./empresariales
    container_name: tecsup-django
    ports:
      - "8000:8000"
    depends_on:
      db:
        condition: service_healthy
    environment:
      DATABASE_URL: postgres://postgres:7630@db:5432/proyectos_tecsup
    restart: unless-stopped

  # Frontend React (produccion)
  frontend:
    build: ./frontend
    container_name: tecsup-frontend
    ports:
      - "5173:80"
    depends_on:
      - backend-java
    restart: unless-stopped

volumes:
  postgres_data:
```

### 11.5 Comandos Docker Compose

```bash
# Construir e iniciar todos los servicios
docker-compose up --build -d

# Ver logs
docker-compose logs -f

# Ver logs de un servicio especifico
docker-compose logs -f backend-java

# Detener servicios
docker-compose down

# Detener y eliminar volumenes (CUIDADO: borra datos)
docker-compose down -v
```

---

## 12. Integracion con Stripe (Pagos)

### 12.1 Configuracion Inicial

1. Crear cuenta en [Stripe Dashboard](https://dashboard.stripe.com)
2. Ir a Developers > API Keys
3. Copiar la **Secret Key** (sk_test_xxx para pruebas)
4. Configurar variable de entorno:
```bash
export STRIPE_SECRET_KEY=sk_test_xxx
```

### 12.2 Flujo de Pago

```
┌──────────────────┐         ┌──────────────────┐         ┌──────────────────┐
│    FRONTEND      │         │     BACKEND      │         │     STRIPE       │
│    (React)       │         │   (Spring Boot)  │         │     API          │
└────────┬─────────┘         └────────┬─────────┘         └────────┬─────────┘
         │                            │                            │
         │ 1. Usuario hace clic      │                            │
         │    en "Donar"             │                            │
         │                            │                            │
         │ 2. POST /create-payment-intent                         │
         │    {monto: 50, currency: "pen"}                        │
         │───────────────────────────>│                            │
         │                            │                            │
         │                            │ 3. PaymentIntent.create()  │
         │                            │───────────────────────────>│
         │                            │                            │
         │                            │ 4. {clientSecret, id}      │
         │                            │<───────────────────────────│
         │                            │                            │
         │ 5. {clientSecret: "pi_xxx_secret_xxx"}                  │
         │<───────────────────────────│                            │
         │                            │                            │
         │ 6. stripe.confirmCardPayment(clientSecret, {...})       │
         │────────────────────────────────────────────────────────>│
         │                            │                            │
         │ 7. Pago procesado (exito o error)                       │
         │<────────────────────────────────────────────────────────│
         │                            │                            │
```

### 12.3 Monedas Soportadas

Por defecto usa `PEN` (Soles Peruanos). Se puede cambiar con el parametro `currency`:
- `pen` - Soles Peruanos
- `usd` - Dolares Americanos
- `eur` - Euros

### 12.4 Tarjetas de Prueba

| Numero | Resultado |
|--------|-----------|
| 4242 4242 4242 4242 | Pago exitoso |
| 4000 0000 0000 0002 | Tarjeta rechazada |
| 4000 0000 0000 9995 | Fondos insuficientes |

Usar cualquier fecha futura y cualquier CVC de 3 digitos.

---

## 13. Problemas Comunes y Soluciones

### 13.1 Error de Conexion a PostgreSQL

**Sintoma:**
```
Connection refused to host: localhost, port: 5432
```

**Solucion:**
1. Verificar que PostgreSQL este corriendo:
   ```bash
   # Windows
   services.msc  # Buscar "postgresql"

   # Linux
   sudo systemctl status postgresql
   ```
2. Verificar que la base de datos exista:
   ```sql
   \l  -- Lista bases de datos en psql
   ```
3. Verificar credenciales en `application.properties`

### 13.2 Puerto 8080 en Uso

**Sintoma:**
```
Web server failed to start. Port 8080 was already in use.
```

**Solucion:**
```bash
# Windows - encontrar proceso
netstat -ano | findstr :8080

# Terminar proceso (reemplazar PID)
taskkill /PID 12345 /F

# O cambiar puerto en application.properties
server.port=8081
```

### 13.3 Stripe No Configurado

**Sintoma:**
```json
{"error": "Stripe no esta configurado en el servidor"}
```

**Solucion:**
Configurar la variable de entorno `STRIPE_SECRET_KEY`:
```bash
# Windows PowerShell
$env:STRIPE_SECRET_KEY = "sk_test_xxx"

# Reiniciar la aplicacion
```

### 13.4 Error de CORS en Frontend

**Sintoma:**
```
Access to XMLHttpRequest blocked by CORS policy
```

**Solucion:**
Verificar que el frontend corre en un origen permitido:
- `http://localhost:5173`
- `http://127.0.0.1:5173`

Si usas otro puerto, agregar en los controladores:
```java
@CrossOrigin(origins = {"http://localhost:5173", "http://tu-dominio.com"})
```

### 13.5 Base de Datos Vacia

**Sintoma:**
La API retorna array vacio `[]` en `/api/proyectos`

**Solucion:**
El `DataInitializer` crea un proyecto de ejemplo automaticamente. Para cargar datos completos:
1. Buscar el archivo `RESTORE_FULL_DB.sql` en el proyecto
2. Ejecutarlo en pgAdmin o psql:
   ```bash
   psql -U postgres -d proyectos_tecsup -f RESTORE_FULL_DB.sql
   ```

### 13.6 Token JWT Expirado

**Sintoma:**
```
401 Unauthorized en endpoints protegidos
```

**Solucion:**
Los tokens expiran en 6 horas. Obtener un nuevo token:
```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"admin"}'
```

---

## 14. Anexos

### 14.1 Numero de WhatsApp Configurado

El sistema genera enlaces de WhatsApp hacia: **+51 976 421 323**

Este numero se usa para:
- Solicitudes de contacto sobre proyectos
- Solicitudes de inversion

Para cambiar, modificar en `CheckoutController.java`:
```java
private static final String WHATSAPP_PHONE = "51976421323";
```

### 14.2 Usuarios por Defecto

| Usuario | Password | Rol | Donde se configura |
|---------|----------|-----|-------------------|
| admin | admin | ADMIN | Variables de entorno o valores por defecto |

### 14.3 Scripts SQL Disponibles

| Script | Descripcion |
|--------|-------------|
| `RESTORE_FULL_DB.sql` | Inserta 16 proyectos completos |
| `FIX_FK_CONSTRAINT.sql` | Corrige restricciones de FK |
| `FIX_UTF8_ENCODING.sql` | Corrige problemas de codificacion |
| `fix_integrantes.sql` | Corrige formato JSON de integrantes |

### 14.4 Puertos Utilizados

| Servicio | Puerto | Protocolo |
|----------|--------|-----------|
| Backend Java | 8080 | HTTP |
| Backend Django | 8000 | HTTP |
| Frontend React | 5173 | HTTP |
| PostgreSQL | 5432 | TCP |

### 14.5 Checklist de Despliegue a Produccion

- [ ] Cambiar `JWT_SECRET` a un valor seguro y largo
- [ ] Cambiar `ADMIN_PASSWORD` a una contrasena segura
- [ ] Configurar HTTPS/SSL
- [ ] Configurar `ddl-auto=validate` en lugar de `update`
- [ ] Configurar CORS solo para dominios de produccion
- [ ] Usar Stripe keys de produccion (sk_live_xxx)
- [ ] Configurar backups automaticos de PostgreSQL
- [ ] Configurar monitoreo y alertas
- [ ] Revisar logs de seguridad

---

## Historial de Versiones del Documento

| Version | Fecha | Cambios |
|---------|-------|---------|
| 1.0 | 05/02/2026 | Documentacion inicial completa |

---

