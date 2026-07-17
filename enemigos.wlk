import cordura.*
import personaje.*
import eventos.*
import mensajes.*
import sonidos.*

class Enemigo {
    var property position
    const property imageNormal = "enemigo1.png"
    const property imageEspaldas = "enemigo2.png"
    const property habitacion
    const property eje = "vertical"
    var property subiendo = true
    var estabaCerca = false

    method image() {
        if (subiendo) {
            return imageEspaldas
        } else {
            return imageNormal
        }
    }

    method esEnemigo() = true

//agregar un movimiento o sonido cuando colisionan
    method tocar() {
        cordura.disminuir(20)
        registroEventos.fueAtacado()
        sonidos.golpe()
        mensajes.mostrar(mensajeEnemigo)
    }

    method mover() {

        const proximaPosicion = self.proximaPosicion()

        if (habitacion.esTransitable(proximaPosicion)) {
            position = proximaPosicion
        } else {
            subiendo = not subiendo
        }
    }

    method proximaPosicion() {
        if (eje == "horizontal") {
            if (subiendo) return position.right(1) else return position.left(1)
        } else {
            if (subiendo) return position.up(1) else return position.down(1)
        }
    }

    method tocaAlPersonaje() {
        const px = personaje.position().x()
        const py = personaje.position().y()
        return (px == position.x() and py == position.y()) or
               (px == position.x() + 1 and py == position.y())
    }

    method chequearColision() {
        if (habitacion == personaje.habitacionActual()) {
            const tocando = self.tocaAlPersonaje()
            if (tocando and not estabaCerca) {
                self.tocar()
            }
            estabaCerca = tocando
        } else {
            estabaCerca = false
        }
    }
}


    object enemigos {
        const listaEnemigos = []
        var property turno = 0

        method agregar(unEnemigo) {
            listaEnemigos.add(unEnemigo)
        }

        method limpiar() {
            listaEnemigos.clear()
            turno = 0
        }

        method contiene(unElemento) = listaEnemigos.contains(unElemento)

        method quitar(unEnemigo) {
            listaEnemigos.remove(unEnemigo)
            if (turno >= listaEnemigos.size()) {
                turno = 0
            }
        }

        method moverUno() {
            if (listaEnemigos.size() > 0) {

                if (turno >= listaEnemigos.size()) {
                    turno = 0
                }

                listaEnemigos.get(turno).mover()

                turno = turno + 1

                if (turno >= listaEnemigos.size()) {
                    turno = 0
                }
            }

            listaEnemigos.forEach({e => e.chequearColision()})
        }
    }