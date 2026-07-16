import pantallas.*
import cordura.*
import estadisticas.*
import mensajes.*
import inventario.*

object personaje {
    var property position = game.at(6,3)
    var property habitacionActual = null
    var property carga = null
    var property llaves = 0

    method image() = self.estadoActual().imagePersonaje()
    method puedeCaminar(proximaPosicion) {
        return habitacionActual != null and habitacionActual.esTransitable(proximaPosicion)
    }
    method estaCargando() = carga != null
    method limpiar() {
        inventario.limpiar()
        carga = null
        llaves = 0
        cordura.nivel(100)
    }
    
    method estadoActual() {
        if (cordura.nivel() < 20) return estadoLoco
        else if (cordura.nivel() < 70) return estadoMedio
        else return estadoSano
    }
    
    method caminarDerecha() { 
        if (self.puedeCaminar(position.right(1))) {
            position = position.right(1)
            self.actualizarPosicionCarga()
            estadisticas.sumarPaso()
            mensajes.ocultar()
        }
    } 
    method caminarIzquierda() {
        if (self.puedeCaminar(position.left(1))) {
            position = position.left(1)
            self.actualizarPosicionCarga()
            estadisticas.sumarPaso()
            mensajes.ocultar()
        }
    }
    method caminarArriba() {
        if (self.puedeCaminar(position.up(1))) { 
            position = position.up(1) 
            self.actualizarPosicionCarga()
            estadisticas.sumarPaso()
            mensajes.ocultar()
        }
    }
    method caminarAbajo() {
        if (self.puedeCaminar(position.down(1))) {
            position = position.down(1) 
            self.actualizarPosicionCarga()
            estadisticas.sumarPaso()
            mensajes.ocultar()
        }
    }
    
    method actualizarPosicionCarga() {
        if (self.estaCargando()) {
            carga.position(position)
        }
    } 

    method sumarLlave(){
        llaves +=1
    }

        method interactuarCerca() {
        if (habitacionActual != null) {
            const objetos = habitacionActual.objetos()
            const puertas = habitacionActual.puertas()

            const interactuable = objetos.findOrElse(
                { o => self.estaCerca(o) },
                { puertas.findOrDefault({ p => self.estaCerca(p) }, null) }
            )

            if (interactuable != null) {
                interactuable.interactuar()
            }
        }
    }

    method estaCerca(unObjeto) {
        const diferenciaX = (position.x() - unObjeto.position().x()).abs()
        const diferenciaY = (position.y() - unObjeto.position().y()).abs()

        return (diferenciaX <= 1 and diferenciaY == 0) or (diferenciaY <= 1 and diferenciaX == 0)
    }

}