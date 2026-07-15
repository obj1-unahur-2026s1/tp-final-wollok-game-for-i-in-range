object registroEventos {
    const historial = []

    method agregar(evento) {
        historial.add(evento)

        if (historial.size() > 15) {
            historial.remove(historial.first())
        }
    }

    method limpiar() {
        historial.clear()
    }

    method eventos() = historial

    method texto() {

        var resultado = "ÚLTIMOS EVENTOS\n\n"

        historial.forEach({ evento =>
            resultado += "• " + evento + "\n"
        })

        return resultado
    }

    method entroHabitacion(nombreHabitacion) {
        self.agregar("Entré a " + nombreHabitacion + ".")
    }
    
    method encontroLlave() {
        self.agregar("Encontré una llave. Puede que me acerque a la salida.")
    }
    
    method usoPocion() {
        self.agregar("Bebí una extraña poción. Mi mente se siente más despejada.")
    }
    
    method fueAtacado() {
        self.agregar("Algo me atacó. Siento que estoy perdiendo la razón...")
    }
    
    method reinicioHabitacion() {
        self.agregar("Decidí volver a intentarlo desde el comienzo de esta habitación.")
    }

    method completoTaller() {
        self.agregar("Conseguí la llave del taller. Siento que estoy un paso más cerca de escapar.")
    }
        
    method completoCamillas() {
        self.agregar("Logré resolver el misterio de las camillas.")
    }
        
    method completoArchivo() {
        self.agregar("Superé el archivo del director. Ya casi puedo escapar.")
    }

    method completoSalaJefe() {
        self.agregar("Reconstruí la escena del crimen. Ahora sé lo que pasó aquí.")
    }
}