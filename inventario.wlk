import iu.*
import personaje.*
import pantallas.*

object inventario {
    const property items = []
    const maxCantidad = 3

    method agregar(unItem) {
        if (items.size() < maxCantidad) {
            items.add(unItem)
            game.removeVisual(unItem)
            game.addVisual(unItem)
            self.sacarDeSala(unItem)
            self.actualizarPosicion(unItem, items.size())
        }
    }

    method actualizarPosiciones() {
        (0..items.size() - 1).forEach({i => if(not items.isEmpty())self.actualizarPosicion(self.obtener(i), i + 1)})
    }

    method actualizarPosicion(unItem, indice) {
        unItem.position(inventarioUI.posicionRanura(indice))
    }

    method obtener(indice) {
        if (indice < items.size()) {
            return items.get(indice)
        }
        return null
    }

    method intentarUsar(indice) {
        const item = self.obtener(indice)
        if (item != null and item.puedeUsarse()) {
            items.remove(item)
            game.removeVisual(item)
            self.actualizarPosiciones()
            item.usar()
        }
    }

    method sacarDeSala(unItem) {
        if (personaje.habitacionActual() != null) {
            personaje.habitacionActual().quitarObjeto(unItem)
        }
    }

    method obtenerIndice(unItem) {
        return (0..items.size() - 1).findOrDefault({i => self.obtener(i) == unItem}, - 1)
    }

    method limpiar() {items.clear()}
}