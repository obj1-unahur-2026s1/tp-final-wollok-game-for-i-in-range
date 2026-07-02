import personaje.*

class Objeto{
    var property image
    var property position 
}

class Movible inherits Objeto{
    method mover(){
        game.onCollideDo(personaje, {position = game.at(personaje.position() + 1, personaje.position() + 1)})
    }
}

class Guardable inherits Objeto {
    method guardar(){
        game.onCollideDo(personaje, {
            personaje.obtenerObjeto(self)
            game.removeVisual(self)
        })
    }
}

class Contenedor inherits Guardable{
    var objetoInterior
    var estadoBrillo = true

    method titilar() {
        estadoBrillo = !estadoBrillo
        image = if (estadoBrillo) "brillo.png" else "brillo2.png"
    }

    override method guardar() {
        game.onCollideDo(personaje, {
            personaje.obtenerObjeto(objetoInterior)
            game.removeVisual(self)
        })
    }
}