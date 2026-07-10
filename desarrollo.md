# Pantalla de Inicio
- Se empieza con enter

# Registro de Bugs
- La pantalla final registra la e y devuelve error
- La pantalla final registra el enter y reinicia el juego al dormitorio(no carga la IU)
- En el game over registra todas las teclas
- Al reiniciar la habitacion se reinician todos los objetos incluso los obtenidos en otra habitacion (aunque sino se duplican los elementos xd)

# Pantallas de Historia
- 3 Diarios de noticias: creacion del asilo, internos y noticia de asesinato.
- Archivo del internado.
Estas pantallas se pasan con el enter.
- Se agrego la pantalla "pantallaVictoria", se necesitarian llaves igual a las habitaciones, puse una de momento, para probar (Es la puerta de arriba en el pasillo)

# General
- Crear boton de reinicio de nivel/habitacion
- Boton de volver al inicio (supongo que no se puede guardar el proceso asi que con una advertencia de que no se guarda)
- Temporizador general para medir la cordura 
- Se creó el archivo coordenadas.wlk para saber las cordenadas actuales en el juego y guiarse.
- Cuando se agarra un item se pone en el inventario

# Botones
- El interactuar con las puertas para ir a otras habitaciones con la E
- Al presionar R se reinicia la habitacion.
- Al presionar I se reinicia todo.
- Al presionar ENTER se reinicia el juego rapido.
- Al presionar C se llega a la lista de controles.
- Al presionar 1, 2, o 3 se usa el objeto de la posicion correspondiente, de arriba siendo el 1, hasta abajo, con el 3.


# Primera Habitacion 
- Dormitorio
Objetos interactuables:
- Silla: La silla debe moverla si su objetivo es llegar a una de las ventanas.
- Cajonera: Interactuar con ella devuelve un papel el cual cuenta un poco mas de su historia y en la esquina inferior se encuentra una de las Letras codigo para la salida final.
- Cama: Subir a la cama libera un Resorte de ella el cual se puede utilizar para alcanzar una llave debajo de la rendija que se encuentra en la habitacion.

# Taller
- Con la puerta de arriba del dormitorio se llega al Taller.
- Se agregaron enemigos al taller, van de arriba a abajo.
- Se puso un item pocion para que al tomarla nos recargue en su totalidad la cordura.
- Tiene una llave tambien.

# Pasillo
- Con la puerta de abajo del dormitorio se llega al pasillo.
- Lo unico interactuable son las puertas que llevan a las habitaciones y la puerta final que necesita un codigo repartido en noticias de diario que se encuentran a lo largo de las habitaciones.
- Cuando se desbloquea una habitacion se puede volver a entrar sin tener que resolver de nuevo el puzzle.

# Habitación de Camillas
- Una de las puertas del pasillo conduce a la habitación de camillas. En esta sala se encuentran tres camillas desordenadas que el jugador puede mover e ir reubicando por la habitación.
- El objetivo consiste en colocar cada una de las camillas sobre las baldosas blancas marcadas en el piso, simulando que la sala vuelve a quedar organizada. Para mover una camilla, el jugador debe interactuar con ella utilizando la tecla E, cargarla y luego dejarla en la posición deseada.

# Habitación de Archivos
- Una vez se entra se puede mover un cajon que tiene una nota debajo, con la que se puede interectuar.
- Es un puzzle donde al interactuar con la nota te dice el orden de las palancas.
- Son 4 niveles y van apareciendo enemigos pasando cada nivel
- Al completar el nivel 2 el cajon soltara una pocion de cordura para recargar la cordura.
- Al completarlo te da una llave.
