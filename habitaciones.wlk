import juego.* 
import personaje.* 
import cordura.*
import puertas.*
import enemigos.*
import interactuables.*
import direcciones.*
import pantallas.*
import sonidos.*
import mensajes.*
import eventos.*
import objetivos.*

// clase habitacion
class Habitacion {
    const property image 
    const transitables = []
    var property puzzleResuelto = false
    var property objetivoCompleto = false

    method position() = game.origin()
    method nombre() = ""
    method posicionPJ() = puertas.first().position()

//reiniciar habitacion
    method limpiar() {
        puzzleResuelto = false 
        objetivoCompleto = false

        objetos.clear()
        transitables.clear()
        puertas.clear()
        enemigosHab.clear()
    }
    method reiniciar(){
        self.limpiar()
        self.inicializar()
    }

// cargar y descargar
    method recargar(){
        self.descargar()
        self.cargar()
    }
    method descargar() {
        juego.sacarVisual(self)

        puertas.forEach({p => juego.sacarVisual(p)})
        objetos.forEach({o => juego.sacarVisual(o)})
        enemigosHab.forEach({e => juego.sacarVisual(e)})

        juego.sacarVisual(personaje)
    }
    method cargar() {
        juego.añadirVisual(self)

        puertas.forEach({p => juego.añadirVisual(p)})
        objetos.forEach({o => juego.añadirVisual(o)})
        enemigosHab.forEach({e => e.iniciar()})
    }

// puertas
    const property puertas = [] 

    method puertas(unaPuerta) { puertas.add(unaPuerta) }
    method esTransitable(celda) = transitables.contains(celda)
    method transitables(unaCelda) { transitables.add(unaCelda) }

    method crearPuerta(x, y, habitacion) {
        const puerta = new Puerta(
            habitacion = self, 
            position = game.at(x, y), 
            otraHabitacion = habitacion
        )
        self.puertas(puerta)
    }
    method crearPuertaBloqueada(x, y, habitacion, llaves){
        const puertaB = new PuertaBloqueada(
            habitacion = self, 
            position = game.at(x,y), 
            otraHabitacion = habitacion
        )
        self.puertas(puertaB)
    }
    method crearPuertaConLlave(x, y, habitacion, llaveDeHabitacion){
        const puertaL = new PuertaConLlave(
            habitacion = self, 
            position = game.at(x, y), 
            otraHabitacion = habitacion, 
            llaveDeHabitacion = llaveDeHabitacion
        )
        self.puertas(puertaL)
    }
    method emparejarPuertas(){
        puertas.forEach({p => p.emparejar()})
    }

// objetos
    const property objetos = []

    method objetos(unObjeto) { 
        objetos.add(unObjeto) 
    }
    method quitarObjeto(unObjeto) {
        if (objetos.contains(unObjeto)) {
            objetos.remove(unObjeto)
            juego.sacarVisual(unObjeto)
        }
    }
    method aparecerObjeto(unObjeto){
        objetos.add(unObjeto)
        juego.añadirVisual(unObjeto)
    }
    method registrarNota(unaNota) {}

//enemigos
    const property enemigosHab = []

    method enemigos(unEnemigo){ enemigosHab.add(unEnemigo) }
    method quitarEnemigo(unEnemigo){ enemigosHab.remove(unEnemigo) }

    method moverEnemigos(){
        enemigosHab.forEach({e => e.mover()})
    }

// inicializar
    method inicializar(){
        self.crearLimites()
        self.añadirEnemigos()
        self.crearPuertas()
        self.añadirObjetos()
        habitaciones.emparejarHabitaciones()
    }

    method crearLimites()
    method crearPuertas()
    method añadirEnemigos()
    method añadirObjetos()

    method verificarPuzzle(){}
}

object habitaciones {
    const property todas = [dormitorio, tallerMantenimiento, pasilloHabitaciones, habitacionCamillas]

    method inicializar() {
        todas.forEach({h => h.inicializar()})
    }
    method emparejarHabitaciones(){
        todas.forEach({h=> h.emparejarPuertas()})
    }
    method reiniciar() {
        todas.forEach({h => h.limpiar()})
    }
}

// pasillo
object pasilloHabitaciones inherits Habitacion(image = "pasillo.png") {
    override method nombre() = "Pasillo de habitaciones"

