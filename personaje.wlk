import cordura.*

object personaje {
    var property position = game.at(6,3)
    const property inventario = []
    var property habitacionActual = null
    var property carga = null

    method image() = self.estadoActual().imagePersonaje()
    method puedeCaminar(proximaPosicion) {
        return habitacionActual != null and habitacionActual.esTransitable(proximaPosicion)
    }
    method estaCargando() = carga != null
    method limpiar() {
        inventario.clear()
        carga = null
    }
    
    method obtenerObjeto(unObjecto){inventario.add(unObjecto)}

    method estadoActual() {
        if (cordura.nivel() < 20) return estadoLoco
        else if (cordura.nivel() < 70) return estadoMedio
        else return estadoSano
    }
    
    method caminarDerecha() { 
        if (self.puedeCaminar(position.right(1))) {
            position = position.right(1)
            self.actualizarPosicionCarga()
        }
    } 
    method caminarIzquierda() {
        if (self.puedeCaminar(position.left(1))) {
            position = position.left(1)
            self.actualizarPosicionCarga()
        }
    }
    method caminarArriba() {
        if (self.puedeCaminar(position.up(1))) { 
            position = position.up(1) 
            self.actualizarPosicionCarga()
        }
    }
    method caminarAbajo() {
        if (self.puedeCaminar(position.down(1))) {
            position = position.down(1) 
            self.actualizarPosicionCarga()
        }
    }
    
    method actualizarPosicionCarga() {
        if (self.estaCargando()) {
            carga.position(position)
        }
    } 
}
