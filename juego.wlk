import habitaciones.*
import pantallas.*
import objetos.*
import personaje.*

object juego{
    const documentacion = new Historia(image = "documentacion.png", siguiente = null)
    const noticia2 = new Historia(image = "noticia2.png", siguiente = documentacion)
    const noticia1 = new Historia(image = "noticia1.png", siguiente = noticia2)
    const imagenesHistoria = [noticia1, noticia2, documentacion]
    var historiaActual = 0
    var property juegoIniciado = false

    method iniciar() {
        game.addVisual(inicio)
        configuracion.iniciarControles()
    } 

    method narrarHistoria(){
        if (historiaActual < imagenesHistoria.size()){
            if (historiaActual == 0) { game.removeVisual(inicio) } 
            else { game.removeVisual(imagenesHistoria.get(historiaActual - 1)) }
            game.addVisual(imagenesHistoria.get(historiaActual))
            historiaActual += 1
        } else {
            game.removeVisual(imagenesHistoria.get(historiaActual - 1))
            juegoIniciado = true
            self.empezar()
        }
    }

    const dormitorio = new Habitacion(image = "dormitorio.png")
    
    method empezar(){
        if (juegoIniciado) {
            (2..23).forEach({ x => (2..13).forEach({ y => dormitorio.transitables(game.at(x, y)) }) })
            personaje.habitacionActual(dormitorio)
            personaje.position(game.at(6, 3))
            
            game.addVisual(dormitorio)
            game.addVisual(personaje)
            game.addVisual(textoCordura)
            game.addVisual(contadorVisual)

            game.onTick(2000, "perdidaCordura", { cordura.disminuir(1) })
            game.onTick(500, "animarContador", { contadorVisual.alternarAnimacion() })
        }
    }
}

object configuracion{
    method iniciarControles(){
        keyboard.enter().onPressDo({ juego.narrarHistoria() })
        keyboard.right().onPressDo({ personaje.caminarDerecha() })
        keyboard.left().onPressDo({ personaje.caminarIzquierda() })
        keyboard.up().onPressDo({ personaje.caminarArriba() })
        keyboard.down().onPressDo({ personaje.caminarAbajo() })
    }
}