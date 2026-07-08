import controles.* import interactuables.* import habitaciones.* import pantallas.*
import personaje.* import coordenadas.* import cordura.*

// objeto juego
object juego{
    var property juegoIniciado = false

    method iniciar() {
        game.addVisual(inicio)
        habitaciones.inicializar()
        controles.iniciarControles()
    }
    method empezar(){
        if (juegoIniciado) {
            habitaciones.cargar(dormitorio, game.at(7,5))
            self.cargarUI()
            game.onTick(2000, "cordura", {cordura.disminuir(1)})
        }
    }

    method cargarUI() {
        game.addVisual(textoCordura)
        game.addVisual(contadorVisual)
        game.addVisual(textoCoordenadas) 
        game.addVisual(botones)
    }
    method descargarUI() {
        game.removeVisual(textoCordura)
        game.removeVisual(contadorVisual)
        game.removeVisual(textoCoordenadas)
    }
    method reiniciarUI() {
        self.descargarUI()
        self.cargarUI()
    }

// metodo que reinicia el juego completo
    method reiniciarJuegoCompleto() {
        game.clear()
        self.iniciar()
        historia.reiniciar()
        juegoIniciado = false
    }
// metodo que reinicia la habitacion actual
    method reiniciarHabitacion() {
        personaje.habitacionActual().reiniciar()
        personaje.limpiar()
        self.cambiarHabitacion(personaje.habitacionActual(), personaje.position())
    }
    method cambiarHabitacion(unaHabitacion, posicion){
        self.descargarHabitacionActual()
        habitaciones.cargar(unaHabitacion, posicion)
        self.reiniciarUI()
    }
    method descargarHabitacionActual() {
        game.removeVisual(personaje.habitacionActual())
        game.removeVisual(personaje)
        personaje.habitacionActual().objetos().forEach({o => game.removeVisual(o)})
    }

// metodo que vuelve al menu
    method volverAlInicio() {
        game.addVisual(inicio)
    }
}