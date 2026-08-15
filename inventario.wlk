import iu.*
import personaje.*
import pantallas.*
import juego.*
import mensajes.*
import sonidos.*

object inventario {
    const property items = []
    const maxCantidad = 3

    method position() = game.at(0, 0)
    method posicionRanura(numero)= game.at(23, 4 - numero)
    method obtener(indice) = if (indice < items.size() and not items.isEmpty()) items.get(indice) else null
    method obtenerIndice(unItem) = (0..items.size() - 1).findOrDefault({i => self.obtener(i) == unItem}, - 1)

// añadir items
    method agregar(unItem){
        self.sumarItem(unItem)
        self.sumarLlave(unItem)
    }
    method sumarLlave(unItem){
        if(unItem.esLlave()){
            personaje.sumarLlave(unItem)
        }
    }
    method sumarItem(unItem){
        if(not unItem.esLlave()){
            self.añadirItem(unItem)
            mensajeObjeto.mostrar()
            sonidos.objetoEncontrado()
        }
    }
    method añadirItem(item) {
        if (items.size() < maxCantidad) {
            items.add(item)
            item.sacarDeSala()
            self.actualizarPosicion(item, items.size())
            juego.recargarVisual(item)
        }
    }
// cargar y descargar
    method cargarItems(){
        items.forEach({item =>
            if (item != null) {
                juego.añadirVisual(item)
            }
        })
    }
    method descargarItems(){
        items.forEach({
            item =>
            if (item != null){
                juego.sacarVisual(item)
            }
        })
    }

//items posiciones
    method actualizarPosiciones() {
        (0..items.size() - 1).forEach({i => if(not items.isEmpty()) self.actualizarPosicion(self.obtener(i), i + 1)})
    }

    method actualizarPosicion(unItem, indice) {
        juego.añadirVisual(unItem)
        unItem.position(self.posicionRanura(indice))
    }

    method intentarUsar(indice) {
        const item = self.obtener(indice)
        if (item != null and item.puedeUsarse()) {
            items.remove(item)
            juego.sacarVisual(item)
            self.actualizarPosiciones()
            item.usar()
        }
    }
    
// limpiar items
    method limpiar() {items.clear()}

    method limpiarItemsDeHabitacion(unaHabitacion){
        const i = items.filter({i=> i.habitacion() != unaHabitacion})
        items.clear()
        i.forEach({i=> self.añadirItem(i)})
    }

}