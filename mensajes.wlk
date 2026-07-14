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

object mensajeLlave {
    const property image = "llave2.png"
    method position() = game.at(0,-6)
}

object mensajePocionEncontrada {
    const property image = "pocionEncontrada.png"
    method position() = game.at(0,-6)
}

object mensajePocionConsumida {
    const property image = "pocionConsumida.png"
    method position() = game.at(0,-6)
}

object mensajeEnemigo {
    const property image = "golpe.png"
    method position() = game.at(0,-6)
}

object mensajePuerta {
    const property image = "puertaDesbloqueada.png"
    method position() = game.at(0,-6)
}