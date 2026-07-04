import personaje.*
import objetos.*

// clase habitacion
class Habitacion {
    const property image 
    const transitables = []
    const objetos = []
    const puertas = []

    // comportamiento
    method esTransitable(celda) = transitables.contains(celda)
    method position() = game.origin()
    
    method puertas(unaPuerta) {
        puertas.add(unaPuerta)
    }
    
    method objetos(unObjeto) {
        objetos.add(unObjeto)
    } 
    
    method transitables(unaCelda) {
        transitables.add(unaCelda)
    }
}

object dormitorio inherits Habitacion(image = "dormitorio.png") {}
object tallerMantenimiento inherits Habitacion(image = "habitacionPRUEBA.png") {}
object pasilloHabitaciones inherits Habitacion(image = "pasillo.png") {}

object pasillo {
    method image() = "pasillo.png"
    method position() = game.origin()
}