<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Resultados</title>
</head>
<body>
	<div>
		<h2>Resultados de la Encuesta</h2>
	    <!-- Mostrar los datos con c:out -->
	    <p><strong>Nombre:</strong> <c:out value="${respuesta.nombre}" /></p>
	    <p><strong>Edad:</strong> <c:out value="${respuesta.edad}" /></p>
	    <p><strong>Calificación:</strong> <c:out value="${respuesta.calificacion}" /></p>
	    <p><strong>Recomendarías el sitio:</strong> <c:out value="${respuesta.recomendar}" /></p>
	    <p><strong>Comentario:</strong> <c:out value="${respuesta.comentario}" /></p>
	    
	    <!-- Mensaje especial si calificación >= 4 -->
	    <c:if test="${respuesta.calificacion ge 4}">
	        <p style="color:green;"><strong>¡Gracias por tu excelente calificación!</strong></p>
	    </c:if>
	    
	    <!-- Advertencia si es menor de edad -->
	    <c:if test="${respuesta.edad lt 18}">
	        <p style="color:red;"><strong>Advertencia:</strong> Debes ser mayor de edad para participar.</p>
	    </c:if>
	    
	    <!-- Mensaje según recomendar -->
	    <c:choose>
	        <c:when test="${respuesta.recomendar eq 'si'}">
	            <p>¡Nos alegra que nos recomiendes a otros!</p>
	        </c:when>
	        <c:when test="${respuesta.recomendar eq 'no'}">
	            <p>Lamentamos que no nos recomiendes, trabajaremos para mejorar</p>
	        </c:when>
	        <c:otherwise>
	            <p>No respondiste si recomendarías el sitio.</p>
	        </c:otherwise>
	    </c:choose>
	    
	    <!-- Longitud del comentario -->
	    <p>Tu comentario tiene <c:out value="${fn:length(respuesta.comentario)}" /> caracteres.</p>
	    
	    <br>
	    <a href="registraRespuesta">Volver a la encuesta</a><br>
	    <a href="listaRespuestas">Ver otras respuestas</a>
	</div>
</body>
</html>