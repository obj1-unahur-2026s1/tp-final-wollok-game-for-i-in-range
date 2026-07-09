import cordura.*
import personaje.*

class Enemigo {
    var property position
    const property imageNormal
    const property imageEspaldas
    const property habitacion
    var property subiendo = true

    method image() {
        if (subiendo) {
            return imageEspaldas
        } else {
            return imageNormal
        }
    }

    method esEnemigo() = true

    method tocar() {
        cordura.disminuir(20)
    }

    method mover() {

        const proximaPosicion = if (subiendo) position.up(1) else position.down(1)

        if (habitacion.esTransitable(proximaPosicion)) {
            position = proximaPosicion
        } else {
            subiendo = not subiendo
        }
    }
}


    object enemigos {

        const enemigos = []
        var property turno = 0

        method agregar(unEnemigo) {
            enemigos.add(unEnemigo)
        }

        method limpiar() {
            enemigos.clear()
            turno = 0
        }

        method contiene(unElemento) = enemigos.contains(unElemento)

        method moverUno() {
            if (enemigos.size() > 0) {

                enemigos.get(turno).mover()

                turno = turno + 1

                if (turno >= enemigos.size()) {
                    turno = 0
                }
            }
        }
    }