    var property llavesNecesarias = 4

    override method crearLimites(){
        const colisiones = [
            game.at(5,3), game.at(6,4), game.at(7,5), game.at(8,5), game.at(8,6),
            game.at(8,7), game.at(9,8), game.at(9,9), game.at(10,10),
            game.at(15,10), game.at(15,9), game.at(16,8), game.at(16,7),
            game.at(17,6), game.at(18,5), game.at(18,4)
        ]
        (5..18).forEach({ x => (2..10).forEach({ y =>
            if (not colisiones.contains(game.at(x,y))) {
                self.transitables(game.at(x,y))
            }
        })})
    }
    override method crearPuertas(){
        self.crearPuerta(17, 4, dormitorio)
        self.crearPuerta(15, 7, habitacionCamillas)
        self.crearPuerta(10, 9, archivo)
    }
    override method añadirObjetos(){
        self.objetos(salidaFinal)
    }

    override method añadirEnemigos(){}
}

//dormitorio
object dormitorio inherits Habitacion(image = "habitacion11.png") {
    override method nombre() = "Dormitorio"

    override method posicionPJ() = game.at(7,5)

    override method crearPuertas(){
        self.crearPuertaConLlave(6,6, tallerMantenimiento, self)
        self.crearPuertaConLlave(5, 2, pasilloHabitaciones, tallerMantenimiento)
    }
    override method crearLimites(){
        (7..10).forEach({y => self.transitables(game.at(7, y))})
        (4..7).forEach({x => self.transitables(game.at(x, 10))})
        (5..17).forEach({ x => (1..7).forEach({ y => self.transitables(game.at(x,y)) }) })
        (10..12).forEach({ x => (7..11).forEach({ y => self.transitables(game.at(x,y)) }) })
        (10..15).forEach({x => self.transitables(game.at(x,11))})
        self.transitables(game.at(4,2))
    }
    override method añadirObjetos(){
        const silla = new Cargable(image = "silla.png", position = game.at(11,11), habitacion = self)
        const resorte = new Resorte( image = "cuadrado.png", position = game.at(15,5) , habitacion = self)
        const marco = new Marco (habitacion = self)
        const llave = new Llave (habitacion = self)
        const brillo = new Brillo(habitacion = self, position = game.at(13,1), objInterior = llave)

        const obj = [silla, resorte, marco, brillo]
        obj.forEach({o => self.objetos(o)})
    }
    override method añadirEnemigos(){
        const enemigo = new EnemigoSegunCordura(position = game.at(13,11), nombre = "enemigoDor", ancho = 3, alto = 4, habitacionActual = self, nivelNecesario = 30) 
        enemigosHab.add(enemigo)
    }
}

//taller 
object tallerMantenimiento inherits Habitacion(image = "taller.png") {
    override method nombre() = "Taller de mantenimiento"
    
    override method crearLimites(){
        (1..25).forEach({ x => (1..15).forEach({ y =>
            const esPared = x == 2 or x == 23 or y == 9 or 
                (y == 3 and x != 21 and x != 22) or
                (x == 20 and (y == 6 or y == 5 or y == 4)) or 
                (x == 21 and y == 1) or (x == 22 and y == 1)

            if (not esPared) {
                self.transitables(game.at(x,y))
            }

        })})
    }

    override method añadirEnemigos(){
        enemigosHab.clear()
        const posicionesEnemigos = [game.at(13,5)]

        posicionesEnemigos.forEach({ p =>
            const enemigo = new Enemigo(
                position = p,
                habitacionActual = self,
                direccion = arriba, 
                nombre = "enemigo1",
                ancho = 3,
                alto = 4
            )
            self.enemigos(enemigo)
        })

        objetivos.completarTaller()
        registroEventos.completoTaller()
    }

    override method añadirObjetos(){
        const pocion = new PocionDeCordura(position = game.at(3, 8), habitacion = self)
        const llave = new Llave(position = game.at(3, 4), habitacion = self)

        self.objetos(pocion)
        self.objetos(llave) 
    }
    
    override method crearPuertas(){
        self.crearPuerta(22, 4, dormitorio)
    }
}

object habitacionCamillas inherits Habitacion(image = "habitacionCamillas.png") {
    override method nombre() = "Habitación de camillas"

