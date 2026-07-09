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
        if(historiaActual == 0) game.removeVisual(inicio)
        if (historiaActual < imagenesHistoria.size()){
            game.addVisual(imagenesHistoria.get(historiaActual))
            historiaActual += 1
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
object botones {
    const property image = "botones.png"
    method position() = game.at(20, 13)
}
object inventario {
    const property image = "inventario.png"
    method position() = game.at(0, 0)

    method posicionRanura(numero) {
        if (numero == 1) return game.at(1, 3)
        if (numero == 2) return game.at(1, 2)
        return game.at(1, 0)
    }
}
object inicio inherits Pantalla(image = "inicio.gif"){}
object popUp inherits Pantalla(image = "popUp.png"){}
object reglas inherits Pantalla(image = "controles.png"){}
object gameOver inherits Pantalla(image = "gameOver.png"){}