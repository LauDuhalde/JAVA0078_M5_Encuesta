<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Listado de Respuestas de Encuesta</title>
</head>
<body>
    <div>
        <h2>Listado de Respuestas de Encuesta</h2>
        <table border="1" cellpadding="5" cellspacing="0">
            <tr>
                <th>Nombre</th>
                <th>Edad</th>
                <th>Calificación</th>
                <th>Comentario</th>
            </tr>
            
            <!-- Iterar respuestas simuladas -->
            <c:forEach var="respuesta" items="${respuestas}">
                <tr>
                    <td><c:out value="${respuesta.nombre}" /></td>
                    
                    <!-- Advertencia si es menor de 18 -->
                    <td>
                        <c:choose>
                            <c:when test="${respuesta.edad lt 18}">
                                <span style="color:orange; font-weight:bold;">
                                    <c:out value="${respuesta.edad}" /> (Menor de edad)
                                </span>
                            </c:when>
                            <c:otherwise>
                                <c:out value="${respuesta.edad}" />
                            </c:otherwise>
                        </c:choose>
                    </td>
                    
                    <!-- Resaltar calificación baja -->
                    <td>
                        <c:choose>
                            <c:when test="${respuesta.calificacion lt 3}">
                                <span style="color:red; font-weight:bold;">
                                    <c:out value="${respuesta.calificacion}" /> (Baja)
                                </span>
                            </c:when>
                            <c:otherwise>
                                <c:out value="${respuesta.calificacion}" />
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td><c:out value="${respuesta.comentario}" /></td>
                </tr>
            </c:forEach>
        </table>
        <br>
        <a href="registraRespuesta">Volver a la encuesta</a><br>
    </div>
</body>
</html>
