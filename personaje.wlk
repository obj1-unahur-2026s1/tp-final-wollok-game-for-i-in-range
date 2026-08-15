import pantallas.*
import juego.* 
import cordura.* 
import inventario.*
import estadisticas.* 
import mensajes.*
import sonidos.*
import direcciones.*
import eventos.*
import enemigos.*
import habitaciones.*

object personaje inherits Personaje(position = game.at(7,5), habitacionActual = dormitorio, direccion = abajo){
    const llavesLista = []
    const habitacionesDesbloqueadas = []

    override method image() = cordura.estado().imagen()

// reiniciar
    method limpiar() {
        llavesLista.clear()
        inventario.limpiar()
        cordura.reiniciar()
        carga = null
    }
// enemigos
    method recibirAtaque(){
        cordura.disminuir(20)
        direccion.retroceder(self)
    }

// movimiento
    override method caminar(dir) {     
        if (self.puedeCaminar(dir.siguiente(self))) {
            mensajeObjetoCercano.mostrar()
            estadisticas.sumarPaso()
            super(dir)
        }
    } 
// interactuar con objetos 
    method hayObjetoCerca() = self.objetoCercano() != null
    method hayPuertaCerca() = self.puertaCercana() != null
    method objetoCercano() = habitacionActual.objetos().findOrDefault({o => self.estaCerca(o)}, null)
    method puertaCercana() = habitacionActual.puertas().findOrDefault({p => self.estaCerca(p)}, null)

    method interactuarCerca() {
        const interactuables = [self.objetoCercano(), self.puertaCercana()]
        if (self.hayObjetoCerca() or self.hayPuertaCerca()) {
            const interactuable = interactuables.find({i => i != null})
            interactuable.interactuar()
        }
    }
    method estaCerca(unObjeto) {
        const diferenciaX = (position.x() - unObjeto.position().x()).abs()
        const diferenciaY = (position.y() - unObjeto.position().y()).abs()

        return (diferenciaX <= 1 and diferenciaY == 0) or (diferenciaY <= 1 and diferenciaX == 0)
    }
    
// habitaciones
    method estaDesbloqueada(unaHab) = habitacionesDesbloqueadas.contains(unaHab)

    method desbloquearHabitacion(unaHab){
        if(not self.estaDesbloqueada(unaHab)){
            registroEventos.entroHabitacion(unaHab.nombre())
            mensajeEntradaDeDiario.mostrar()
            habitacionesDesbloqueadas.add(unaHab)
        }
    }
    method reiniciarHabitacionActual(){
        inventario.limpiarItemsDeHabitacion(habitacionActual)
        self.sacarLlavesHabitacionActual()
        self.empezarEnHabitacion(habitacionActual, habitacionActual.posicionPJ())
    }
    method empezarEnHabitacion(unaHabitacion, posicion){
        habitacionActual = unaHabitacion
        position = posicion
        direccion = abajo

        self.desbloquearHabitacion(unaHabitacion)
        juego.añadirVisual(self)
    }
// objetos guardables
    method llaves() = llavesLista.size()

    method tieneLlave(unaHab) = llavesLista.any({ll => ll.habitacion() == unaHab})
    method usarLlave(unaHabitacion) {
        if(self.tieneLlave(unaHabitacion)){
            const llave = llavesLista.find({ll => ll.habitacion() == unaHabitacion})
            llavesLista.remove(llave)
            mensajeLlaveUsada.mostrar()
        }
    }
    method sacarLlavesHabitacionActual(){
        const llaves = llavesLista.filter({llave=> llave.habitacion() != habitacionActual})
        llavesLista.clear()
        llaves.forEach({llave => llavesLista.add(llave)})
    }
    method llavesLista(llave){
        llavesLista.add(llave)
    }
    method sumarLlave(llave){
        self.llavesLista(llave)
        sonidos.llave()
        mensajeLlave.mostrar()
    }
}