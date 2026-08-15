import pantallas.*
import controles.* 
import iu.*
import habitaciones.* 
import personaje.*
import sonidos.* 
import eventos.* 
import estadisticas.*

object juego{
    var juegoIniciado = false
    method juegoIniciado() = juegoIniciado

// inicializacion del juego
    method cargar(){
        game.cellSize(64)
        game.width(25)
        game.height(15)

        self.iniciarMenu()
    }
    method iniciarMenu() {
        habitaciones.inicializar()
        controles.iniciarControles()

        self.añadirVisual(inicio)
    }
    method empezarJuego(){
        juegoIniciado = true

        controles.iniciarControles()
        sonidos.iniciarAmbiente()
        
        dormitorio.cargar()
        reglas.añadir()
    }

// metodo que pausa el juego
    method estaEnPausa() = not juegoIniciado and interfaz.visualesOcultos()
    
    method pausar(){
        juegoIniciado = false
        sonidos.detenerAmbiente()
        interfaz.descargar()
    }
    method play(){
        juegoIniciado = true
        sonidos.iniciarAmbiente()
        interfaz.cargar()
    }

// metodo que reinicia el juego completo
    method reiniciarJuegoCompleto() {
        game.clear()

        sonidos.detenerAmbiente()
        habitaciones.reiniciar()
        personaje.limpiar()
        historia.reiniciar()

        estadisticas.reiniciar()
        registroEventos.limpiar()

        juegoIniciado = false

        self.iniciarMenu()
    }

// metodo que reinicia la habitacion actual
    method reiniciarHabitacion() {
        const habitacion = personaje.habitacionActual()
        estadisticas.sumarReinicioHabitacion()
        registroEventos.reinicioHabitacion()

        habitacion.reiniciar()
        habitacion.recargar()
        personaje.reiniciarHabitacionActual()
        interfaz.reiniciar()
    }

    method entrarAHabitacion(unaHabitacion, posicion){
        unaHabitacion.recargar()
        personaje.empezarEnHabitacion(unaHabitacion, posicion)
        interfaz.reiniciar()
    }

// visuales
    method recargarVisual(unVisual){
        self.sacarVisual(unVisual)
        self.añadirVisual(unVisual)
    }
    method añadirVisual(unVisual){
        if(not game.hasVisual(unVisual)){
            game.addVisual(unVisual)
        }
    }
    method sacarVisual(unVisual){
        if (game.hasVisual(unVisual)){
            game.removeVisual(unVisual)
        }
    }
}
