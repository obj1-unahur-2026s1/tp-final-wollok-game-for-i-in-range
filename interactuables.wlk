import habitaciones.*
import juego.*
import personaje.*
import pantallas.*
import cordura.*

class Interactuable {
    var property position
    method interactuar()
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


class PuertaBloqueada inherits Puerta {

    const property habitacionQueDesbloquea

    override method interactuar() {
        if (habitacionQueDesbloquea.puzzleResuelto()) {
            super()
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

    var property image
    var property ranura = null
    var property puedeUsarse = true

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
class PocionDeCordura inherits Guardable {

    override method usar() {
        cordura.aumentar(100)
    }
}


class CargableRevelador inherits Cargable {

    var property notaEscondida
    var yaRevelada = false

    override method interactuar() {
        if (not yaRevelada) {
            yaRevelada = true
            notaEscondida.position(position)
            personaje.habitacionActual().objetos(notaEscondida)
            personaje.habitacionActual().registrarNota(notaEscondida)
            game.addVisual(notaEscondida)
            personaje.habitacionActual().quitarObjeto(self)
            game.removeVisual(self)
        }
    }
}


class Palanca inherits Interactuable {

    const property numero
    const property puzzle
    var activada = false

    method image() {
        if (activada) return "interruptorActivado.png"
        else return "interruptor.png"
    }

    override method interactuar() {
        puzzle.activarPalanca(self)
    }

    method activar() { activada = true }

    method desactivar() { activada = false }
}


class Nota inherits Interactuable {

    var property orden

    method image() = "papel.png"

    override method interactuar() {
        if (game.hasVisual(papelDeCercaVisual)) {
            self.cerrar()
        } else {
            self.abrir()
        }
    }

    method abrir() {
        textoOrdenPalancas.orden(orden)
        game.addVisual(papelDeCercaVisual)
        game.addVisual(oscurecedorVisual)
        game.addVisual(textoOrdenPalancas)
    }

    method cerrar() {
        game.removeVisual(papelDeCercaVisual)
        game.removeVisual(oscurecedorVisual)
        game.removeVisual(textoOrdenPalancas)
    }
}


class Llave inherits Interactuable {

    const property image

    override method interactuar() {
        personaje.sumarLlave()
        game.removeVisual(self)
        personaje.habitacionActual().quitarObjeto(self)
    }
}


class SalidaFinal inherits Interactuable {

    const property image
    const property llavesNecesarias

    override method interactuar() {
        if (personaje.llaves() >= llavesNecesarias) {
            juego.finalizarConVictoria()
        }
    }
}

object brillo inherits Llave(image = "brillo.gif", position = game.at(13,1)){
    override method interactuar(){
        if(personaje.inventario().any({o => o != null and o.esResorte()})){
            const resorte = personaje.inventario().find({o => o.esResorte()})
            super()
            resorte.puedeUsarse(true)
            personaje.usarRanura(resorte.ranura())
        }
    }
}
class Resorte inherits Guardable{
    const property esResorte = true
    
    override method interactuar(){
        self.image("resorte.png")
        super()
        self.puedeUsarse(false)
    }
}
