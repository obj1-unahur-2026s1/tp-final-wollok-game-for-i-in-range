import personaje.*
import juego.*

class Pantalla {
    const property image
    const property position = game.at(0,0) 
}
object historia {
    const documentacion = new Pantalla(image = "documentacion.png")
    const noticia2 = new Pantalla(image = "noticia2.png")
    const noticia1 = new Pantalla(image = "noticia1.png")

    const imagenesHistoria = [noticia1, noticia2, documentacion]
    var historiaActual = 0

    method narrarHistoria(){
        if (historiaActual < imagenesHistoria.size()){
            game.removeVisual(pressEnter)

            game.addVisual(imagenesHistoria.get(historiaActual))
            historiaActual += 1
            game.addVisual(pressEnter)
        } else {
            imagenesHistoria.forEach({i => game.removeVisual(i)})
            juego.juegoIniciado(true)
            juego.empezar()
        }
    }
    method reiniciar(){
        historiaActual = 0
    }
}
object inicio inherits Pantalla(image = "inicio.gif"){}
object popUp inherits Pantalla(image = "popUp.png"){
    var property estasSeguro = false
}
object reglas inherits Pantalla(image = "controles.png"){}
object gameOver inherits Pantalla(image = "gameOver.png"){
    method perder(){
        juego.reiniciarJuegoCompleto()
        self.mostrarGameOver()
    }
    method mostrarGameOver(){
        game.removeVisual(personaje)
        game.addVisual(self)
        game.schedule(1500, {game.addVisual(pressSpace)})
    }
}
object pressSpace inherits Pantalla(image = "pressSpace.png", position = game.at(9,0)){}
object pressEnter inherits Pantalla(image = "pressEnter.png", position = game.at(9,0)){}
object pantallaVictoria inherits Pantalla(image = "pantallaVictoria.png"){}
object papelDeCercaVisual inherits Pantalla(image = "nota.png"){}
object oscurecedorVisual inherits Pantalla(image = "oscurecedor.png"){}
object fotoEscenaVisual inherits Pantalla(image = "fotoEscenaCrimen.png"){}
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