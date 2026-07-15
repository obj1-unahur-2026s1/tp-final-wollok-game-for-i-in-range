import pantallas.*
import personaje.*
import interactuables.*
import enemigos.*
import juego.*
import objetivos.*
import eventos.*
import sonidos.*
import mensajes.*

// clase habitacion
class Habitacion {
    const property image 
    const property objetos = []
    const property enemigosHab = []
    const property puertas = [] 
    const transitables = []
    var property puzzleResuelto = false

    method nombre() = ""

    // comportamiento
    method esTransitable(celda) = transitables.contains(celda)
    method position() = game.origin()
    method posicionPJ() = puertas.first().position()
    
    method puertas(unaPuerta) { puertas.add(unaPuerta) }
    method transitables(unaCelda) {transitables.add(unaCelda) }
    method enemigos(unEnemigo){ enemigosHab.add(unEnemigo) }
    method quitarEnemigo(unEnemigo){ enemigosHab.remove(unEnemigo) }
    method objetos(unObjeto) { objetos.add(unObjeto) }
    method quitarObjeto(unObjeto) {
        if (objetos.contains(unObjeto)) {
            objetos.remove(unObjeto)
        }
    }

    method limpiar() {
        objetos.clear()
        puertas.clear()
        enemigosHab.clear()
        transitables.clear()
    }
    method reiniciar() {
        puzzleResuelto = false 

        objetos.clear()
        transitables.clear()
        enemigosHab.clear()
        self.inicializar()
    }

    method verificarCamillas() {}
    method registrarNota(unaNota) {}

    method inicializar()
}

object habitaciones {
    const todas = [dormitorio, tallerMantenimiento, pasilloHabitaciones, habitacionCamillas, archivoDelDirector, puzzleCrimen]

    method inicializar() {
        self.crearParDePuertas(dormitorio, 6, 6, tallerMantenimiento, 22, 4)
        self.crearParDePuertas(dormitorio, 5, 2, pasilloHabitaciones, 17, 4)
        self.crearParDePuertas(pasilloHabitaciones, 15, 7, habitacionCamillas, 4, 10)
        self.crearParDePuertas(pasilloHabitaciones, 10, 9, archivoDelDirector, 20, 9)
        self.crearPuertaJefe(pasilloHabitaciones, 14, 9, puzzleCrimen, 22, 2, pasilloHabitaciones)
        todas.forEach({h => h.inicializar()})
    }

    method crearPuerta(unaHabitacion, x, y) {
        const puerta = new Puerta(habitacion = unaHabitacion, position = game.at(x, y))
        unaHabitacion.puertas(puerta)
        return puerta
    }
    method crearParDePuertas(unaHabitacion1, x1, y1, unaHabitacion2, x2, y2) {
        const puerta1 = self.crearPuerta(unaHabitacion1, x1, y1)
        const puerta2 = self.crearPuerta(unaHabitacion2, x2, y2)
        puerta1.otraPuerta(puerta2)
        puerta2.otraPuerta(puerta1)
    }

    method crearPuertaBloqueada(unaHabitacion, x, y, habitacionQueDesbloquea) {
        const puerta = new PuertaBloqueada(habitacion = unaHabitacion, position = game.at(x, y), habitacionQueDesbloquea = habitacionQueDesbloquea)
        unaHabitacion.puertas(puerta)
        return puerta
    }
    method crearParDePuertasBloqueada(unaHabitacion1, x1, y1, unaHabitacion2, x2, y2, habitacionQueDesbloquea) {
        const puerta1 = self.crearPuertaBloqueada(unaHabitacion1, x1, y1, habitacionQueDesbloquea)
        const puerta2 = self.crearPuertaBloqueada(unaHabitacion2, x2, y2, habitacionQueDesbloquea)
        puerta1.otraPuerta(puerta2)
        puerta2.otraPuerta(puerta1)
    }

    method crearPuertaJefe(habitacionOrigen, x1, y1, habitacionDestino, x2, y2, habitacionConLlaves) {
        const puertaEntrada = new PuertaJefe(habitacion = habitacionOrigen, position = game.at(x1, y1), habitacionConLlaves = habitacionConLlaves)
        const puertaSalida = self.crearPuerta(habitacionDestino, x2, y2)
        habitacionOrigen.puertas(puertaEntrada)
        puertaEntrada.otraPuerta(puertaSalida)
        puertaSalida.otraPuerta(puertaEntrada)
    }

    method limpiar() {
        todas.forEach({h => h.limpiar()})
        enemigos.limpiar()
    }
    method cargar(unaHabitacion, posicion) {
        personaje.habitacionActual(unaHabitacion)
        personaje.position(posicion)

        game.addVisual(unaHabitacion)

        unaHabitacion.puertas().forEach({p => game.addVisual(p)})
        unaHabitacion.objetos().forEach({o => game.addVisual(o)})
        unaHabitacion.enemigosHab().forEach({e => game.addVisual(e)})

        game.addVisual(personaje)
    }
}

