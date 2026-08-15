import pantallas.*
import personaje.*
import estadisticas.*
import eventos.*
import objetivos.*
import sonidos.*
import juego.*

object diario inherits VentanaEmergente(image = "diarioPaciente.png"){
    var property actual = 0
    const paginas = [pag1, pag2]

    method paginaActual() = paginas.get(actual)

    override method añadir(){
        super()
        sonidos.diario()
        self.reiniciarPaginas()
        self.paginaActual().abrir()
        juego.añadirVisual(paginasDiario)
    }
    override method sacar() {
        super()
        self.reiniciarPaginas()
        paginas.forEach({p => juego.sacarVisual(p)})
    }

    method siguientePagina() {
        if(game.hasVisual(self)){
            self.paginaActual().abrirSiguiente()
            actual = (paginas.size() - 1).min(actual + 1)
        }
    }
    method paginaAnterior() {
        if(game.hasVisual(self)){
            self.paginaActual().abrirAnterior()
            actual = 0.max(actual - 1)
        }
    }
    
    method reiniciarPaginas() {
        actual = 0
    }
}
class Pagina inherits VentanaEmergente{
    const siguiente = null
    const anterior = null
    const imagenRayon
    const tachado = new Pantalla(image = imagenRayon)
    var property objetivosCompletos = false

    method tieneSiguiente() = siguiente != null
    method tieneAnterior() = anterior != null
    
    method abrir(){
        juego.añadirVisual(self)
        self.tacharObjetivos()
    }
    method cerrar(){
        juego.sacarVisual(self)
        juego.sacarVisual(tachado)
    }
    method tacharObjetivos(){
        if(objetivosCompletos){
            juego.añadirVisual(tachado)
        }
    }
    method abrirSiguiente(){
        if(self.tieneSiguiente()){
            self.cerrar()
            siguiente.abrir()
            sonidos.diario()
        }
    }
    method abrirAnterior(){
        if(self.tieneAnterior()){
            self.cerrar()
            anterior.abrir()
            sonidos.diario()
        }
    }
}
//esto no se si pueden ser constantes en el objeto diario 
object pag1 inherits Pagina(image = "pag1.png", siguiente = pag2, imagenRayon = "rayon1.png"){}
object pag2 inherits Pagina(image = "pag2.png", anterior = pag1, imagenRayon = "rayon2.png") {}
object pag3 inherits Pagina(image = "pag3.png", anterior = pag2, imagenRayon = "rayon3.png") {}
object pag4 inherits Pagina(image = "pag4.png", anterior = pag3, imagenRayon = "rayon4.png") {}
object pag5 inherits Pagina(image = estadisticasTexto, anterior = pag2, imagenRayon = "cuadrado.png"){}

// sin modificar
object paginasDiario {
    method position() = game.at(16,1)
    
    method text() {
        return "Página " + diario.paginaActual().toString() + " / 3"
    }

    method textColor() = "2A1C12"
}

object estadisticasTexto {
    var property position = game.at(6,6)
    
    method text() {
        if (diario.paginaActual() == 2)
            return estadisticas.texto()
        return ""
    }
    
    method textColor() = "2A1C12"
}

object eventosTexto {
    var property position = game.at(16,10)
    
    method text() {
        if (diario.paginaActual() == 3)
            return registroEventos.texto()
        return ""
    }
    
    method textColor() = "2A1C12"
}