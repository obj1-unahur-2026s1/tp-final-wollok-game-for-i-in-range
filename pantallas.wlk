import juego.*
import sonidos.*
import diario.*
import mensajes.*
import habitaciones.*

class Pantalla {
    const property image
    const property position = game.at(0,0) 
}
object inicio inherits Pantalla(image = "inicio.gif"){
    method sacar(){
        if (not game.hasVisual(gameOver)){
            juego.sacarVisual(self)
            historia.narrarHistoria()
        }
    }
}
object gameOver inherits Pantalla(image = "gameOver.png"){
    method perder(){
        juego.reiniciarJuegoCompleto()
        self.mostrarGameOver()
    }
    method mostrarGameOver(){
        juego.añadirVisual(self)
        espacio.mostrar()
    }
}
object pantallaVictoria inherits Pantalla(image = "pantallaVictoria.png"){
    method finalizar() {
        juego.reiniciarJuegoCompleto()
        sonidos.victoria()
        juego.añadirVisual(self)
        espacio.mostrar()
    }
}
object oscurecedorVisual inherits Pantalla(image = "oscurecedor.png"){}
object historia {
    const documentacion = new Pantalla(image = "documentacion.png")
    const noticia4 = new Pantalla(image = "noticia4.png")
    const noticia3 = new Pantalla(image = "noticia3.png")
    const noticia2 = new Pantalla(image = "noticia2.png")
    const noticia1 = new Pantalla(image = "noticia1.png")
    
    const imagenesHistoria = [noticia1, noticia2, noticia3, noticia4, documentacion]
    var actual = 0
    var terminada = false

    method narrarHistoria(){
        if (not terminada){
            self.alternar()
        }
    }
    method alternar(){
        if (actual < imagenesHistoria.size()){
            self.añadirVisuales()
            actual += 1
        } else {
            self.sacarVisuales()
            actual += 1
            terminada = true
            juego.empezarJuego()
        }
    }
    method añadirVisuales(){
        enter.sacar()
        juego.añadirVisual(imagenesHistoria.get(actual))
        enter.mostrar()
    }
    method sacarVisuales(){
        imagenesHistoria.forEach({i => juego.sacarVisual(i)})
        enter.sacar()
    }
    method reiniciar(){ 
        actual = 0 
        terminada = false
        reglas.reiniciar()
    }
}

object ventanas{
    const ventanas = [estasSeguro, reglas, diario]

    method hayVentanaEmergente() = ventanas.any({v=> game.hasVisual(v)})
    method ventanaActual() = ventanas.findOrDefault({v => game.hasVisual(v)}, null)
}

class VentanaEmergente inherits Pantalla{
    method añadir(){
        if (ventanas.hayVentanaEmergente()){ ventanas.ventanaActual().sacar() }
        juego.añadirVisual(self)
        juego.pausar()
    }
    method sacar(){
        if(game.hasVisual(self)){
            juego.sacarVisual(self)
            juego.play()
        }
    }
    method alternar(){
        if (game.hasVisual(self)) {
            self.sacar()
        } else {
            self.añadir()
        }
    }
}
object estasSeguro inherits VentanaEmergente(image = "popUp.png"){
    method reiniciar(){
        juego.sacarVisual(self)
        juego.reiniciarJuegoCompleto()
    }
    override method alternar(){
        if (game.hasVisual(self)){
            self.reiniciar()
        } else {
            self.añadir()
        }
    }
}
object reglas inherits VentanaEmergente(image = "reglas.png"){
    var primeraAparicion = true
    method sacarEnPrimeraAparicion(){
        if(primeraAparicion){
            primeraAparicion = false
            juego.entrarAHabitacion(dormitorio, dormitorio.posicionPJ())
        }
    }
    method reiniciar(){
        primeraAparicion = true
    }
    override method sacar(){
        self.sacarEnPrimeraAparicion()
        super()
    }
}
