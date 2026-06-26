import habitaciones.*
import pantallas.*
import objetos.*

object juego{
    const imagenesHistoria = [
        new Historia(imagen="historia2")
        new Historia(imagen="historia2")
    ]
    var historiaActual = 0

    const noticia1 = new Historia(image = "noticia1.png", siguiente = noticia2)
    const noticia2 = new Historia(image = "noticia2.png", siguiente = documentacion)
    const documentacion = new Historia(image = "documentacion.ong", siguiente = null)
    var juegoIniciado = false
    var visualAct = inicio

    method iniciar() {
        game.cellSize(64)
        game.width(25)
        game.height(15)

        juego.iniciar()
        juego.narrarHistoria()
        juego.empezar()

        game.addVisualCharacter(celda)
        game.addVisual(inicio)

        configuracion.iniciarControles()

        game.start()
    } 

    method narrarHistoria(){
        if (historiaActual < imagenesHistoria.size() - 1){
            game.removeVisual(imagenesHistoria.get(historiaActual))
            historiaActual += 1
            game.addVisual(imagenesHistoria.get(historiaActual))
        }else{
            //iniciar nivel 1
        }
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

object configuracion{
    method iniciarControles(){
        keyboard.enter().onPressDo({juego.narrarHistoria()})

        keyboard.i().onPressDo({ tutorial.mostrarReglas() })
    }
}

object tutorial{
    //POS IMAGE
    method mostrarReglas(){
        if (game.hasVisual(self)) game.removeVisual(self) else game.addVisual(self)
    }
}
