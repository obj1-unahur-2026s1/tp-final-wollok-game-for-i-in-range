import controles.*
import interactuables.*
import habitaciones.*
import pantallas.*
import personaje.*
import coordenadas.*
import cordura.*
import enemigos.*

// objeto juego
object juego{

    var property juegoIniciado = false
    var ticksConfigurados = false

    method iniciar() {
        game.addVisual(inicio)
        habitaciones.inicializar()
        controles.iniciarControles()
    }


    method empezar(){

        if (juegoIniciado) {

            habitaciones.cargar(dormitorio, game.at(7,5))

            interfaz.cargarUI()

            if (not ticksConfigurados) {
                ticksConfigurados = true

                game.onTick(2000, "cordura", {
                    cordura.disminuir(1)
                })

                game.onTick(200, "enemigos", {
                    enemigos.moverUno()
                })
            }
        }
    }

// metodo que reinicia el juego completo
    method reiniciarJuegoCompleto() {

        game.clear()

        habitaciones.limpiar()

        personaje.limpiar()

        cordura.reiniciar()

        historia.reiniciar()

        juegoIniciado = false
        ticksConfigurados = false

        self.iniciar()

    }



// metodo que reinicia la habitacion actual
    method reiniciarHabitacion() {

        personaje.habitacionActual().reiniciar()

        personaje.limpiar()

        self.cambiarHabitacion(
            personaje.habitacionActual(),
            personaje.habitacionActual().posicionPJ()
        )

    }


    method cambiarHabitacion(unaHabitacion, posicion){

        self.descargarHabitacionActual()

        habitaciones.cargar(
            unaHabitacion,
            posicion
        )

        interfaz.reiniciarUI()

    }



    method descargarHabitacionActual() {

        game.removeVisual(personaje.habitacionActual())

        game.removeVisual(personaje)


        personaje.habitacionActual().puertas().forEach({p =>
            game.removeVisual(p)
        })


        personaje.habitacionActual().objetos().forEach({o =>
            game.removeVisual(o)
        })

        personaje.habitacionActual().enemigosHab().forEach({e => game.removeVisual(e)})

    }



// metodo que vuelve al menu
    method volverAlInicio() {

        self.reiniciarJuegoCompleto()

    }

    method finalizarConVictoria() {
        game.removeVisual(personaje)
        game.addVisual(pantallaVictoria)

        juegoIniciado = false
        ticksConfigurados = false
    }
}
object interfaz{

    method cargarUI() {

        game.addVisual(textoCordura)
        game.addVisual(contadorVisual)
        game.addVisual(textoCoordenadas)
        game.addVisual(botones)
        game.addVisual(inventario)
        game.addVisual(iconoLlave)
        game.addVisual(textoLlaves)

        personaje.inventario().forEach({item =>
            if (item != null) {
                game.removeVisual(item)
                game.addVisual(item)
            }
        })

    }

    method descargarUI() {

        game.removeVisual(textoCordura)
        game.removeVisual(contadorVisual)
        game.removeVisual(textoCoordenadas)
        game.removeVisual(botones)
        game.removeVisual(inventario)
        game.removeVisual(iconoLlave)
        game.removeVisual(textoLlaves)

    }


    method reiniciarUI() {

        self.descargarUI()
        self.cargarUI()

    }
}