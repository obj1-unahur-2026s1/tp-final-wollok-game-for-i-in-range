object sonidos {
    var ambiente = null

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
        game.sound("llave.wav").play()
    }

    method pocionEncontrada() {
        game.sound("pocionEncontrada.wav").play()
    }

    method pocionConsumida() {
        game.sound("pocionConsumida.wav").play()
    }

    method golpe() {
        game.sound("golpe.wav").play()
    }

    method puerta() {
        game.sound("puerta.wav").play()
    }

    method victoria() {
        game.sound("victoria.wav").play()
    }

    method diario() {
        game.sound("diario.wav").play()
    }
}