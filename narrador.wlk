import cordura.*

object narrador {
    const mensajesLlaveAlta = [
        "Encontré una llave. Debe abrir alguna puerta.",
        "Una nueva llave. Estoy un paso más cerca de escapar.",
        "La guardaré conmigo. Puede ser importante.",
        "Otra llave apareció en mi camino."
    ]

    const mensajesLlaveMedia = [
        "No recuerdo haber visto esta llave antes.",
        "La encontré... aunque juraría que no estaba aquí.",
        "Cada llave pesa más que la anterior.",
        "Empiezo a olvidar por qué las estoy buscando."
    ]

    const mensajesLlaveBaja = [
        "La llave estaba esperándome.",
        "La llave susurró mi nombre.",
        "Creo que esta llave ya estaba en mi bolsillo.",
        "Tal vez nunca existió la puerta."
    ]

    const mensajesPocionAlta = [
        "Me siento un poco mejor.",
        "La poción devolvió algo de claridad.",
        "Recuperé fuerzas para seguir."
    ]

    const mensajesPocionMedia = [
        "La niebla en mi cabeza desapareció por un momento.",
        "No sé qué contiene esta botella, pero funciona.",
        "El temblor disminuyó."
    ]

    const mensajesPocionBaja = [
        "Las voces se callaron unos segundos.",
        "Por un instante el hospital dejó de respirar.",
        "La realidad volvió... aunque no sé por cuánto tiempo."
    ]

    const mensajesGolpeAlta = [
        "Algo me atacó.",
        "Sentí un fuerte golpe.",
        "Debo mantenerme alerta."
    ]

    const mensajesGolpeMedia = [
        "Cada encuentro me debilita.",
        "Empiezo a perder la concentración.",
        "No puedo seguir recibiendo golpes."
    ]

    const mensajesGolpeBaja = [
        "No sé si fue un monstruo o mi imaginación.",
        "Las sombras me alcanzaron otra vez.",
        "Creo que ellas disfrutan verme caer."
    ]

    method llave() {
        if (cordura.nivel() >= 70)
            return mensajesLlaveAlta.anyOne()

        if (cordura.nivel() >= 40)
            return mensajesLlaveMedia.anyOne()
        return mensajesLlaveBaja.anyOne()
    }

    method pocion() {
        if (cordura.nivel() >= 70)
            return mensajesPocionAlta.anyOne()

        if (cordura.nivel() >= 40)
            return mensajesPocionMedia.anyOne()
        return mensajesPocionBaja.anyOne()
    }

    method golpe() {
        if (cordura.nivel() >= 70)
            return mensajesGolpeAlta.anyOne()

        if (cordura.nivel() >= 40)
            return mensajesGolpeMedia.anyOne()
        return mensajesGolpeBaja.anyOne()
    }
}