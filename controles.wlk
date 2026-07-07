import personaje.*
import juego.*

object controles{
    method interactuarCerca() {
        const objetos = personaje.habitacionActual().objetos()
        const puertas = personaje.habitacionActual().puertas()
        const interactuable = objetos.findOrElse({o => self.estaCerca(o)}, {puertas.findOrDefault({p => self.estaCerca(p)}, null)})

        if (interactuable != null) {
            interactuable.interactuar()
        }
    }

    method estaCerca(unObjeto) {
        const diferenciaX = (personaje.position().x() - unObjeto.position().x()).abs()
        const diferenciaY = (personaje.position().y() - unObjeto.position().y()).abs()

        return (diferenciaX <= 1 and diferenciaY == 0) or (diferenciaY <= 1 and diferenciaX == 0)
    }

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
            if (personaje.estaCargando()) {
                personaje.carga(null)
            } else {
                self.interactuarCerca()
            }
        })
    }
}