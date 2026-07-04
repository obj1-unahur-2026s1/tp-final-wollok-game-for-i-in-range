class Historia {
    const property image
    const property position = game.at(0,0) 
    const siguiente
    method siguientePantalla(){
        game.removeVisual(self)
        game.addVisual(siguiente)
    }
}

object inicio {
    method image() = "inicio.png"
    method position() = game.at(0,0)
}

class Boton{
    const property image 
}

object gameOver {
    method image() = "gameOver.png"
    method position() = game.at(0,0)
}