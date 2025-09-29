# JAVA0078_M5_Encuesta

## Descripción del proyecto

Este proyecto implementa una aplicación web en **Java con Servlets y
JSP** que simula una encuesta de satisfacción de usuarios sobre un sitio
web.
El sistema permite:
- Registrar las respuestas de un usuario a través de un formulario.
- Mostrar los resultados individuales ingresados.
- Visualizar un listado con múltiples respuestas simuladas.

---

## Estructura del Proyecto

```
src/main/java
 └── cl/
     ├── clases/
     │   └── RespuestaEncuesta.java
     └── web/
         ├── ListaRespuestas.java
         └── RegistraRespuesta.java
src/main/webapp/
 ├── encuesta.jsp
 ├── lista_respuestas.jsp
 └── resultados.jsp
```
---

## Clases principales

### `RespuestaEncuesta` (paquete `cl.clases`)

Clase que modela la respuesta de un usuario a la encuesta.
Atributos: - `nombre` (String): Nombre del usuario.
- `edad` (int): Edad del usuario.
- `recomendar` (String): Valor "si" o "no" según si recomienda el
sitio.
- `calificacion` (int): Calificación del 1 al 5.
- `comentario` (String): Comentario adicional ingresado por el usuario.

Incluye constructor, getters/setters y método `toString()`.

---

## Servlets

### `RegistraRespuesta` (paquete `cl.web`)

-   Muestra el formulario de encuesta (`encuesta.jsp`).
-   Recibe los datos vía `POST`, instancia un objeto `RespuestaEncuesta`
    y lo envía como atributo a `resultados.jsp`.

### `ListaRespuestas` (paquete `cl.web`)

-   Genera una lista simulada de respuestas
    (`ArrayList<RespuestaEncuesta>`).
-   Envía esta lista como atributo a la vista `lista_respuestas.jsp`,
    donde se muestran todas las respuestas registradas.

---

## Vistas JSP

### `encuesta.jsp`

Formulario que solicita:
- Nombre.
- Edad.
- Si recomienda el sitio (radio buttons Sí/No).
- Calificación (1 a 5, desplegable).
- Comentario adicional (textarea).

### `resultados.jsp`

Muestra la respuesta ingresada por el usuario.
Incluye reglas de negocio:
- Mensaje especial si la calificación es mayor o igual a 4.
- Advertencia si la edad es menor de 18.
- Diferenciación de mensajes según la recomendación.
- Conteo de caracteres del comentario ingresado.

### `lista_respuestas.jsp`

Muestra en tabla todas las respuestas simuladas.
Incluye:
- Advertencia en color naranja si el usuario es menor de edad.
- Resaltado en rojo si la calificación es menor a 3.

---

## Flujo principal

1.  El usuario accede al formulario (`encuesta.jsp`).
2.  Completa y envía la encuesta.
3.  El servlet `RegistraRespuesta` procesa la información y redirige a
    `resultados.jsp`.
4.  Desde los resultados, el usuario puede volver al formulario o ir al
    listado de respuestas (`listaRespuestas`).
5.  El servlet `ListaRespuestas` carga la lista y la muestra en
    `lista_respuestas.jsp`.

---

## Requisitos

- Java 17 o superior
- Apache Tomcat 10+
- Jakarta EE (Servlets 5)
- JSTL para Jakarta (`jakarta.servlet.jsp.jstl` y `jakarta.servlet.jsp.jstl-api`)

---

## Ejecución

1. Importa el proyecto en **Spring Tool Suite (STS)** o **Eclipse** como *Dynamic Web Project*.
2. Configura Apache Tomcat como servidor.
3. Despliega la aplicación en Tomcat.
4.  Acceder desde el navegador en:
    -   Formulario:
        `http://localhost:8080/JAVA0078_M5_Encuesta/registraRespuesta`
    -   Listado de respuestas:
        `http://localhost:8080/JAVA0078_M5_Encuesta/listaRespuestas`

---

## Autores

-   Thalia Riquelme
-   Luis Romero
-   Laura Duhalde
