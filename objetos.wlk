import personaje.*
class Objeto{
    const property image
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
    override method guardar() {
        game.onCollideDo(personaje, {
            personaje.obtenerObjeto(objetoInterior)
            game.removeVisual(self)
        })
    }
}