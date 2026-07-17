object sonidos {
    var ambiente = null

    method reproducir(nombreArchivo) {
        game.sound(nombreArchivo).play()
    }

    method iniciarAmbiente() {
        ambiente = game.sound("ambiente.wav")
        ambiente.volume(0.3)
        ambiente.play()
    }

    method detenerAmbiente() {
        if (ambiente != null) {
            ambiente.stop()
            ambiente = null
        }
    }

    method llave() {
        self.reproducir("llave.wav")
    }

    method pocionEncontrada() {
        self.reproducir("pocionEncontrada.wav")
    }

    method pocionConsumida() {
        self.reproducir("pocionConsumida.wav")
    }

    method golpe() {
        self.reproducir("golpe.wav")
    }

    method puerta() {
        self.reproducir("puerta.wav")
    }

    method victoria() {
        self.reproducir("victoria.wav")
    }

    method diario() {
        self.reproducir("diario.wav")
    }
}