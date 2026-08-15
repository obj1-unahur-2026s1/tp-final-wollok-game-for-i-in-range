import juego.*
import personaje.*
import cordura.*
import eventos.*
import mensajes.*
import sonidos.*
import inventario.*
import pantallas.*

// clases generales
class Interactuable {
    var property habitacion
    var property image
    var property position = null
    var property puedeUsarse = true
    var property yaInteractuo = false

    var property esResorte = false
    var property esLlave = false


    method interactuar(){
        yaInteractuo = true
    }
    method sacarDeSala() {
        habitacion.quitarObjeto(self)
    }
}

class Cargable inherits Interactuable {
    override method interactuar() {
        if(puedeUsarse){
            super()
            position = personaje.position()
            personaje.carga(self)
        }
    }
    method actualizarPosicion(pos) {
        position = pos
    } 
}

class Guardable inherits Interactuable {
    override method interactuar() {
        if (not inventario.items().contains(self))
            inventario.agregar(self)
            super()
    }

    method usar()
}

class Contenedor inherits Interactuable{
    var property objInterior

    override method interactuar(){
        if (not inventario.items().contains(objInterior)){
            inventario.agregar(objInterior)
            self.sacarDeSala()
            super()
        }
    }
}
// clase general para el cajon de archivo 
class Mueble inherits Interactuable{
    var property otraImagen
    var property objInterior = null
    var property pantallaInt = null
    override method interactuar(){
        self.cambiarImagen()
        self.soltarObjetoInterior()
        self.iniciarPantalla()
    }
    method cambiarImagen(){
        image = otraImagen
    }
    method soltarObjetoInterior(){
        if (objInterior != null and not inventario.items().contains(objInterior)){
            habitacion.aparecerObjeto(objInterior)
        }
    }
    method iniciarPantalla(){
        if(pantallaInt != null and not game.hasVisual(pantallaInt)){
            pantallaInt.iniciar()
        } else{
            pantallaInt.quitar()
        }
    }
}
// como para agarrar cosas en 1ra persona o algo asi (por ejemplo en la mesa agarrar cualquier objeto)
class PantallaInteractiva inherits Interactuable{
    method iniciar(){
        juego.pausar()
    }
    method quitar(){
        juego.play()
    }
}

// especificas 
class PocionDeCordura inherits Guardable (image = "corduraPocion.png") {
    override method usar() {
        cordura.aumentar(50)
        registroEventos.usoPocion()
        mensajePocionConsumida.mostrar()
    }
}

class Llave inherits Interactuable (image = "llave.png", esLlave = true){
    override method interactuar() {
        personaje.sumarLlave(self)
        registroEventos.encontroLlave()

        game.removeVisual(self)
        personaje.habitacionActual().quitarObjeto(self)
    }
}

// dormitorio
class Brillo inherits Contenedor(image = "brillo.gif"){
    override method interactuar(){
        if(inventario.items().any({o => o != null and o.esResorte()})){
            const resorte = inventario.items().find({o => o.esResorte()})
            super()
            resorte.puedeUsarse(true)
            inventario.intentarUsar(inventario.obtenerIndice(resorte))
        }
    }
}
class Resorte inherits Guardable(esResorte = true){
    
    override method interactuar(){
        self.image("resorte.png")
        super()
        self.puedeUsarse(false)
    }
    override method usar(){}
}

class Marco inherits Interactuable(image = "cuadrado.png", position = game.at(12,11)){
    const ventana = new Ventana(habitacion = self.habitacion())
    override method interactuar() {
        super()
        if(game.hasVisual(ventana)){
            ventana.interactuar()
            juego.pausar()
        } else {
            game.addVisual(ventana)
        }
    }
}

class Ventana inherits Interactuable(image = "ventana2.png", position = game.at(0,0)){
    const property pocion = new PocionDeCordura(position = null, habitacion = self.habitacion())
    override method interactuar(){
        if(puedeUsarse){
            puedeUsarse = false
            inventario.agregar(pocion)
        }
        game.removeVisual(self)
        self.image("ventana.png")
        juego.play()
    }
}


// crimen 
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
object fotoEscenaVisual inherits Pantalla(image = "fotoEscenaCrimen.png"){}

// archivo
class Ronda {
    const habitacion 
    const property orden = [numUno, numDos, numTres, numCuatro]
    const property enemigoPos 
    var property siguiente = null
    var property esRondaFinal = false
    var terminada = false

    method numeroEnOrden(unNumero) = orden.get(unNumero)
    method rondaTerminada() = terminada
    method tieneSiguiente() = siguiente != null

    method ordenDePalanca(unaPalanca){
        (1..orden.size()).forEach({n => 
            if (orden.get(n-1).numero() == unaPalanca.numero()){
                unaPalanca.ordenPropio(n)
            }
        })
    }
    method asignarSiguiente(unaRonda){
        siguiente = unaRonda
    }
    method terminar(){
        terminada = true
        self.continuar()
    }
    method continuar(){
        if(not self.tieneSiguiente()){
            habitacion.verificarPuzzle()
        } else{
            siguiente.iniciar()
        }
    }
    method iniciar(){
        orden.randomize()
    }
}
class Palanca inherits Interactuable(image = "palanca1.png"){
    const property numero
    const property puzzle

    var property ronda = null
    var property ordenPropio = 0
    var activada = false

    override method image() = if (activada) "palanca2.png" else "palanca1.png"    
    method activar() { 
        activada = true 
    }
    method desactivar() { 
        activada = false 
    }
    method siguienteRonda(){
        ronda = ronda + 1
    }
    override method interactuar() {
        puzzle.activarPalanca(self)
        if(ordenPropio == habitacion.progreso()){
            self.activar()
            habitacion.verificarPalancas()
        } else{
            habitacion.reiniciarPalancas()
        }
    }
}

class CajonConNota inherits Interactuable {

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
object numUno{
    method numero() = 1
    method image() = "1.png"
    var property position = game.at(0,0)
}
object numDos{
    method numero() = 2
    method image() = "2.png"
    var property position = game.at(0,0)
}
object numTres{
    method numero() = 3
    method image() = "3.png"
    var property position = game.at(0,0)
}
object numCuatro{
    method numero() = 4
    method image() = "4.png"
    var property position = game.at(0,0)
}

class Nota inherits Interactuable (image = "notaPiso.png"){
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
        "game.addVisual(oscurecedorVisual)"
        game.addVisual(textoOrdenPalancas)
    }

    method cerrar() {
        game.removeVisual(papelDeCercaVisual)
        "game.removeVisual(oscurecedorVisual)"
        game.removeVisual(textoOrdenPalancas)
    }
}
object textoOrdenPalancas {
    var property orden = []
    method position() = game.at(11, 7)
    method text() {
        var resultado = ": "
        var primero = true
        orden.forEach({n =>
            if (primero) {
                resultado = resultado + n.toString()
                primero = false
            } else {
                resultado = resultado + ", " + n.toString()
            }
        })
        return resultado
    }
    method textColor() = "FFFFFF"
}
object papelDeCercaVisual inherits Pantalla(image = "nota.png"){}
