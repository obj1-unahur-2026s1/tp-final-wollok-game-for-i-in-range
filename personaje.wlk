import habitaciones.*
object personaje {
    var property position = game.at(1,1)
    const property inventario = []
    var habitacionActual = pasillo
    var cordura = 100
    
    method image() = if(cordura < 70) "medio.png" else if(cordura < 20) "loco.png" else "normal.png"
    
    method puedeCaminar(direccion) = habitacionActual.esTransitable(direccion.celda())
    method caminarDerecha() {
        self.position()
    } 
    method obtenerObjeto(unObjeto) {
        inventario.add(unObjeto)
    }
}
object celda{
    method text() = position.x().toString() + "," + position.y().toString()
    var property position = game.at(3,4)
    method image() = "celda.jpg"
}