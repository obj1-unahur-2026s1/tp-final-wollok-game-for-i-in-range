import cordura.*
import estadisticas.*
import mensajes.*

object personaje {
    var property position = game.at(6,3)
    var property ranura1 = null
    var property ranura2 = null
    var property ranura3 = null
    var property habitacionActual = null
    var property carga = null
    var property llaves = 0

    method image() = self.estadoActual().imagePersonaje()
    method puedeCaminar(proximaPosicion) {
        return habitacionActual != null and habitacionActual.esTransitable(proximaPosicion)
    }
    method estaCargando() = carga != null
    method limpiar() {
        ranura1 = null
        ranura2 = null
        ranura3 = null
        carga = null
        llaves = 0
        cordura.nivel(100)
    }

    method limpiarInventario() {
        ranura1 = null
        ranura2 = null
        ranura3 = null
        carga = null
    }

    method inventario() = [ranura1, ranura2, ranura3]
// ranura new class 
    method obtenerObjeto(unObjeto) {
        if (ranura1 == null) {
            ranura1 = unObjeto
            unObjeto.guardarEnRanura(1)
            self.traerAlFrente(unObjeto)
            self.sacarDeSala(unObjeto)
        } else if (ranura2 == null) {
            ranura2 = unObjeto
            unObjeto.guardarEnRanura(2)
            self.traerAlFrente(unObjeto)
            self.sacarDeSala(unObjeto)
        } else if (ranura3 == null) {
            ranura3 = unObjeto
            unObjeto.guardarEnRanura(3)
            self.traerAlFrente(unObjeto)
            self.sacarDeSala(unObjeto)
        }
    }

    method sacarDeSala(unObjeto) {
        if (habitacionActual != null) {
            habitacionActual.quitarObjeto(unObjeto)
        }
    }

    method traerAlFrente(unObjeto) {
        game.removeVisual(unObjeto)
        game.addVisual(unObjeto)
    }

    method usarRanura(numero) {
        const item = self.itemEnRanura(numero)
        if (item != null and item.puedeUsarse()) {
            item.usar()
            item.sacarDeInventario()
            game.removeVisual(item)
            self.vaciarRanura(numero)
        }
    }

    method itemEnRanura(numero) {
        if (numero == 1) return ranura1
        if (numero == 2) return ranura2
        return ranura3
    }

    method vaciarRanura(numero) {
        if (numero == 1) ranura1 = null
        else if (numero == 2) ranura2 = null
        else ranura3 = null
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
