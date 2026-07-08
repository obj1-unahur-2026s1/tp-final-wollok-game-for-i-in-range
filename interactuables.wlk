import cordura.*
import juego.*
import personaje.*
class Interactuable {
    var property position
    method interactuar()
}

class Puerta inherits Interactuable{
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

<<<<<<< HEAD
class Guardable inherits Interactuable {
    const property image 
    override method interactuar(){
        if (not personaje.inventario().contains(self) )
            personaje.obtenerObjeto(self)
    }
}

class Contenedor inherits Guardable{
    var objetoInterior

    override method interactuar() {
        if (not personaje.inventario().contains(self))
            personaje.obtenerObjeto(objetoInterior)
=======
class Camilla inherits Interactuable {
    var property position

    method image() = "camilla.png"

    override method interactuar() {
        position = personaje.position()
        personaje.carga(self)
>>>>>>> 0932a193038cf88367b2a0c7fd1e77a0fd1f88f6
    }
}