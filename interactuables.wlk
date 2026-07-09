import juego.*
import personaje.*
import pantallas.*
import cordura.*

class Interactuable {
    var property position

    method interactuar()

    method esEnemigo() = false
}

class Puerta inherits Interactuable {

    const property habitacion
    var property otraPuerta = null
    
    method image() = "cuadrado.png"

    override method interactuar() {
        if (personaje.habitacionActual().image() == habitacion.image()) {
            juego.cambiarHabitacion(otraPuerta.habitacion(), otraPuerta.position())
        }
    } 
}


class Cargable inherits Interactuable {

    const property image

    override method interactuar() {
        position = personaje.position()
        personaje.carga(self)
    }
}


class Guardable inherits Interactuable {

    const property image
    var ranura = null

    override method position() {
        if (ranura == null) {
            return super()
        } else {
            return inventario.posicionRanura(ranura)
        }
    }

    override method interactuar() {
        if (not personaje.inventario().contains(self))
            personaje.obtenerObjeto(self)
    }

    method guardarEnRanura(unaRanura) { ranura = unaRanura }

    method sacarDeInventario() { ranura = null }

    method usar() {}
}


class Contenedor inherits Guardable {

    var objetoInterior

    override method interactuar() {
        if (not personaje.inventario().contains(self))
            personaje.obtenerObjeto(objetoInterior)
    }
}


class PocionDeCordura inherits Guardable {

    override method usar() {
        cordura.aumentar(100)
    }
}