    override method crearLimites(){
            (2..23).forEach({ x => (2..13).forEach({ y =>
            if ((y == 6 and x >= 11 and x <= 23) or
                (x == 10 and y == 6) or
                (y == 7 and x >= 4 and x <= 9) or 
                (x == 10 and y >= 10 and y <= 13) or
                (x == 11 and (y == 9 or y == 10)) ){
                null
            } else {
                self.transitables(game.at(x,y))
            }
        })})
    }

    override method crearPuertas(){
        self.crearPuertaConLlave(4, 10, pasilloHabitaciones, self)
    }

    override method añadirEnemigos(){}

    override method añadirObjetos(){
        [17,14,11].forEach({ x =>
            self.objetos(
                new Cargable(
                    image = "camilla.png",
                    position = game.at(x,4),
                    habitacion = self
                )
            )
        })

    }

    override method verificarPuzzle(){
        const camilla1 = self.objetos().any({ o => o.position().x() == 9 and o.position().y() == 4 })
        const camilla2 = self.objetos().any({ o => o.position().x() == 15 and o.position().y() == 8 })
        const camilla3 = self.objetos().any({ o => o.position().x() == 8 and o.position().y() == 10 })

        if (camilla1 and camilla2 and camilla3 and not puzzleResuelto) {
            puzzleResuelto = true

            sonidos.puerta()
            objetivos.completarCamillas()
            registroEventos.completoCamillas()

            const pocion = new PocionDeCordura(position = game.at(6,9), habitacion = self)
            const llave = new Llave(image = null, position = null, habitacion = self)

            personaje.sumarLlave(llave)
            self.objetos(pocion)
            juego.añadirVisual(pocion)
        }
    }
}

// sin modificar
object puzzleCrimen inherits Habitacion(image = "bossSala.png") {
    override method nombre() = "Puzzle del crimen"

    var asignacion = []
    var moneda = null
    var sombrero = null
    var cuchilloObj = null
    var pistola = null

    method posicionesAlAzar() {
        const disponibles = [game.at(9,6), game.at(11,6), game.at(13,6), game.at(15,6)]
        const resultado = []
        self.completarPosiciones(disponibles, resultado)
        return resultado
    }

    method completarPosiciones(disponibles, resultado) {
        if (not disponibles.isEmpty()) {
            const elegida = disponibles.anyOne()
            resultado.add(elegida)
            disponibles.remove(elegida)
            self.completarPosiciones(disponibles, resultado)
        }
    }

    override method verificarPuzzle() {
        if (puzzleResuelto) {
            return null
        }

        const monedaUbicada = moneda.position() == asignacion.get(0)
        const sombreroUbicado = sombrero.position() == asignacion.get(1)
        const cuchilloUbicado = cuchilloObj.position() == asignacion.get(2)
        const pistolaUbicada = pistola.position() == asignacion.get(3)

        if (monedaUbicada and sombreroUbicado and cuchilloUbicado and pistolaUbicada) {
            puzzleResuelto = true

            sonidos.puerta()
            mensajePuerta.mostrar()

            objetivos.completarSalaJefe()
            registroEventos.completoSalaJefe()

            const llave = new Llave(
                image = "llave.png",
                position = game.at(12, 2),
                habitacion = self
            )
            self.objetos(llave)
            game.addVisual(llave)
        }
        return null
    }

    override method inicializar() {
        (2..22).forEach({ x => (2..12).forEach({ y => self.transitables(game.at(x,y)) }) })

        asignacion = self.posicionesAlAzar()

        moneda = new Cargable(image = "monedaPista.png", position = game.at(20, 6), habitacion = self)
        sombrero = new Cargable(image = "sombreroPista.png", position = game.at(17, 9), habitacion = self)
        cuchilloObj = new Cargable(image = "cuchillo.png", position = game.at(10, 9), habitacion = self)
        pistola = new Cargable(image = "pistola.png", position = game.at(5, 6), habitacion = self)

        const foto = new FotoEscena(
            position = game.at(7, 9), habitacion = self,
            marcas = [
                new Pantalla(image = "monedaPista.png", position = asignacion.get(0)),
                new Pantalla(image = "sombreroPista.png", position = asignacion.get(1)),
                new Pantalla(image = "cuchillo.png", position = asignacion.get(2)),
                new Pantalla(image = "pistola.png", position = asignacion.get(3))
            ]
        )

        self.objetos(foto)
        self.objetos(moneda)
        self.objetos(sombrero)
        self.objetos(cuchilloObj)
        self.objetos(pistola)
    }
    override method crearLimites(){

    }
    override method crearPuertas(){
        
    }
    override method añadirEnemigos(){
        
    }
    override method añadirObjetos(){
        
    }
}

