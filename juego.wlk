import controles.*
import interactuables.*
import habitaciones.*
import pantallas.*
import objetos.*
import personaje.*
import coordenadas.*

// objeto juego
object juego{
    const documentacion = new Historia(image = "documentacion.png", siguiente = null)
    const noticia2 = new Historia(image = "noticia2.png", siguiente = documentacion)
    const noticia1 = new Historia(image = "noticia1.png", siguiente = noticia2)
    const imagenesHistoria = [noticia1, noticia2, documentacion]
    var historiaActual = 0
    var property juegoIniciado = false

    method iniciar() {
        game.addVisual(inicio)
        habitaciones.inicializar()
        controles.iniciarControles()
    }

// metodo que narra la historia del juego
    method narrarHistoria(){
        if (historiaActual < imagenesHistoria.size()){
            if (historiaActual == 0) { game.removeVisual(inicio) } 
            else { game.removeVisual(imagenesHistoria.get(historiaActual - 1)) }
            game.addVisual(imagenesHistoria.get(historiaActual))
            historiaActual += 1
        } else {
            game.removeVisual(imagenesHistoria.get(historiaActual - 1))
            juegoIniciado = true
            self.empezar()
        }
    }

// metodo que reinicia el juego completo
    method reiniciarJuegoCompleto() {
        game.clear()
        controles.iniciarControles()
        
        historiaActual = 0
        juegoIniciado = true
        
        personaje.inventario().clear()
        cordura.nivel(100)
        cordura.gameOverMostrado(false)
        
        self.empezar()
    }

// metodo que reinicia la habitacion actual
    method reiniciarHabitacion() {
        personaje.habitacionActual().reiniciar()
        personaje.limpiar()
        self.cambiarHabitacion(personaje.habitacionActual(), 6, 3)
    }

// metodo que vuelve al inicio del juego
    method volverAlInicio() {
        juegoIniciado = false
        historiaActual = 0
        game.clear()
        personaje.inventario().clear()
        cordura.nivel(100)
        cordura.gameOverMostrado(false)
        habitaciones.limpiar()
        self.iniciar()
    }

    method cargarUI() {
        game.addVisual(textoCordura)
        game.addVisual(contadorVisual)
        game.addVisual(textoCoordenadas) 
    }

    method descargarUI() {
        game.removeVisual(textoCordura)
        game.removeVisual(contadorVisual)
        game.removeVisual(textoCoordenadas)
    }

    method cargarHabitacion(unaHabitacion, x, y) {
        personaje.habitacionActual(unaHabitacion)
        personaje.position(game.at(x, y))
        game.addVisual(unaHabitacion)
        game.addVisual(personaje)
        unaHabitacion.objetos().forEach({o => game.addVisual(o)})
    }

    method descargarHabitacionActual() {
        game.removeVisual(personaje.habitacionActual())
        game.removeVisual(personaje)
        personaje.habitacionActual().objetos().forEach({o => game.removeVisual(o)})
    }

    method cambiarHabitacion(unaHabitacion, x, y){
        self.descargarHabitacionActual()
        self.cargarHabitacion(unaHabitacion, x, y)
        self.reiniciarUI()
    }

    method reiniciarUI() {
        self.descargarUI()
        self.cargarUI()
    }

    method empezar(){
        if (juegoIniciado) {
            (2..23).forEach({ x => (2..13).forEach({ y => dormitorio.transitables(game.at(x, y)) }) })
            self.cargarHabitacion(dormitorio, 6, 3)
            self.cargarUI()
            game.onTick(2000, "perdidaCordura", { cordura.disminuir(1) })
            game.onTick(500, "animarContador", { contadorVisual.alternarAnimacion() })
        }
    }
}