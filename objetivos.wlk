import personaje.*

object objetivos {
    var property tallerCompletado = false
    var property camillasCompletado = false
    var property archivoCompletado = false
    var property salaJefeCompletado = false

    method completarTaller() {
        tallerCompletado = true
    }

    method completarCamillas() {
        camillasCompletado = true
    }

    method completarArchivo() {
        archivoCompletado = true
    }

    method completarSalaJefe() {
        salaJefeCompletado = true
    }

    method reiniciar() {
        tallerCompletado = false
        camillasCompletado = false
        archivoCompletado = false
        salaJefeCompletado = false
    }

    method texto() {
        var texto = "OBJETIVOS\n\n"

        texto += "☑ Explorar el dormitorio.\n"
        texto += self.textoTaller()
        texto += self.textoCamillas()
        texto += self.textoArchivo()
        texto += self.textoSalaJefe()
        texto += "☐ Escapar del asilo."

        return texto
    }

    method textoTaller() {
        return self.estadoObjetivo(
            tallerCompletado,
            "Conseguir la llave del taller."
        )
    }

    method textoCamillas() {
        return self.estadoObjetivo(
            camillasCompletado,
            "Resolver el puzzle de las camillas."
        )
    }

    method textoArchivo() {
        return self.estadoObjetivo(
            archivoCompletado,
            "Superar el archivo del director."
        )
    }

    method textoSalaJefe() {
        return self.estadoObjetivo(
            salaJefeCompletado,
            "Reconstruir la escena del crimen."
        )
    }

    method estadoObjetivo(completado, descripcion) {
        if (completado)
            return "☑ " + descripcion + "\n"
        else
            return "☐ " + descripcion + "\n"
    }
}