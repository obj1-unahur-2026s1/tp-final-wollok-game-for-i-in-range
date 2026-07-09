import pantallas.*
import personaje.*
import juego.*

object controles {

    method interactuarCerca() {
        if (personaje.habitacionActual() != null) {
            const objetos = personaje.habitacionActual().objetos()
            const puertas = personaje.habitacionActual().puertas()

            const interactuable = objetos.findOrElse(
                { o => self.estaCerca(o) },
                { puertas.findOrDefault({ p => self.estaCerca(p) }, null) }
            )

            if (interactuable != null) {
                interactuable.interactuar()
            }
        }
    }

    method estaCerca(unObjeto) {
        const diferenciaX = (personaje.position().x() - unObjeto.position().x()).abs()
        const diferenciaY = (personaje.position().y() - unObjeto.position().y()).abs()

        return (diferenciaX <= 1 and diferenciaY == 0) or (diferenciaY <= 1 and diferenciaX == 0)
    }

    method iniciarControles() {

        keyboard.enter().onPressDo({ 
            if (not juego.juegoIniciado()) {
                historia.narrarHistoria()
            } else {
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

        keyboard.right().onPressDo({ personaje.caminarDerecha() })
        keyboard.left().onPressDo({ personaje.caminarIzquierda() })
        keyboard.up().onPressDo({ personaje.caminarArriba() })
        keyboard.down().onPressDo({ personaje.caminarAbajo() })

        keyboard.num1().onPressDo({ personaje.usarRanura(1) })
        keyboard.num2().onPressDo({ personaje.usarRanura(2) })
        keyboard.num3().onPressDo({ personaje.usarRanura(3) })

        keyboard.r().onPressDo({ 
            if (personaje.habitacionActual() != null) {
                juego.reiniciarHabitacion()
            }
        })

        keyboard.i().onPressDo({ if(juego.juegoIniciado())juego.volverAlInicio() })

        keyboard.e().onPressDo({
            if (personaje.estaCargando()) {
                personaje.carga(null)
                personaje.habitacionActual().verificarCamillas()
            } else {
                self.interactuarCerca()
            }
        })
    }
}