package cl.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import cl.clases.RespuestaEncuesta;

/**
 * Servlet implementation class RegistraEncuesta
 */
@WebServlet("/registraRespuesta")
public class RegistraRespuesta extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public RegistraRespuesta() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.getRequestDispatcher("/encuesta.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		//Capturar los datos
		String nombre = request.getParameter("nombre");
		int edad = Integer.parseInt(request.getParameter("edad"));
		String recomendar = request.getParameter("recomendar");
		int calificacion = Integer.parseInt(request.getParameter("calificacion"));
		String comentario = request.getParameter("comentario");
		
		//Crea encuesta
		RespuestaEncuesta respuesta = new RespuestaEncuesta(nombre, edad, recomendar, calificacion, comentario);
		
		//Agregamos un atributo al request
		request.setAttribute("respuesta", respuesta);
						
		//Redirige a resultados.jsp
		request.getRequestDispatcher("/resultados.jsp").forward(request, response);
	}

}
