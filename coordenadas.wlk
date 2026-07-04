import personaje.*
import wollok.game.*

// texto visual de coordenadas
object textoCoordenadas {
    var property position = game.at(1, 14)
    method text() = "POS: X=" + personaje.position().x() + " Y=" + personaje.position().y()
    method textColor() = "FFFFFF"
}