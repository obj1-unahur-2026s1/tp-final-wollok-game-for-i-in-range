import pantallas.*
import personaje.*
import estadisticas.*
import eventos.*
import objetivos.*

object diario {
    var property abierto = false
    var property paginaActual = 1

    method abrir() {
        self.reiniciarPagina()
        abierto = true

        game.addVisual(diarioVisual)
        game.addVisual(tituloDiario)
        game.addVisual(objetivosTexto)
        game.addVisual(estadisticasTexto)
        game.addVisual(eventosTexto)
        game.addVisual(paginaDiario)
        game.addVisual(ayudaDiario)
    }

    method cerrar() {
        abierto = false

        game.removeVisual(diarioVisual)
        game.removeVisual(tituloDiario)
        game.removeVisual(objetivosTexto)
        game.removeVisual(estadisticasTexto)
        game.removeVisual(eventosTexto)
        game.removeVisual(paginaDiario)
        game.removeVisual(ayudaDiario)
    }

    method alternar() {
        if (abierto)
            self.cerrar()
        else
            self.abrir()
    }

    method siguientePagina() {
        if (paginaActual < 3) {
            paginaActual += 1
        }
    }
    
    method paginaAnterior() {
        if (paginaActual > 1) {
            paginaActual -= 1
        }
    }
    
    method reiniciarPagina() {
        paginaActual = 1
    }
}

object diarioVisual inherits Pantalla(
    image = "diario.png"
) {}

object tituloDiario {
    var property position = game.at(8,2)
    method text() = "DIARIO DEL PACIENTE"
    method textColor() = "2A1C12"
}

object paginaDiario {
    method position() = game.at(17,1)
    
    method text() {
        return "Página " + diario.paginaActual().toString() + " / 3"
    }

    method textColor() = "2A1C12"
}

object ayudaDiario {
    method position() = game.at(13,13)
    method text() = "A ←     → D"
    method textColor() = "2A1C12"
}

object objetivosTexto {
    var property position = game.at(4,10)
    
    method text() {
        if (diario.paginaActual() == 1)
            return objetivos.texto()
        return ""
    }

    method textColor() = "2A1C12"
}

object estadisticasTexto {
    var property position = game.at(4,6)
    
    method text() {
        if (diario.paginaActual() == 2)
            return estadisticas.texto()
        return ""
    }
    
    method textColor() = "2A1C12"
}

object eventosTexto {
    var property position = game.at(15,10)
    
    method text() {
        if (diario.paginaActual() == 3)
            return registroEventos.texto()
        return ""
    }
    
    method textColor() = "2A1C12"
}