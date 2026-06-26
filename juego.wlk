import habitaciones.*
import pantallas.*
import objetos.*

object juego{
    const noticia1 = new Historia(image = "noticia1.png", siguiente = noticia2)
    const noticia2 = new Historia(image = "noticia2.png", siguiente = documentacion)
    const documentacion = new Historia(image = "documentacion.ong", siguiente = null)
    var juegoIniciado = false
    var visualAct = inicio

    method iniciar() {
        game.addVisual(inicio)
    } 
    method narrarHistoria(){
        if (not juegoIniciado)
            keyboard.enter().onPressDo({
                game.removeVisual(visualAct)
                game.addVisual(noticia1)
                noticia1.siguientePantalla()
            })
            //esto esta mal hecho xd
    }
    const resorte = new Guardable(image = "resorte.png", position = null)
    const dormitorio = new Habitacion(image = "dormitorio.png")
    const silla = new Movible(image = "silla.png", position = game.at(2,2))
    const brillo = new Contenedor(image = "brillo.png", position = game.at(13,1), objetoInterior = resorte)
    method empezar(){
        if (juegoIniciado)
            game.addVisual(dormitorio)
            game.addVisual(silla)
            game.addVisual(brillo)
    }
}