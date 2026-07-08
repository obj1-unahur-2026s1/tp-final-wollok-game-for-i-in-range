import juego.*

object inicio {
    method image() = "inicio.gif"
    method position() = game.at(0,0)
}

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
object popUp{
    const property image = "popUp.png"
    const property position = game.at(0,0)
    var property estasSeguro = false
}
object reglas{
    method image() = "controles.png"
    method position() = game.at(0, 0)
}
object gameOver {
    method image() = "gameOver.png"
    method position() = game.at(0,0)
}