object dormitorio inherits Habitacion(image = "dormitorio.png") {
    override method nombre() = "Dormitorio"

    override method posicionPJ() = game.at(7,5)

    override method reiniciar() {
        super()
        tallerMantenimiento.reiniciar()
    }
    override method inicializar() {
        (4..18).forEach({ x => (1..11).forEach({ y => self.transitables(game.at(x,y)) }) })
        const silla = new Cargable(
            image = "silla.png",
            position = game.at(12,10)
        )
        const resorte = new Resorte(
            image = "cuadrado.png",
            position = game.at(15,5)
        )
        const marco = new Marco ()

        self.objetos(silla)
        self.objetos(resorte)
        self.objetos(brillo)
        self.objetos(marco)
    }
}

object tallerMantenimiento inherits Habitacion(image = "taller.png") {
    override method nombre() = "Taller de mantenimiento"

    override method inicializar() {
        enemigos.limpiar()
        (1..25).forEach({ x => (1..15).forEach({ y =>

            const esPared =
                x == 2 or
                x == 23 or
                y == 9 or
                (y == 3 and x != 21 and x != 22) or
                (x == 20 and (y == 6 or y == 5 or y == 4)) or
                (x == 21 and y == 1) or
                (x == 22 and y == 1)

            if (not esPared) {
                self.transitables(game.at(x,y))
            }

        })})

        const posicionesEnemigos = [game.at(13,5), game.at(10,5), game.at(7,5)]

        posicionesEnemigos.forEach({ p =>
            const enemigo = new Enemigo(
                position = p,
                imageNormal = "enemigo1.png",
                imageEspaldas = "enemigo1DeEspaldas.png",
                habitacion = self
            )
            self.enemigos(enemigo)
            enemigos.agregar(enemigo)
        })

        const pocion = new PocionDeCordura(
            image = "pocionDeCordura.png",
            position = game.at(3, 8)
        )

        const llave = new Llave(
            image = "llave.png",
            position = game.at(3, 4)
        )

        self.objetos(pocion)
        self.objetos(llave)
    }
}

object pasilloHabitaciones inherits Habitacion(image = "pasillo.png") {
    override method nombre() = "Pasillo de habitaciones"

    var property llavesNecesarias = 1 //para pruebas mas rapido 

    override method inicializar() {

        const colisiones = [
            game.at(5,3), game.at(6,4), game.at(7,5), game.at(8,5), game.at(8,6),
            game.at(8,7), game.at(9,8), game.at(9,9), game.at(10,10),
            game.at(15,10), game.at(15,9), game.at(16,8), game.at(16,7),
            game.at(17,6), game.at(18,5), game.at(18,4)
        ]

        (5..18).forEach({ x => (2..10).forEach({ y =>

            if (colisiones.contains(game.at(x,y))) {

                null

            } else {

                self.transitables(game.at(x,y))

            }

        })})

        const salidaFinal = new SalidaFinal(
            image = "cuadrado.png",
            position = game.at(12, 10),
            llavesNecesarias = llavesNecesarias
        )

        self.objetos(salidaFinal)
    }
}

object habitacionCamillas inherits Habitacion(image = "habitacionCamillas.png") {
    override method nombre() = "Habitación de camillas"

    override method verificarCamillas(){
        if (puzzleResuelto) {
            return null
        }
        const camilla1 = self.objetos().any({ o => o.position().x() == 8 and o.position().y() == 3 })
        const camilla2 = self.objetos().any({ o => o.position().x() == 14 and o.position().y() == 7 })
        const camilla3 = self.objetos().any({ o => o.position().x() == 7 and o.position().y() == 9 })

        if (camilla1 and camilla2 and camilla3) {
            puzzleResuelto = true

            sonidos.puerta()
            mensajes.mostrar(mensajePuerta)
            
            objetivos.completarCamillas()
            registroEventos.completoCamillas()

            personaje.sumarLlave()
            const pocion = new PocionDeCordura(
                image = "pocionDeCordura.png",
                position = game.at(6,9)
            )
            self.objetos(pocion)
            game.addVisual(pocion)
        }
         return null
    }

    override method inicializar() {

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


        [17,14,11].forEach({ x =>
            self.objetos(
                new Cargable(
                    image = "camilla.png",
                    position = game.at(x,4)
                )
            )
        })
    }
}

object archivoDelDirector inherits Habitacion(image = "habitacionArchivo.png") {
    override method nombre() = "Archivo del director"

    var ronda = 1
    var progreso = 0
    var ordenCorrecto = []
    const palancas = []
    const enemigosPropios = []
    const notasPropias = []

