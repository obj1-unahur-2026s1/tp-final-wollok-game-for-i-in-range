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