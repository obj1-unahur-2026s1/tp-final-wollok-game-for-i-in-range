import personaje.*
import juego.*
import estadisticas.*
class Direccion {
    const property opuesto

    method siguiente(entidad)
    method moverObjetoCargado(entidad)

    method caminar(entidad){
        entidad.position(self.siguiente(entidad))
        self.moverObjetoCargado(entidad)
    }
    method retroceder(entidad){
        opuesto.caminar(entidad)
    }
}
object derecha inherits Direccion(opuesto = izquierda){
    override method siguiente(entidad) = entidad.position().right(1)
    override method moverObjetoCargado(entidad){
        if(entidad.estaCargado()){
            juego.recargarVisual(entidad.carga())
            entidad.carga().actualizarPosicion(entidad.position())
        }
    }
}
object izquierda inherits Direccion(opuesto = derecha){
    override method siguiente(entidad) =  entidad.position().left(1)
    override method moverObjetoCargado(entidad){
        if(entidad.estaCargado()){
            entidad.carga().position(entidad.position().left(1))
            entidad.carga().actualizarPosicion(entidad.position().left(1))
        }
    }
}
object arriba inherits Direccion(opuesto = abajo){
    override method siguiente(entidad) = entidad.position().up(1)
    override method moverObjetoCargado(entidad){
        if (entidad.estaCargado()){
            juego.recargarVisual(entidad)
            entidad.carga().actualizarPosicion(entidad.position())
        }
    }
}
object abajo inherits Direccion(opuesto = arriba) {
    override method siguiente(entidad) =  entidad.position().down(1)
    override method moverObjetoCargado(entidad){
        if(entidad.estaCargado()){
            juego.recargarVisual(entidad.carga())
            entidad.carga().actualizarPosicion(entidad.position())
        }
    }
}
