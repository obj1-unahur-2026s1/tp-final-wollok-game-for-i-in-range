import juego.*
import personaje.*

class Mensaje {
    const property image
    var property position = game.at(0,0)
    method mostrar() {
        if(mensajes.hayMensajeEnPantalla()){ juego.sacarVisual(mensajes.mensajeActual())}
            juego.añadirVisual(self)
            game.schedule(1500, {juego.sacarVisual(self)})
    }
}
object mensajes {
    const mensajes = [mensajeLlave, mensajeObjeto, mensajePocionConsumida, mensajeEnemigo, mensajePuerta, mensajeEntradaDeDiario, mensajeObjetoCercano, mensajeLlaveUsada, mensajeNecesitoLlave]

    method hayMensajeEnPantalla() = mensajes.any({ m => game.hasVisual(m)})
    method mensajeActual() = mensajes.findOrDefault({m => game.hasVisual(m)}, null)
}
object mensajeLlave inherits Mensaje (image = "mensajeLlave.png"){}
object mensajeLlaveUsada inherits Mensaje(image = "mensajeLlaveUsada.png"){}
object mensajeObjeto inherits Mensaje (image = "mensajeObjeto.png"){}
object mensajePocionConsumida inherits Mensaje (image = "pocionConsumida.png"){}
object mensajeEnemigo inherits Mensaje (image = "mensajeDaño.png"){}
object mensajePuerta inherits Mensaje (image = "puertaDesbloqueada.png"){}
object mensajeEntradaDeDiario inherits Mensaje(image = "mensajeEntradaDiario.png"){}
object mensajeNecesitoLlave inherits Mensaje(image = "mensajePuertaCerrada.png"){}
object mensajeObjetoCercano inherits Mensaje(image = "mensajeObjetoCerca.png"){
    override method mostrar(){
        if(personaje.hayObjetoCerca() and not personaje.objetoCercano().yaInteractuo()){
            super()
        }
    }
}
class Presiona inherits Mensaje{
    var property puedeMostrarse = true
    override method mostrar(){
        puedeMostrarse = true
        game.schedule(1000, { if(puedeMostrarse) juego.añadirVisual(self)})
    }
    method sacar(){
        puedeMostrarse = false
        juego.sacarVisual(self)
    }
}
object espacio inherits Presiona(image = "espacio.png"){}
object enter inherits Presiona(image = "enter.png"){}