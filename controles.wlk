import pantallas.*
import personaje.*
import juego.*
import diario.*
import inventario.*
import sonidos.*

object controles {

    method iniciarControles() {

        keyboard.enter().onPressDo({ 
            if (game.hasVisual(inicio)){
                game.removeVisual(inicio)
            }
            if(not juego.juegoIniciado()){
                historia.narrarHistoria()
            }
        })

        keyboard.space().onPressDo({
            if(game.hasVisual(gameOver)){
                game.removeVisual(gameOver)
            } else{
                game.removeVisual(pantallaVictoria)
            }
            game.removeVisual(pressSpace)
        })

        keyboard.s().onPressDo({
            if (game.hasVisual(popUp)) {
                game.removeVisual(popUp)
                popUp.estasSeguro(false)
            }
        })

        keyboard.c().onPressDo({
            if (juego.juegoIniciado()) {    
                if (not game.hasVisual(reglas)) {
                    game.addVisual(reglas)
                } else {
                    game.removeVisual(reglas)
                }
            }
        })

        keyboard.j().onPressDo({
            if (juego.juegoIniciado()) {
                sonidos.diario()
                diario.alternar()
            }
        })
        
        keyboard.a().onPressDo({
            if (juego.juegoIniciado() and diario.abierto()) {
                diario.paginaAnterior()
            }
        })
        
        keyboard.d().onPressDo({
            if (juego.juegoIniciado() and diario.abierto()) {
                diario.siguientePagina()
            }
        })

        keyboard.right().onPressDo({ personaje.caminarDerecha() })
        keyboard.left().onPressDo({ personaje.caminarIzquierda() })
        keyboard.up().onPressDo({ personaje.caminarArriba() })
        keyboard.down().onPressDo({ personaje.caminarAbajo() })

        keyboard.num1().onPressDo({ inventario.intentarUsar(0) })
        keyboard.num2().onPressDo({ inventario.intentarUsar(1) })
        keyboard.num3().onPressDo({ inventario.intentarUsar(2) })

        keyboard.r().onPressDo({ 
            if (personaje.habitacionActual() != null) {
                juego.reiniciarHabitacion()
            }
        })

        keyboard.i().onPressDo({ 
            if(juego.juegoIniciado()){
                if (not popUp.estasSeguro()) {
                    game.addVisual(popUp)
                    popUp.estasSeguro(true)
                } else {
                    popUp.estasSeguro(false)
                    game.removeVisual(popUp)
                    juego.reiniciarJuegoCompleto()
                }
            }
            })

        keyboard.e().onPressDo({
            if (personaje.estaCargando()) {
                personaje.carga(null)
                personaje.habitacionActual().verificarCamillas()
            } else {
                personaje.interactuarCerca()
            }
        })
    }
}