package cl.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;

import cl.clases.RespuestaEncuesta;

/**
 * Servlet implementation class ListaRespuestas
 */
@WebServlet("/listaRespuestas")
public class ListaRespuestas extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ListaRespuestas() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// Lista simulada
		ArrayList<RespuestaEncuesta> respuestas = new ArrayList<>();
        respuestas.add(new RespuestaEncuesta("Juan", 25, "si", 5, "Excelente sitio!"));
        respuestas.add(new RespuestaEncuesta("María", 17, "si", 2, "Podría mejorar la velocidad."));
        respuestas.add(new RespuestaEncuesta("Pedro", 30, "no", 4, "Muy útil."));
        respuestas.add(new RespuestaEncuesta("Lucía", 20, "no", 1, "No me gustó la experiencia."));
        respuestas.add(new RespuestaEncuesta("Andrés", 28, "si", 3, "Bueno en general."));

        // Enviar la lista como atributo
        request.setAttribute("respuestas", respuestas);

        // Redirigir a la vista JSP
        request.getRequestDispatcher("/lista_respuestas.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
