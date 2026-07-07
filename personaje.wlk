import habitaciones.*
import wollok.game.*
import juego.*
import pantallas.*

object personaje {
    var property position = game.at(6,3)
    const property inventario = []
    var property habitacionActual = null
    var property carga = null

    method estaCargando() = carga != null
    method limpiar() {carga = null}
    
    method estadoActual() {
        if (cordura.nivel() < 20) return estadoLoco
        if (cordura.nivel() < 70) return estadoMedio
        return estadoSano
    }

    method image() = self.estadoActual().imagePersonaje()
    
    method puedeCaminar(proximaPosicion) = habitacionActual.esTransitable(proximaPosicion)

    method actualizarPosicionCarga() {
        if (self.estaCargando()) {
            carga.position(position)
        }
    } 

    method caminarDerecha() { 
        if (self.puedeCaminar(position.right(1))) {
            position = position.right(1)
            self.actualizarPosicionCarga()
        }
    } 
    method caminarIzquierda() {
        if (self.puedeCaminar(position.left(1))) {
            position = position.left(1)
            self.actualizarPosicionCarga()
        }
    }
    method caminarArriba() {
        if (self.puedeCaminar(position.up(1))) { 
            position = position.up(1) 
            self.actualizarPosicionCarga()
        }
    }
    method caminarAbajo() {
        if (self.puedeCaminar(position.down(1))) {
            position = position.down(1) 
            self.actualizarPosicionCarga()
        }
    }
    
    method obtenerObjeto(unObjecto){inventario.add(unObjecto)}
}

// Cordura del personaje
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
    var animacionAlternada = false

    method alternarAnimacion() { animacionAlternada = not animacionAlternada }

    method image() {
        const listaImagenes = personaje.estadoActual().imagenes()
        return if (animacionAlternada) listaImagenes.get(0) else listaImagenes.get(1)
    }
}


// Estados de cordura del personaje (junto a las caritas)
object estadoSano {
    method imagePersonaje() = "normal.png"
    method imagenes() = ["cordura1.png", "cordura2.png"]
}

object estadoMedio {
    method imagePersonaje() = "medio.png"
    method imagenes() = ["cordura3.png", "cordura4.png"]
}

object estadoLoco {
    method imagePersonaje() = "loco.png"
    method imagenes() = ["cordura5.png", "cordura6.png"]
}