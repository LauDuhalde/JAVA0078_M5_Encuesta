<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Encuesta</title>
</head>
<body>
	<div>
		<h2>Califica nuestro sitio web</h2>
	    <form action="registraRespuesta" method="post">
	        <!-- Nombre del usuario -->
	        <label for="nombre">Nombre:</label>
	        <input type="text" id="nombre" name="nombre" required>
	        <br><br>
	        
	        <!-- Edad -->
	        <label for="edad">Edad:</label>
	        <input type="number" id="edad" name="edad" required>
	        <br><br>
	        
	        <!-- Recomendar -->
			<p>¿Recomendarías este sitio a otros?</p>
			<input type="radio" id="recomendarSi" name="recomendar" value="si" required>
			<label for="recomendarSi">Sí</label>
			
			<input type="radio" id="recomendarNo" name="recomendar" value="no">
			<label for="recomendarNo">No</label>
			<br><br>
	
	        <!-- Calificacion -->
	        <label for="calificacion">Calificación:</label>
	        <select id="calificacion" name="calificacion" required>
	            <option value="">Seleccione...</option>
	            <option value="1">1</option>
	            <option value="2">2</option>
	            <option value="3">3</option>
	            <option value="4">4</option>
	            <option value="5">5</option>
	        </select>
	        <br><br>
			
			<!-- Comentario adicional -->
			<label for="comentario">Comentario adicional:</label><br>
			<textarea id="comentario" name="comentario" rows="4" cols="50" placeholder="Escribe tu comentario aquí..."></textarea>
			<br><br>
			
	        <!-- Botón -->
	        <button type="submit">Registrar</button>
	    </form>
	</div>
</body>
</html>