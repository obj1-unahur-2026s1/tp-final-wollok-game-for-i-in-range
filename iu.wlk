import habitaciones.*
import juego.*
import personaje.*
import inventario.*
import enemigos.*
import cordura.*

object interfaz{
    var property position = game.at(0,0)
    method image() = "iu.png"
    const iu = [self, contadorVisual, coordenadas, textoLlaves, textoCordura]

    method visualesOcultos() = not game.hasVisual(iu.anyOne())

    method reiniciar() {
        self.descargar()
        self.cargar()
    }
    method descargar() {
        iu.forEach({e => juego.sacarVisual(e)})
        inventario.descargarItems()
        ticks.detener()
    }
    method cargar() {
        iu.forEach({e => juego.añadirVisual(e)})
        ticks.iniciar()
        inventario.cargarItems()
    }
}
object ticks{
    const timerCordura = game.tick(2000, {cordura.disminuir(1)}, false)
    const timerEnemigos = game.tick(1000, {habitaciones.todas().forEach({h => h.moverEnemigos()})}, false)    
    
    method iniciar(){
        timerCordura.start()
        timerEnemigos.start()
    }
    method detener(){
        timerCordura.stop()
        timerEnemigos.stop()
    }
}

object botones {
    const property image = "botones.png"
    method position() = game.at(19, 12)
}
// Visuales del juego
object textoCordura {
    var property position = game.at(3, 13)
    method text() = cordura.nivel().toString()
    method textColor() = "110c00"
}

object contadorVisual {
    var property position = game.at(2, 12)
    method image() = cordura.estado().imagenVisual()
}

object textoLlaves {
    var property position = game.at(6,13)
    method text() = personaje.llaves().toString()
    method textColor() = "110c00"
}

// texto visual de coordenadas
object coordenadas {
    var property position = game.at(1, 14)
    method text() = "POS: X=" + personaje.position().x() + " Y=" + personaje.position().y()
    method textColor() = "FFFFFF"
}