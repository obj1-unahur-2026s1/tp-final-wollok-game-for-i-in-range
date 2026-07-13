import game.*
import pantallas.*

object mensajes {
    var mensajeActual = null

    method mostrar(unMensaje) {
        self.ocultar()
        mensajeActual = unMensaje
        game.addVisual(unMensaje)
    }

    method ocultar() {
        if (mensajeActual != null) {
            game.removeVisual(mensajeActual)
            mensajeActual = null
        }
    }
}

object mensajeLlave1 {
    const property image = "llave1.png"
    method position() = game.at(0, -5)
}

object mensajeLlave2 inherits Pantalla(
    image = "llave2.png"
) {}

object mensajeLlave3 inherits Pantalla(
    image = "llave3.png"
) {}

object mensajeLlave4 inherits Pantalla(
    image = "llave4.png"
) {}

object mensajePocionEncontrada inherits Pantalla(
    image = "pocionEncontrada.png"
) {}

object mensajePocionConsumida inherits Pantalla(
    image = "pocionConsumida.png"
) {}

object mensajeEnemigo inherits Pantalla(
    image = "enemigo.png"
) {}