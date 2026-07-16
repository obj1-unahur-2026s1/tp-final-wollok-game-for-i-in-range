import controles.*
import interactuables.*
import habitaciones.*
import pantallas.*
import personaje.*
import coordenadas.*
import cordura.*
import enemigos.*
import estadisticas.*
import eventos.*
import diario.*
import inventario.*

// objeto juego
object juego{
    var property juegoIniciado = false
    var ticksConfigurados = false

    method cargar(){
        game.cellSize(64)
        game.width(25)
        game.height(15)

        self.iniciar()
    }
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

        estadisticas.reiniciar()
        registroEventos.limpiar()

        juegoIniciado = false
        ticksConfigurados = false

        self.iniciar()
    }

// metodo que reinicia la habitacion actual
    method reiniciarHabitacion() {
        estadisticas.sumarReinicioHabitacion()
        
        registroEventos.reinicioHabitacion()
        
        personaje.habitacionActual().reiniciar()
        personaje.limpiarInventario()
        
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
            
        registroEventos.entroHabitacion(
            unaHabitacion.nombre()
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
//pantalla victoria
    method finalizarConVictoria() {
        self.reiniciarJuegoCompleto()
        game.addVisual(pantallaVictoria)
    }
}
object interfaz{
    method cargarUI() {
        game.addVisual(botones)
        game.addVisual(inventarioUI)
        game.addVisual(iconoLlave)
        game.addVisual(contadorVisual)
        game.addVisual(textoCoordenadas)
        game.addVisual(textoLlaves)
        game.addVisual(textoCordura)

        inventario.items().forEach({item =>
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
        game.removeVisual(inventarioUI)
        game.removeVisual(iconoLlave)
        game.removeVisual(textoLlaves)
    }
    method reiniciarUI() {
        self.descargarUI()
        self.cargarUI()
    }
}