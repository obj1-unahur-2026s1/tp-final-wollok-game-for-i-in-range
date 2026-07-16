import personaje.*
import inventario.*
import cordura.*

object interfaz{
    method cargarUI() {
        game.addVisual(botones)
        game.addVisual(inventarioUI)
        game.addVisual(iconoLlave)
        game.addVisual(contadorVisual)
        game.addVisual(textoCoordenadas)
        game.addVisual(textoLlaves)
        game.addVisual(textoCordura)

        inventario.items().forEach({item =>
            if (item != null) {
                game.removeVisual(item)
                game.addVisual(item)
            }
        })
    }
    method descargarUI() {
        game.removeVisual(textoCordura)
        game.removeVisual(contadorVisual)
        game.removeVisual(textoCoordenadas)
        game.removeVisual(botones)
        game.removeVisual(inventarioUI)
        game.removeVisual(iconoLlave)
        game.removeVisual(textoLlaves)
    }
    method reiniciarUI() {
        self.descargarUI()
        self.cargarUI()
    }
}
object botones {
    const property image = "botones.png"
    method position() = game.at(20, 13)
}
object inventarioUI {
    const property image = "inventario.png"
    method position() = game.at(0, 0)

    method posicionRanura(numero) {
        return game.at(1, 4 - numero)
    }
}
// Visuales del juego
object textoCordura {
    var property position = game.at(1.5, 13)
    method text() = ":" + cordura.nivel()
    method textColor() = "FFFFFF"
}

object contadorVisual {
    var property position = game.at(1, 12)
    method image() = personaje.estadoActual().imagenVisual()
}
object iconoLlave {
    var property position = game.at(0,11)
    method image() = "contadores.png"
}

object textoLlaves {
    var property position = game.at(4,13)
    method text() = "x " + personaje.llaves()
    method textColor() = "FFFFFF"
}

// texto visual de coordenadas
object textoCoordenadas {
    var property position = game.at(1, 14)
    method text() = "POS: X=" + personaje.position().x() + " Y=" + personaje.position().y()
    method textColor() = "FFFFFF"
}