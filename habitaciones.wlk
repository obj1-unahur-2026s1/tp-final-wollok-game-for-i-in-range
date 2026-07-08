import personaje.*
import interactuables.*

// clase habitacion
class Habitacion {
    const property image 
    const property objetos = []
    const property puertas = [] 
    const transitables = []

    // comportamiento
    method esTransitable(celda) = transitables.contains(celda)
    method position() = game.origin()
    
    method objetos(unObjeto) {
        objetos.add(unObjeto)
    }

    method puertas(unaPuerta) {
        puertas.add(unaPuerta)
    }
    
    method transitables(unaCelda) {
        transitables.add(unaCelda)
    }

    method limpiar() {
        objetos.clear()
    }

    method reiniciar() {
        self.limpiar()
        self.inicializar()
    }

    method inicializar()
}

object habitaciones {
    const habitaciones = [dormitorio, tallerMantenimiento, pasilloHabitaciones, habitacionCamillas]

    method inicializar() {
        self.crearParDePuertas(dormitorio, 6, 6, tallerMantenimiento, 23, 3)
        self.crearParDePuertas(dormitorio, 5, 2, pasilloHabitaciones, 17, 4)
        self.crearParDePuertas(pasilloHabitaciones, 15, 7, habitacionCamillas, 4, 10)
        self.crearParDePuertas(pasilloHabitaciones, 15, 7, habitacionCamillas, 4, 10)
        habitaciones.forEach({h => h.inicializar()})
    }

    method limpiar() {habitaciones.forEach({h => h.limpiar()})}

    method crearPuerta(unaHabitacion, x, y) {
        const puerta = new Puerta(habitacion = unaHabitacion, position = game.at(x, y))
        unaHabitacion.puertas(puerta)
        return puerta
    }

    method crearParDePuertas(unaHabitacion1, x1, y1, unaHabitacion2, x2, y2) {
        const puerta1 = self.crearPuerta(unaHabitacion1, x1, y1)
        const puerta2 = self.crearPuerta(unaHabitacion2, x2, y2)
        puerta1.otraPuerta(puerta2)
        puerta2.otraPuerta(puerta1)
    }

    method cargar(unaHabitacion, posicion) {
        personaje.habitacionActual(unaHabitacion)
        personaje.position(posicion)
        game.addVisual(unaHabitacion)
        unaHabitacion.objetos().forEach({o => game.addVisual(o)})
        game.addVisual(personaje)
    }
}
object dormitorio inherits Habitacion(image = "dormitorio.png") {
    override method inicializar() {
        (4..18).forEach({ x => (1 ..11).forEach({ y => self.transitables(game.at(x, y)) }) })
        const silla = new Cargable(image = "silla.png", position = game.at(10, 10))
        self.objetos(silla)
    }
}
object tallerMantenimiento inherits Habitacion(image = "habitacionPRUEBA.png") {
    override method inicializar() {
        (1..25).forEach({ x => (1 ..15).forEach({ y => self.transitables(game.at(x, y)) }) })
    }
}
object pasilloHabitaciones inherits Habitacion(image = "pasillo.png") {
    override method inicializar() {
        (5..18).forEach({ x => (2 ..10).forEach({ y => self.transitables(game.at(x, y)) }) })
    }
}
object habitacionCamillas inherits Habitacion(image = "habitacionCamillas.png") {
    override method inicializar() {
            (2..23).forEach({ x =>(2..13).forEach({ 
            y =>if ((y == 6 and x >= 11 and x <= 23) or
            (y == 7 and x >= 4 and x <= 9) or 
            (x == 10 and y >= 10 and y <= 13) or
            (x == 11 and (y == 9 or y == 10)) or
            (x == 10 and y >= 12 and y <= 13)) {
                // No es transitable
                    null
                } else {
                    habitacionCamillas.transitables(game.at(x, y))
                }})})
        [17, 14, 11].forEach({ x =>
            self.objetos(new Cargable(image = "camilla.png", position = game.at(x, 4)))
        })
    }
}