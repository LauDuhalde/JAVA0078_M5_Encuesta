package cl.clases;

public class RespuestaEncuesta {
	private String nombre;
    private int edad;
    private String recomendar; // "si" o "no"
    private int calificacion;  // 1 a 5
    private String comentario;
    
	public RespuestaEncuesta(String nombre, int edad, String recomendar, int calificacion, String comentario) {
		super();
		this.nombre = nombre;
		this.edad = edad;
		this.recomendar = recomendar;
		this.calificacion = calificacion;
		this.comentario = comentario;
	}

	public String getNombre() {
		return nombre;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

	public int getEdad() {
		return edad;
	}

	public void setEdad(int edad) {
		this.edad = edad;
	}

	public String getRecomendar() {
		return recomendar;
	}

	public void setRecomendar(String recomendar) {
		this.recomendar = recomendar;
	}

	public int getCalificacion() {
		return calificacion;
	}

	public void setCalificacion(int calificacion) {
		this.calificacion = calificacion;
	}

	public String getComentario() {
		return comentario;
	}

	public void setComentario(String comentario) {
		this.comentario = comentario;
	}

	@Override
	public String toString() {
		return "Encuesta [nombre=" + nombre + ", edad=" + edad + ", recomendar=" + recomendar + ", calificacion="
				+ calificacion + ", comentario=" + comentario + "]";
	}
}
