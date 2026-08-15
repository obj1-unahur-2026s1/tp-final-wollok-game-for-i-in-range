import direcciones.*
import pantallas.*
import personaje.*
import inventario.*
import diario.*
import juego.*
import mensajes.*

object controles {
    // esto pq tiraba un error si apretabas muy rapido el enter al inicio
    method iniciarControles(){
        self.noEnJuego()
        self.enJuego()
    }

    method noEnJuego() {
        if(not juego.juegoIniciado()){
            keyboard.enter().onPressDo({ 
                inicio.sacar()
            })

            keyboard.space().onPressDo({
                juego.sacarVisual(pantallaVictoria)
                juego.sacarVisual(gameOver)
                espacio.sacar()
            })
        }
    }

    method enJuego(){
        if (juego.juegoIniciado()){
// reiniciar juego
            keyboard.i().onPressDo({ 
                estasSeguro.alternar()
            })
            keyboard.s().onPressDo({
                estasSeguro.sacar()
            })

// reiniciar habitacion
            keyboard.r().onPressDo({ 
                juego.reiniciarHabitacion()
            })

// controles
            keyboard.c().onPressDo({
                reglas.alternar()
            })

// diario
            keyboard.j().onPressDo({
                diario.alternar()
            })
            keyboard.a().onPressDo({
                diario.paginaAnterior()
            })
            keyboard.d().onPressDo({
                diario.siguientePagina()
            })

// movimiento
            keyboard.right().onPressDo({ personaje.caminar(derecha) })
            keyboard.left().onPressDo({ personaje.caminar(izquierda) })
            keyboard.up().onPressDo({ personaje.caminar(arriba) })
            keyboard.down().onPressDo({ personaje.caminar(abajo) })

// inventario
            keyboard.num1().onPressDo({ inventario.intentarUsar(0) })
            keyboard.num2().onPressDo({ inventario.intentarUsar(1) })
            keyboard.num3().onPressDo({ inventario.intentarUsar(2) })

// interactuar
            keyboard.e().onPressDo({
                if (personaje.estaCargado()) {
                    personaje.carga(null)
                    personaje.habitacionActual().verificarPuzzle()
                } else {
                    personaje.interactuarCerca()
                }
            })
        }
    }
}