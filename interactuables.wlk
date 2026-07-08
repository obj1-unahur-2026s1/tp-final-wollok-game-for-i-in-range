import juego.*
import personaje.*
class Interactuable {
    method interactuar()
}

class Puerta inherits Interactuable{
    const property habitacion
    var property position
    var property otraPuerta = null
    
    method image() = "cuadrado.png"
    override method interactuar() {
        if (personaje.habitacionActual().image() == habitacion.image()) {
            juego.cambiarHabitacion(otraPuerta.habitacion(), otraPuerta.position().x(), otraPuerta.position().y())
        }
    } 
}

class Silla inherits Interactuable {
    var property position

    method image() = "silla.png"
    override method interactuar() {
        position = personaje.position()
        personaje.carga(self)
    }
}

class Camilla inherits Interactuable {
    var property position

    method image() = "camilla.png"

    override method interactuar() {
        position = personaje.position()
        personaje.carga(self)
    }
}