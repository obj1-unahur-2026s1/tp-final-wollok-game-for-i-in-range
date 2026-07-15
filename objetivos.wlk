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

        if (tallerCompletado)
            texto += "☑ Conseguir la llave del taller.\n"
        else
            texto += "☐ Conseguir la llave del taller.\n"

        if (camillasCompletado)
            texto += "☑ Resolver el puzzle de las camillas.\n"
        else
            texto += "☐ Resolver el puzzle de las camillas.\n"

        if (archivoCompletado)
            texto += "☑ Superar el archivo del director.\n"
        else
            texto += "☐ Superar el archivo del director.\n"

        if (salaJefeCompletado)
            texto += "☑ Reconstruir la escena del crimen.\n"
        else
            texto += "☐ Reconstruir la escena del crimen.\n"

        texto += "☐ Escapar del asilo."

        return texto
    }
}