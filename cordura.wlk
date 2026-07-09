import pantallas.*
import personaje.*
object cordura {
    var property nivel = 100
    var property gameOverMostrado = false
    
    method disminuir(cantidad) { 
        nivel -= cantidad 
        if (nivel <=0){
             nivel = 0
            if (!gameOverMostrado){
                gameOverMostrado = true
                self.mostrarGameOver()
            }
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
        gameOverMostrado = false
    }
    method mostrarGameOver(){
        game.removeVisual(personaje)
        game.addVisual(gameOver)
    }
}

// Visuales del juego
object textoCordura {
    var property position = game.at(1, 13)
    method text() = "CORDURA: " + cordura.nivel()
    method textColor() = "FFFFFF"
}

object contadorVisual {
    var property position = game.at(3, 13)
    method image() = personaje.estadoActual().imagenVisual()
}
object iconoLlave {
    var property position = game.at(6,13)
    method image() = "llave.png"
}

object textoLlaves {
    var property position = game.at(8,13)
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