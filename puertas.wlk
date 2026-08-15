import pantallas.*
import interactuables.*
import personaje.*
import juego.*
import habitaciones.*
import mensajes.*
class Puerta inherits Interactuable (image = "cuadrado.png"){
    const property otraHabitacion = null
    var property otraPuerta = null
    
    override method interactuar() {
        if (otraPuerta != null) {
            habitacion.descargar()
            juego.entrarAHabitacion(otraPuerta.habitacion(), otraPuerta.position())
        }
    } 
    method emparejar(){
        const puerta2 = otraHabitacion.puertas().findOrDefault({p => p.otraHabitacion() == habitacion}, null)
        otraPuerta = puerta2
    }
}

class PuertaBloqueada inherits Puerta {
    override method interactuar() {
        if (otraHabitacion.puzzleResuelto()) {
            super()
        }
    }
}

class PuertaConLlave inherits Puerta {
    const property llaveDeHabitacion
    var estaDesbloqueada = false

    override method interactuar() {
        if(not estaDesbloqueada){
            self.desbloquear()
        } else{
            super()
        }

    }
    method desbloquear(){
        if(personaje.tieneLlave(llaveDeHabitacion)){
            personaje.usarLlave(llaveDeHabitacion)
            estaDesbloqueada = true
        } else{
            mensajeNecesitoLlave.mostrar()
        }
    }
}

object salidaFinal inherits PuertaConLlave(position = game.at(19,11), habitacion = pasilloHabitaciones, llaveDeHabitacion = pasilloHabitaciones) {
    const llavesNecesarias = 0
    override method interactuar() {
        if (personaje.llaves() >= llavesNecesarias) {
            pantallaVictoria.finalizar()
        } else {
            const faltantes = llavesNecesarias - personaje.llaves()
            game.say(personaje, "Me faltan " + faltantes + " llaves para escapar")
        }
    }
}
