import personaje.*
import objetos.*

class Habitacion{
    const property image
    const transitables = []
    const objetos = []
    const puertas = []

    method esTransitable(celda) = transitables.contains(celda)
    method position() = game.origin()
    method puertas(unaPuerta){
        puertas.add(unaPuerta)
    }
    method objetos(unObjeto) {
        objetos.add(unObjeto)
    } 
    method transitables(unaCelda) {
        transitables.add(unaCelda)
    }
}
object pasillo {
    method image() = "pasillo.png"
    method position() = game.origin()
}