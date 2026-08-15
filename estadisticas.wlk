import eventos.*
object estadisticas {
    var property pasos = 0
    var property reiniciosHabitacion = 0
    var property corduraConsumida = 0

    method sumarPaso() {
        pasos += 1
    }

    method sumarReinicioHabitacion() {
        reiniciosHabitacion += 1
    }

    method consumirCordura(cantidad) {
        corduraConsumida += cantidad
        registroEventos.agregar("Perdiste " + cantidad.toString() + " puntos de cordura.")
    }

    method reiniciar() {
        pasos = 0
        reiniciosHabitacion = 0
        corduraConsumida = 0
    }

    method texto() {
        return
            "ESTADÍSTICAS\n\n" +
            "Pasos: " + pasos + "\n" +
            "Cordura consumida: " + corduraConsumida + "\n" +
            "Reinicios de habitación: " + reiniciosHabitacion + "\n"
    }
}