import pantallas.*
import personaje.*
import estadisticas.*
import eventos.*

object cordura {
    var property nivel = 100
    
    method disminuir(cantidad) {
        nivel -= cantidad
        estadisticas.consumirCordura(cantidad)
        if (cantidad > 1) {
            registroEventos.agregar(
                "Perdiste " + cantidad.toString() + " puntos de cordura."
            )
        }
        
        if (nivel <= 0) {
            nivel = 0
            gameOver.perder()
        }
    }

    method aumentar(cantidad) {
        nivel += cantidad
        if (nivel > 100) {
            nivel = 100
        }
    }
    method reiniciar() {
        nivel = 100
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
// Estados de cordura del personaje (junto a las caritas)
object estadoSano {
    method imagePersonaje() = "normal.png"
    method imagenVisual() = "cordura1.gif"
}

object estadoMedio {
    method imagePersonaje() = "medio.png"
    method imagenVisual() = "cordura2.gif"
}

object estadoLoco {
    method imagePersonaje() = "loco.png"
    method imagenVisual() = "cordura3.gif"
}