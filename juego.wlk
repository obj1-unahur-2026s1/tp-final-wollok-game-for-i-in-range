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
        configuracion.iniciarControles()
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
        configuracion.iniciarControles()
        
        historiaActual = 0
        juegoIniciado = true
        
        personaje.inventario().clear()
        cordura.nivel(100)
        cordura.gameOverMostrado(false)
        
        self.empezar()
    }

// metodo que reinicia la habitacion actual
    method reiniciarHabitacion() {
        personaje.position(game.at(6, 3))
    }

// metodo que vuelve al inicio del juego
    method volverAlInicio() {
        juegoIniciado = false
        historiaActual = 0
        game.clear()
        self.iniciar()
    }

    method empezar(){
        if (juegoIniciado) {
            (2..23).forEach({ x => (2..13).forEach({ y => dormitorio.transitables(game.at(x, y)) }) })
            personaje.habitacionActual(dormitorio)
            personaje.position(game.at(6, 3))
            
            game.addVisual(dormitorio)
            game.addVisual(personaje)
            game.addVisual(textoCordura)
            game.addVisual(contadorVisual)
            game.addVisual(textoCoordenadas) 

            game.onTick(2000, "perdidaCordura", { cordura.disminuir(1) })
            game.onTick(500, "animarContador", { contadorVisual.alternarAnimacion() })
        }
    }

// Habitacion Taller
    method irAlTaller() {
        game.removeVisual(personaje.habitacionActual())
        game.removeVisual(personaje)
        game.removeVisual(textoCordura)
        game.removeVisual(contadorVisual)
        game.removeVisual(textoCoordenadas)
        
        (2..23).forEach({ x => (2..13).forEach({ y => tallerMantenimiento.transitables(game.at(x, y)) }) })
        
        personaje.habitacionActual(tallerMantenimiento)
        personaje.position(game.at(23, 3)) 
        
        game.addVisual(tallerMantenimiento)
        game.addVisual(personaje)
        game.addVisual(textoCordura)
        game.addVisual(contadorVisual)
        game.addVisual(textoCoordenadas)
    }

// Habitacion Pasillo
    method irAlPasillo() {
        game.removeVisual(personaje.habitacionActual())
        game.removeVisual(personaje)
        game.removeVisual(textoCordura)
        game.removeVisual(contadorVisual)
        game.removeVisual(textoCoordenadas)
        
        (2..23).forEach({ x => (2..13).forEach({ y => pasilloHabitaciones.transitables(game.at(x, y)) }) })
        
        personaje.habitacionActual(pasilloHabitaciones)
        personaje.position(game.at(17, 4)) 
        
        game.addVisual(pasilloHabitaciones)
        game.addVisual(personaje)
        game.addVisual(textoCordura)
        game.addVisual(contadorVisual)
        game.addVisual(textoCoordenadas)
    }

// metodo que regresa al dormitorio
    method regresarAlDormitorio(nuevaPosicionX, nuevaPosicionY) {
        game.removeVisual(personaje.habitacionActual())
        game.removeVisual(personaje)
        game.removeVisual(textoCordura)
        game.removeVisual(contadorVisual)
        game.removeVisual(textoCoordenadas)
        
        personaje.habitacionActual(dormitorio)
        personaje.position(game.at(nuevaPosicionX, nuevaPosicionY))
        
        game.addVisual(dormitorio)
        game.addVisual(personaje)
        game.addVisual(textoCordura)
        game.addVisual(contadorVisual)
        game.addVisual(textoCoordenadas)
    }
}

object configuracion{
    method iniciarControles(){
        keyboard.enter().onPressDo({ 
            if (not juego.juegoIniciado()) {
                juego.narrarHistoria()
            } else {
                juego.reiniciarJuegoCompleto()
            }
        })
        
        keyboard.right().onPressDo({ personaje.caminarDerecha() })
        keyboard.left().onPressDo({ personaje.caminarIzquierda() })
        keyboard.up().onPressDo({ personaje.caminarArriba() })
        keyboard.down().onPressDo({ personaje.caminarAbajo() })
        
        keyboard.r().onPressDo({ juego.reiniciarHabitacion() })
        keyboard.i().onPressDo({ juego.volverAlInicio() })
        
        keyboard.z().onPressDo({
            if (personaje.habitacionActual().image() == "dormitorio.png") {
                if (personaje.position().x() == 5 and personaje.position().y() == 2) {
                    juego.irAlTaller()
                }
                else if (personaje.position().x() == 6 and personaje.position().y() == 6) {
                    juego.irAlPasillo()
                }
            }
            else if (personaje.habitacionActual().image() == "habitacionPRUEBA.png") {
                if (personaje.position().x() == 23 and personaje.position().y() == 3) {
                    juego.regresarAlDormitorio(5, 2)
                }
            }
            else if (personaje.habitacionActual().image() == "pasillo.png") {
                if (personaje.position().x() == 17 and personaje.position().y() == 4) {
                    juego.regresarAlDormitorio(6, 6)
                }
            }
        })
    }
}