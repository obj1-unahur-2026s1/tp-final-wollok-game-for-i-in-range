import pantallas.*
import personaje.*
import estadisticas.*
object cordura {
    const estadoLoco = new Estado(nombre = "loco", min = 0, max = 20)
    const estadoSano = new Estado(nombre = "normal", min = 70, max = 100)
    const estadoMedio = new Estado(nombre = "medio", min = 20, max = 70)

    const estados = [estadoLoco, estadoMedio, estadoSano]
    var property nivel = 35

    method estado() = estados.findOrDefault({e => e.activo()}, estadoSano)

    method verificar(){
        if (nivel == 0){
            gameOver.perder()
        }
    }
    method disminuir(cantidad) {
        nivel = 0.max(nivel - cantidad)
        estadisticas.consumirCordura(cantidad)
        self.verificar()
    }
    method aumentar(cantidad) {
        nivel = 100.min(nivel + cantidad)
    }
    method reiniciar() {
        nivel = 100
    }
}
// Estados de cordura del personaje (junto a las caritas)
class Estado {
    const nombre 
    const min
    const max
    
    method direccion() = personaje.direccion().toString()
    method imagen() = nombre + "-" + self.direccion() + ".png"
    method imagenVisual() = nombre + ".gif"
    method activo() = cordura.nivel().between(min, max)
}