    override method inicializar() {

        (2..22).forEach({ x => (2..12).forEach({ y =>

            const esEscritorio = x >= 10 and x <= 14 and y >= 5 and y <= 7
            const esParedConHueco = y == 10 and not (x >= 9 and x <= 14)

            if (not esEscritorio and not esParedConHueco) {
                self.transitables(game.at(x,y))
            }

        })})

        ronda = 1
        progreso = 0
        puzzleResuelto = false
        palancas.clear()
        enemigosPropios.clear()
        notasPropias.clear()

        const palanca1 = new Palanca(numero = 2, position = game.at(16, 7), puzzle = self)
        const palanca2 = new Palanca(numero = 4, position = game.at(16, 5), puzzle = self)
        const palanca3 = new Palanca(numero = 3, position = game.at(8, 5), puzzle = self)
        const palanca4 = new Palanca(numero = 1, position = game.at(8, 7), puzzle = self)

        palancas.add(palanca1)
        palancas.add(palanca2)
        palancas.add(palanca3)
        palancas.add(palanca4)

        self.objetos(palanca1)
        self.objetos(palanca2)
        self.objetos(palanca3)
        self.objetos(palanca4)

        ordenCorrecto = self.ordenAlAzar()

        const notaInicial = new Nota(orden = ordenCorrecto, position = game.at(5, 8))
        notasPropias.add(notaInicial)

        const cajon = new CargableRevelador(
            image = "cajonCerrado.png",
            position = game.at(5, 8),
            notaEscondida = notaInicial
        )

        self.objetos(cajon)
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
        progreso = 0
        palancas.forEach({p => p.desactivar()})
    }

    method completarRonda() {
        self.reiniciarPalancas()

        if (ronda == 1) {
            self.aparecerEnemigoEn(game.at(12, 4))
            ronda = 2
            ordenCorrecto = self.ordenAlAzar()
            self.agregarNotaAleatoria()
        } else if (ronda == 2) {
            self.aparecerEnemigoEn(game.at(5, 6))
            self.soltarPocionDelCajon()
            ronda = 3
            ordenCorrecto = self.ordenAlAzar()
            self.agregarNotaAleatoria()
        } else if (ronda == 3) {
            self.aparecerEnemigoEn(game.at(19, 6))
            self.aparecerEnemigoEn(game.at(19, 9))
            ronda = 4
            ordenCorrecto = self.ordenAlAzar()
            self.agregarNotaAleatoria()
        } else {
            self.aparecerEnemigoEn(game.at(12, 9))
            self.abrirRecompensaFinal()
        }
    }

    method soltarPocionDelCajon() {
        const posicionesValidas = transitables.filter({ c =>
            c.x() >= 2 and c.x() <= 22 and c.y() >= 2 and c.y() <= 9 and self.celdaLibre(c)
        })
        const posicion = posicionesValidas.anyOne()

        const pocion = new PocionDeCordura(
            image = "pocionDeCordura.png",
            position = posicion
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
        const nota = new Nota(orden = ordenCorrecto, position = posicion)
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
        const enemigo = new Enemigo(
            position = unaPosicion,
            imageNormal = "enemigo1.png",
            imageEspaldas = "enemigo1DeEspaldas.png",
            habitacion = self,
            eje = "horizontal",
            subiendo = false
        )
        self.enemigos(enemigo)
        game.addVisual(enemigo)
        enemigos.agregar(enemigo)
        enemigosPropios.add(enemigo)
    }

    method abrirRecompensaFinal() {
        puzzleResuelto = true

        sonidos.puerta()
        mensajes.mostrar(mensajePuerta)

        objetivos.completarArchivo()
        registroEventos.completoArchivo()

        enemigosPropios.forEach({e =>
            game.removeVisual(e)
            self.quitarEnemigo(e)
            enemigos.quitar(e)
        })
        enemigosPropios.clear()

        self.limpiarNotas()

        const llave = new Llave(
            image = "llave.png",
            position = game.at(12, 2)
        )
        self.objetos(llave)
        game.addVisual(llave)
    }
}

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

    override method verificarCamillas() {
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
            mensajes.mostrar(mensajePuerta)

            objetivos.completarSalaJefe()
            registroEventos.completoSalaJefe()

            const llave = new Llave(
                image = "llave.png",
                position = game.at(12, 2)
            )
            self.objetos(llave)
            game.addVisual(llave)
        }
        return null
    }

    override method inicializar() {
        (2..22).forEach({ x => (2..12).forEach({ y => self.transitables(game.at(x,y)) }) })

        asignacion = self.posicionesAlAzar()

        moneda = new Cargable(image = "monedaPista.png", position = game.at(20, 6))
        sombrero = new Cargable(image = "sombreroPista.png", position = game.at(17, 9))
        cuchilloObj = new Cargable(image = "cuchillo.png", position = game.at(10, 9))
        pistola = new Cargable(image = "pistola.png", position = game.at(5, 6))

        const foto = new FotoEscena(
            position = game.at(7, 9),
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
}