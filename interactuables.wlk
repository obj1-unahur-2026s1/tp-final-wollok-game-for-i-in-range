import habitaciones.*
import juego.*
import personaje.*
import pantallas.*
import cordura.*
import eventos.*
import narrador.*
import objetivos.*
import mensajes.*
import sonidos.*

class Interactuable {
    var property image
    var property position
    var property puedeUsarse = true
    var property esResorte = false

    method interactuar()
}

class Puerta inherits Interactuable (image = "cuadrado.png"){
    const property habitacion
    var property otraPuerta = null
    
// cambiar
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

class PuertaJefe inherits Puerta {
    const property habitacionConLlaves

    method llavesRequeridas() = habitacionConLlaves.llavesNecesarias() - 1

    override method interactuar() {
        if (personaje.llaves() >= self.llavesRequeridas()) {
            super()
        } else {
            game.say(personaje, "Necesito " + self.llavesRequeridas() + " llaves para entrar aca")
        }
    }
}

class Cargable inherits Interactuable {
    override method interactuar() {
        position = personaje.position()
        personaje.carga(self)
    }
}

class Guardable inherits Interactuable {
    var property ranura = null
    
    method guardarEnRanura(unaRanura) { ranura = unaRanura }
    method sacarDeInventario() { ranura = null }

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

    method usar() {}
}

class PocionDeCordura inherits Guardable (image = "pocionDeCordura.png") {
    override method interactuar() {
        super()
        sonidos.pocionEncontrada()
        mensajes.mostrar(mensajePocionEncontrada)
    }

    override method usar() {
        cordura.aumentar(100)
        registroEventos.usoPocion()
        mensajes.mostrar(mensajePocionConsumida)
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

class Palanca inherits Interactuable (image = "interruptor.png"){

    const property numero
    const property puzzle
    var activada = false

    override method image() = if (activada) "interruptorActivado.png" else "interruptor.png"

    method text() = numero.toString()
    method textColor() = "FFFFFF"

    method activar() { activada = true }
    method desactivar() { activada = false }

    override method interactuar() {
        puzzle.activarPalanca(self)
    }
}

class Nota inherits Interactuable (image = "papel.png"){
    var property orden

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

class FotoEscena inherits Interactuable (image = "foto.png"){
    const property marcas = []

    override method interactuar() {
        if (game.hasVisual(fotoEscenaVisual)) {
            self.cerrar()
        } else {
            self.abrir()
        }
    }

    method abrir() {
        game.addVisual(oscurecedorVisual)
        game.addVisual(fotoEscenaVisual)
        marcas.forEach({ m => game.addVisual(m) })
    }

    method cerrar() {
        game.removeVisual(oscurecedorVisual)
        game.removeVisual(fotoEscenaVisual)
        marcas.forEach({ m => game.removeVisual(m) })
    }
}

class Llave inherits Interactuable (image = "llave.png"){
    override method interactuar() {
        personaje.sumarLlave()
        registroEventos.encontroLlave()
        
        sonidos.llave()
        mensajes.mostrar(mensajeLlave)

        game.removeVisual(self)
        personaje.habitacionActual().quitarObjeto(self)
    }
}

class SalidaFinal inherits Interactuable {
    const property llavesNecesarias

    override method interactuar() {
        if (personaje.llaves() >= llavesNecesarias) {
            juego.finalizarConVictoria()
        } else {
            const faltantes = llavesNecesarias - personaje.llaves()
            game.say(personaje, "Me faltan " + faltantes + " llaves para escapar")
        }
    }
}

object brillo inherits Llave(image = "brillo.gif", position = game.at(13,1)){
    override method interactuar(){
        if(personaje.inventario().any({o => o != null and o.esResorte()})){
            const resorte = personaje.inventario().find({o => o.esResorte()})
            super()
            objetivos.completarTaller()
            registroEventos.completoTaller()
            resorte.puedeUsarse(true)
            personaje.usarRanura(resorte.ranura())
        }
    }
}
class Resorte inherits Guardable(esResorte = true){
    
    override method interactuar(){
        self.image("resorte.png")
        super()
        self.puedeUsarse(false)
    }
}

class Marco inherits Interactuable(image = "cuadrado.png", position = game.at(12,11)){
    const ventana = new Ventana()
    override method interactuar() {
        if(game.hasVisual(ventana)){
            ventana.interactuar()
        } else {
            game.addVisual(ventana)
        }
    }
}

class Ventana inherits Interactuable(image = "ventana2.png", position = game.at(0,0)){
    const property pocion = new PocionDeCordura(image = "pocionDeCordura.png", position = null)
    override method interactuar(){
        if(puedeUsarse){
            puedeUsarse = false
            personaje.obtenerObjeto(pocion)
            mensajes.mostrar(mensajePocionEncontrada)
        }
        game.removeVisual(self)
        self.image("ventana.png")
    }
}