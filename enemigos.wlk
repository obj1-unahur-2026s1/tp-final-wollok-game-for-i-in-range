import direcciones.*
import personaje.*
import eventos.*
import sonidos.*
import cordura.*
import juego.*
class Personaje {
    var property position
    var property habitacionActual 
    var property direccion 
    var property carga = null

    method estaCargado() = carga != null
    method puedeCaminar(proximaPosicion) = not juego.estaEnPausa() and habitacionActual.esTransitable(proximaPosicion)

    method image() 
    method caminar(dir){
        self.colisionar()
        dir.caminar(self)
        direccion = dir
    }
    method colisionar(){
    }
}
object personajes{
    const property lista = [personaje]

    method añadir(unPersonaje){
        lista.add(unPersonaje)
    }

}
class Enemigo inherits Personaje{
    const nombre
    const ancho
    const alto
    const espacio = []
    
    override method image() = nombre + "-" + direccion.toString() + ".png"
    method esEnemigo() = true
    method colisionan(entidad) = espacio.any({pos => pos == entidad.position()})

    method iniciar(){
        carga = null
        personajes.añadir(self)
        self.iniciarEspacio()
        self.añadirVisual()
    }
    method añadirVisual(){
        juego.añadirVisual(self)
    }
    method mover() {
        if(self.puedeCaminar(direccion.siguiente(self))){
            self.caminar(direccion)
            self.actualizarEspacio()
        } else{
            direccion = direccion.opuesto()
        }
    }
    method actualizarEspacio(){
        espacio.clear()
        self.iniciarEspacio()
    }

    //la idea es que si el personaje colisiona con cualquier celda q ocupa el enemigo reciba ataque tmb para meter enemigos q no se muevan ponele
    method iniciarEspacio() {
        (position.x().. position.x() + ancho - 1).forEach({x => (position.y().. position.y() + alto - 1).forEach({y => espacio.add(game.at(x,y))})})
    }
    method colisionarConPersonaje(){
        if(self.colisionan(personaje)){
            personaje.recibirAtaque()
            registroEventos.fueAtacado()
            sonidos.golpe()
        }
    }
}
class EnemigoEstatico inherits Enemigo(direccion = abajo){
    override method puedeCaminar(proxPos) = false
    override method mover() {}
}

class EnemigoSegunCordura inherits EnemigoEstatico{
    var nivelNecesario
    override method añadirVisual(){
        if(cordura.nivel() < nivelNecesario){
            super()
        }
    }
}