//habitacion archivo vieja
object archivo inherits Habitacion(image = "habitacionArchivo.png") {
    override method nombre() = "Archivo del director"

    override method limpiar(){
        super()
        palancas.clear()
        notasPropias.clear()
    }
    override method crearLimites(){
        (2..22).forEach({ x => (2..12).forEach({ y =>
            const esEscritorio = x >= 10 and x <= 14 and y >= 5 and y <= 7
            const esParedConHueco = y == 10 and not (x >= 9 and x <= 14)
            if (not esEscritorio and not esParedConHueco) {
                self.transitables(game.at(x,y))
            }
        })})
    }
    override method crearPuertas(){
        self.crearPuerta(20,9, pasilloHabitaciones)
    }
    override method añadirEnemigos(){
        
    }
    override method añadirObjetos(){
        const notaInicial = new Nota(orden = ordenCorrecto, position = game.at(5, 8), habitacion = self)
        notasPropias.add(notaInicial)

        const cajon = new CajonConNota(
            image = "cajonCerrado.png",
            position = game.at(5, 8),
            notaEscondida = notaInicial,
            habitacion = self
        )
        self.objetos(cajon)
    }
    
    const rondas = []
// codigo
    var ronda = 0
    var progreso = 0
    var ordenCorrecto = []
    const palancas = []
    const notasPropias = []
    const rondaFinal = 3
    const enemigosPorRonda = [[game.at(12, 4)], [game.at(5, 6)], [game.at(19, 6), game.at(19, 9)], [game.at(12, 9)]] 

    override method inicializar() {
        ronda = 0
        progreso = 1
        puzzleResuelto = false
        palancas.clear()
        enemigosHab.clear()
        notasPropias.clear()

        self.inicializarPalanca(1, 8, 7)
        self.inicializarPalanca(2, 16, 7)
        self.inicializarPalanca(3, 8, 5)
        self.inicializarPalanca(4, 16, 5)

        ordenCorrecto = self.ordenAlAzar()

        const notaInicial = new Nota(orden = self.rondaActual().orden(), position = game.at(5, 8), habitacion = self)
        notasPropias.add(notaInicial)

        const cajon = new CajonConNota(
            image = "cajonCerrado.png",
            position = game.at(5, 8),
            notaEscondida = notaInicial,
            habitacion = self
        )

        self.objetos(cajon)
        rondas.get(0).iniciar()
        ordenCorrecto = self.ordenAlAzar()
        super()
    }

    method inicializarPalanca(numero, x, y) {
        const palanca = new Palanca(numero = numero, position = game.at(x, y), puzzle = self, habitacion = self)
        palancas.add(palanca)
        self.objetos(palanca)
    }

    method ordenAlAzar() {
        const disponibles = [1, 2, 3, 4]
        const resultado = []
        self.completarOrden(disponibles, resultado)
        return resultado
    }

    method completarOrden(disponibles, resultado) {
        if (not disponibles.isEmpty()) {
            const elegido = disponibles.anyOne()
            resultado.add(elegido)
            disponibles.remove(elegido)
            self.completarOrden(disponibles, resultado)
        }
    }

    method activarPalanca(unaPalanca) {
        if (unaPalanca.numero() == ordenCorrecto.get(progreso)) {
            unaPalanca.activar()
            progreso = progreso + 1
            if (progreso == ordenCorrecto.size()) {
                self.completarRonda()
            }
        } else {
            self.reiniciarPalancas()
        }
    }

    method reiniciarPalancas() {
        progreso = 1
        palancas.forEach({p => p.desactivar()})
    }

    method completarRonda() {
        self.reiniciarPalancas()
        if (ronda < rondaFinal) {
            self.siguienteRonda(enemigosPorRonda.get(ronda))
            if (ronda == 2) {
                self.soltarPocionDelCajon()
            }
        } else {
            self.recibirRecompensa(enemigosPorRonda.get(rondaFinal))
        }
    }

    method siguienteRonda(posEnemigos) {
        ronda += 1
        ordenCorrecto = self.ordenAlAzar()
        self.agregarNotaAleatoria()
        posEnemigos.forEach({p => self.aparecerEnemigoEn(p)})
    }

    method recibirRecompensa(posEnemigos) {
        posEnemigos.forEach({p => self.aparecerEnemigoEn(p)})
        self.abrirRecompensaFinal()
    }

    method rondaActual() = rondas.first()
    method soltarPocionDelCajon() {
        const posicionesValidas = transitables.filter({ c =>
            c.x() >= 2 and c.x() <= 22 and c.y() >= 2 and c.y() <= 9 and self.celdaLibre(c)
        })
        const posicion = posicionesValidas.anyOne()

        const pocion = new PocionDeCordura(
            image = "pocionDeCordura.png",
            position = posicion, habitacion = self
        )
        self.objetos(pocion)
        game.addVisual(pocion)
    }

    method celdaLibre(unaCelda) {
        return not self.objetos().any({ o => o.position() == unaCelda })
    }

    method agregarNotaAleatoria() {
        self.limpiarNotas()

        const posicionesValidas = transitables.filter({ c =>
            c.x() >= 2 and c.x() <= 22 and c.y() >= 2 and c.y() <= 9 and self.celdaLibre(c)
        })
        const posicion = posicionesValidas.anyOne()
        const nota = new Nota(orden = ordenCorrecto, position = posicion, habitacion = self)
        notasPropias.add(nota)
        self.objetos(nota)
        game.addVisual(nota)
    }

    method limpiarNotas() {
        notasPropias.forEach({n =>
            game.removeVisual(n)
            self.quitarObjeto(n)
        })
        notasPropias.clear()
    }

    method aparecerEnemigoEn(unaPosicion) {
        // const enemigo = new Enemigo(
        //     nombre = "enemigo1",
        //     espacioEnX = 3,
        //     espacioEnY = 4,
        //     position = unaPosicion,
        //     habitacion = self,
        //     direccion = arriba
        // )
        // self.enemigos(enemigo)
        // game.addVisual(enemigo)
        // //enemigos.agregar(enemigo)
        // enemigosHab.add(enemigo)
    }

    method abrirRecompensaFinal() {
        puzzleResuelto = true

        sonidos.puerta()
        mensajePuerta.mostrar()

        objetivos.completarArchivo()
        registroEventos.completoArchivo()

        enemigosHab.forEach({e =>
            game.removeVisual(e)
            self.quitarEnemigo(e)
            "enemigos.quitar(e)"
        })
        enemigosHab.clear()

        self.limpiarNotas()

        const llave = new Llave(
            image = "llave.png",
            position = game.at(12, 2), habitacion = self
        )
        self.objetos(llave)
        game.addVisual(llave)
    }

    method añadirPalancas(){
        const posiciones = [game.at(8,7),game.at(16, 7),game.at(8, 5),game.at(16,5)]
        (1..4).forEach({n => 
            const pos = posiciones.get(n-1)
            palancas.add(new Palanca(numero = n, position = pos, habitacion = self, puzzle = self))})

        palancas.forEach({p => objetos.add(p) })
    }
    method desactivarPalancas(){
        palancas.forEach({p=> p.desactivar()})
    }
    method asignarOrdenPalancas(){
        palancas.forEach({p => self.rondaActual().ordenDePalanca(p)})
    }
    method asignarSiguienteRonda(){
        (1..rondas.size()-1).forEach({n => rondas.get(n-1).asignarSiguiente(rondas.get(n))})
        rondas.last().esRondaFinal(true)
    }
    method verificarPalancas(){
        if(progreso == palancas.size()){
            self.rondaActual().terminar()
            self.otraRonda()
        } else{
            progreso += 1
        }
    }
    method otraRonda(){
        rondas.remove(rondas.first())
    }
    override method verificarPuzzle(){
        puzzleResuelto = true

        sonidos.puerta()
        mensajePuerta.mostrar()
        objetivos.completarArchivo()
        registroEventos.completoArchivo()

        enemigosHab.forEach({e => juego.sacarVisual(e) })

        const llave = new Llave(position = null , habitacion = self )
        personaje.sumarLlave(llave)
    }
}
