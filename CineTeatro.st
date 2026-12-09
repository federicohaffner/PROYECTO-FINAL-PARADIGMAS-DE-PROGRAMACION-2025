<?xml version="1.0"?>

<st-source>
<time-stamp>From VisualWorks(R) Personal Use Edition, 8.2 - Gestion de un Cine/Teatro</time-stamp>


<component-created>
<name>CineTeatro</name> <type>package</type>
</component-created><!-- Package CineTeatro* -->


<class>
<name>AccionCancelada</name>
<environment>Smalltalk</environment>
<super>Core.Error</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars></inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>AccionCancelada</class-id>
<body>Se lanza cuando el usuario cancela un dialogo. La ventana la atrapa en ejecutar: y la accion termina sin mostrar errores.</body>
</comment>

<class>
<name>Persona</name>
<environment>Smalltalk</environment>
<super>Core.Object</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>id nombre dni fechaNacimiento sexo domicilio email celular</inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>Persona</class-id>
<body>Persona que maneja el sistema: clientes, socios, criticos, actores y directores.</body>
</comment>

<class>
<name>Socio</name>
<environment>Smalltalk</environment>
<super>Core.Object</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>id idPersona fechaAlta estado</inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>Socio</class-id>
<body>Socio del cine (estado #activo / #inactivo). Solo los socios activos pueden reservar y tienen 20% de descuento.</body>
</comment>

<class>
<name>Critico</name>
<environment>Smalltalk</environment>
<super>Core.Object</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>id idPersona nombreUsuario fechaAlta</inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>Critico</class-id>
<body>Persona registrada como critico. Puede dejar criticas solo a peliculas.</body>
</comment>

<class>
<name>Critica</name>
<environment>Smalltalk</environment>
<super>Core.Object</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>idCritico resena puntaje</inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>Critica</class-id>
<body>Resena y puntaje (1 a 5) de un critico sobre una pelicula.</body>
</comment>

<class>
<name>ObraArtistica</name>
<environment>Smalltalk</environment>
<super>Core.Object</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>id titulo descripcion duracion clasificacion elenco director estado</inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>ObraArtistica</class-id>
<body>Clase abstracta: lo comun a Pelicula y ObraTeatro. duracion en minutos; director y elenco son ids de Persona; estado #enCartel / #fueraDeCartel.</body>
</comment>

<class>
<name>Pelicula</name>
<environment>Smalltalk</environment>
<super>ObraArtistica</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>criticas</inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>Pelicula</class-id>
<body>Pelicula: se proyecta en salas que permiten peliculas. Es la unica que tiene criticas.</body>
</comment>

<class>
<name>ObraTeatro</name>
<environment>Smalltalk</environment>
<super>ObraArtistica</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars></inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>ObraTeatro</class-id>
<body>Obra de teatro: se presenta en salas que permiten teatro. No admite criticas.</body>
</comment>

<class>
<name>Butaca</name>
<environment>Smalltalk</environment>
<super>Core.Object</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>fila numero posicionX posicionY</inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>Butaca</class-id>
<body>Butaca de una sala: fila (letra), numero y posicion (x, y) en el plano. Se identifica por su codigo, por ejemplo C4.</body>
</comment>

<class>
<name>Sala</name>
<environment>Smalltalk</environment>
<super>Core.Object</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>id nombre permitePeliculas permiteTeatro butacas</inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>Sala</class-id>
<body>Sala del cine/teatro. Contiene sus butacas (composicion: se crean con la sala).</body>
</comment>

<class>
<name>Funcion</name>
<environment>Smalltalk</environment>
<super>Core.Object</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>id idPeliculaObra idSala fecha horaInicio precioEntrada listaReservas listaVentas</inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>Funcion</class-id>
<body>Presentacion de una pelicula/obra en una sala, en una fecha y hora. Guarda sus reservas y sus ventas. Esta agotada cuando todas las butacas de la sala estan reservadas o vendidas.</body>
</comment>

<class>
<name>EstadoReserva</name>
<environment>Smalltalk</environment>
<super>Core.Object</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars></inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>EstadoReserva</class-id>
<body>Patron State: estado de una Reserva. Cada subclase decide que hacer con confirmar: y cancelar:faltando:, asi la Reserva no necesita preguntar en que estado esta.</body>
</comment>

<class>
<name>ReservaPendiente</name>
<environment>Smalltalk</environment>
<super>EstadoReserva</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars></inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>ReservaPendiente</class-id>
<body>Reserva hecha y todavia sin pagar. Se puede pagar (pasa a confirmada) o cancelar sin costo si faltan 24 horas o mas para la funcion.</body>
</comment>

<class>
<name>ReservaConfirmada</name>
<environment>Smalltalk</environment>
<super>EstadoReserva</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars></inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>ReservaConfirmada</class-id>
<body>Reserva cuyas entradas ya se compraron. No se puede volver a pagar ni cancelar.</body>
</comment>

<class>
<name>ReservaCancelada</name>
<environment>Smalltalk</environment>
<super>EstadoReserva</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars></inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>ReservaCancelada</class-id>
<body>Reserva cancelada sin costo. Sus butacas quedan libres.</body>
</comment>

<class>
<name>Reserva</name>
<environment>Smalltalk</environment>
<super>Core.Object</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>id idSocio idFuncion listaButacasReservadas fechaReserva fechaCancelacion estado</inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>Reserva</class-id>
<body>Reserva sin pago de butacas numeradas a nombre de un socio. Su estado es un objeto EstadoReserva (patron State) al que se delegan las transiciones.</body>
</comment>

<class>
<name>Venta</name>
<environment>Smalltalk</environment>
<super>Core.Object</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>id idReserva idFuncion fecha monto medioPago butacasVendidas</inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>Venta</class-id>
<body>Venta de entradas. Directa: idReserva = nil y no se registra la persona. A partir de una reserva: copia sus butacas, tiene el descuento de socio y confirma la reserva. medioPago: #efectivo, #tarjeta o #transferencia.</body>
</comment>

<class>
<name>AdministradorCine</name>
<environment>Smalltalk</environment>
<super>Core.Object</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>personas socios criticos obras salas funciones archivo</inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>AdministradorCine</class-id>
<body>Clase principal del dominio: tiene todas las colecciones, valida las reglas de negocio, hace las transacciones y responde las 10 consultas. Se guarda entero en un unico archivo BOSS (cineTeatro.bos), asi se conservan las referencias entre objetos.</body>
</comment>

<class>
<name>VentanaCine</name>
<environment>Smalltalk</environment>
<super>UI.ApplicationModel</super>
<private>false</private>
<indexed-type>none</indexed-type>
<inst-vars>admin salida</inst-vars>
<class-inst-vars></class-inst-vars>
<imports></imports>
<category>CineTeatro</category>
<attributes>
<package>CineTeatro</package>
</attributes>
</class>

<comment>
<class-id>VentanaCine</class-id>
<body>Interfaz grafica. Solo pide datos y muestra resultados; toda la logica esta en AdministradorCine. Abrir con:  VentanaCine open</body>
</comment>

<methods>
<class-id>Persona class</class-id> <category>instance creation</category>

<body package="CineTeatro" selector="new">new
	^super new initialize</body>

</methods>

<methods>
<class-id>Persona</class-id> <category>initialize-release</category>

<body package="CineTeatro" selector="initialize">initialize
	nombre := ''.
	dni := ''.
	sexo := ''.
	domicilio := ''.
	email := ''.
	celular := ''</body>

</methods>

<methods>
<class-id>Persona</class-id> <category>accessing</category>

<body package="CineTeatro" selector="id">id
	^id</body>

<body package="CineTeatro" selector="id:">id: unId
	id := unId</body>

<body package="CineTeatro" selector="nombre">nombre
	^nombre</body>

<body package="CineTeatro" selector="nombre:">nombre: unNombre
	nombre := unNombre</body>

<body package="CineTeatro" selector="dni">dni
	^dni</body>

<body package="CineTeatro" selector="dni:">dni: unDni
	dni := unDni</body>

<body package="CineTeatro" selector="fechaNacimiento">fechaNacimiento
	^fechaNacimiento</body>

<body package="CineTeatro" selector="fechaNacimiento:">fechaNacimiento: unaFecha
	fechaNacimiento := unaFecha</body>

<body package="CineTeatro" selector="sexo">sexo
	^sexo</body>

<body package="CineTeatro" selector="sexo:">sexo: unSexo
	sexo := unSexo</body>

<body package="CineTeatro" selector="domicilio">domicilio
	^domicilio</body>

<body package="CineTeatro" selector="domicilio:">domicilio: unDomicilio
	domicilio := unDomicilio</body>

<body package="CineTeatro" selector="email">email
	^email</body>

<body package="CineTeatro" selector="email:">email: unEmail
	email := unEmail</body>

<body package="CineTeatro" selector="celular">celular
	^celular</body>

<body package="CineTeatro" selector="celular:">celular: unCelular
	celular := unCelular</body>

</methods>

<methods>
<class-id>Persona</class-id> <category>consultas</category>

<body package="CineTeatro" selector="edadAl:">edadAl: unaFecha
	| edad |
	fechaNacimiento isNil ifTrue: [^nil].
	edad := unaFecha year - fechaNacimiento year.
	(unaFecha monthIndex &lt; fechaNacimiento monthIndex or: [unaFecha monthIndex = fechaNacimiento monthIndex and: [unaFecha dayOfMonth &lt; fechaNacimiento dayOfMonth]])
		ifTrue: [edad := edad - 1].
	^edad</body>

</methods>

<methods>
<class-id>Persona</class-id> <category>printing</category>

<body package="CineTeatro" selector="printOn:">printOn: aStream
	aStream nextPutAll: '#' , id printString , ' ' , nombre , ' (DNI ' , dni , ')'</body>

</methods>

<methods>
<class-id>Socio class</class-id> <category>instance creation</category>

<body package="CineTeatro" selector="new">new
	^super new initialize</body>

</methods>

<methods>
<class-id>Socio class</class-id> <category>constantes</category>

<body package="CineTeatro" selector="porcentajeDescuento">porcentajeDescuento
	^20</body>

</methods>

<methods>
<class-id>Socio</class-id> <category>initialize-release</category>

<body package="CineTeatro" selector="initialize">initialize
	fechaAlta := Date today.
	estado := #activo</body>

</methods>

<methods>
<class-id>Socio</class-id> <category>accessing</category>

<body package="CineTeatro" selector="id">id
	^id</body>

<body package="CineTeatro" selector="id:">id: unId
	id := unId</body>

<body package="CineTeatro" selector="idPersona">idPersona
	^idPersona</body>

<body package="CineTeatro" selector="idPersona:">idPersona: unId
	idPersona := unId</body>

<body package="CineTeatro" selector="fechaAlta">fechaAlta
	^fechaAlta</body>

<body package="CineTeatro" selector="fechaAlta:">fechaAlta: unaFecha
	fechaAlta := unaFecha</body>

<body package="CineTeatro" selector="estado">estado
	^estado</body>

</methods>

<methods>
<class-id>Socio</class-id> <category>estado</category>

<body package="CineTeatro" selector="estaActivo">estaActivo
	^estado = #activo</body>

<body package="CineTeatro" selector="activar">activar
	estado := #activo</body>

<body package="CineTeatro" selector="desactivar">desactivar
	estado := #inactivo</body>

</methods>

<methods>
<class-id>Socio</class-id> <category>calculos</category>

<body package="CineTeatro" selector="aplicarDescuentoA:">aplicarDescuentoA: unMonto
	^unMonto * (100 - self class porcentajeDescuento) / 100</body>

</methods>

<methods>
<class-id>Socio</class-id> <category>printing</category>

<body package="CineTeatro" selector="printOn:">printOn: aStream
	aStream nextPutAll: 'Socio #' , id printString , ' (' , estado asString , ')'</body>

</methods>

<methods>
<class-id>Critico class</class-id> <category>instance creation</category>

<body package="CineTeatro" selector="new">new
	^super new initialize</body>

</methods>

<methods>
<class-id>Critico</class-id> <category>initialize-release</category>

<body package="CineTeatro" selector="initialize">initialize
	nombreUsuario := ''.
	fechaAlta := Date today</body>

</methods>

<methods>
<class-id>Critico</class-id> <category>accessing</category>

<body package="CineTeatro" selector="id">id
	^id</body>

<body package="CineTeatro" selector="id:">id: unId
	id := unId</body>

<body package="CineTeatro" selector="idPersona">idPersona
	^idPersona</body>

<body package="CineTeatro" selector="idPersona:">idPersona: unId
	idPersona := unId</body>

<body package="CineTeatro" selector="nombreUsuario">nombreUsuario
	^nombreUsuario</body>

<body package="CineTeatro" selector="nombreUsuario:">nombreUsuario: unNombre
	nombreUsuario := unNombre</body>

<body package="CineTeatro" selector="fechaAlta">fechaAlta
	^fechaAlta</body>

<body package="CineTeatro" selector="fechaAlta:">fechaAlta: unaFecha
	fechaAlta := unaFecha</body>

</methods>

<methods>
<class-id>Critico</class-id> <category>printing</category>

<body package="CineTeatro" selector="printOn:">printOn: aStream
	aStream nextPutAll: '@' , nombreUsuario</body>

</methods>

<methods>
<class-id>Critica class</class-id> <category>instance creation</category>

<body package="CineTeatro" selector="critico:resena:puntaje:">critico: unIdCritico resena: unTexto puntaje: unPuntaje
	(unPuntaje isInteger and: [unPuntaje between: 1 and: 5]) ifFalse: [^self error: 'El puntaje debe ser un entero entre 1 y 5'].
	^self new
		idCritico: unIdCritico;
		resena: unTexto;
		puntaje: unPuntaje;
		yourself</body>

</methods>

<methods>
<class-id>Critica</class-id> <category>accessing</category>

<body package="CineTeatro" selector="idCritico">idCritico
	^idCritico</body>

<body package="CineTeatro" selector="idCritico:">idCritico: unId
	idCritico := unId</body>

<body package="CineTeatro" selector="resena">resena
	^resena</body>

<body package="CineTeatro" selector="resena:">resena: unTexto
	resena := unTexto</body>

<body package="CineTeatro" selector="puntaje">puntaje
	^puntaje</body>

<body package="CineTeatro" selector="puntaje:">puntaje: unPuntaje
	puntaje := unPuntaje</body>

</methods>

<methods>
<class-id>Critica</class-id> <category>printing</category>

<body package="CineTeatro" selector="printOn:">printOn: aStream
	aStream nextPutAll: puntaje printString , '/5 - ' , resena</body>

</methods>

<methods>
<class-id>ObraArtistica class</class-id> <category>instance creation</category>

<body package="CineTeatro" selector="new">new
	^super new initialize</body>

</methods>

<methods>
<class-id>ObraArtistica</class-id> <category>initialize-release</category>

<body package="CineTeatro" selector="initialize">initialize
	titulo := ''.
	descripcion := ''.
	duracion := 0.
	clasificacion := 'ATP'.
	elenco := OrderedCollection new.
	estado := #enCartel</body>

</methods>

<methods>
<class-id>ObraArtistica</class-id> <category>accessing</category>

<body package="CineTeatro" selector="id">id
	^id</body>

<body package="CineTeatro" selector="id:">id: unId
	id := unId</body>

<body package="CineTeatro" selector="titulo">titulo
	^titulo</body>

<body package="CineTeatro" selector="titulo:">titulo: unTitulo
	titulo := unTitulo</body>

<body package="CineTeatro" selector="descripcion">descripcion
	^descripcion</body>

<body package="CineTeatro" selector="descripcion:">descripcion: unaDescripcion
	descripcion := unaDescripcion</body>

<body package="CineTeatro" selector="duracion">duracion
	^duracion</body>

<body package="CineTeatro" selector="duracion:">duracion: minutos
	duracion := minutos</body>

<body package="CineTeatro" selector="clasificacion">clasificacion
	^clasificacion</body>

<body package="CineTeatro" selector="clasificacion:">clasificacion: unaClasificacion
	clasificacion := unaClasificacion</body>

<body package="CineTeatro" selector="elenco">elenco
	^elenco</body>

<body package="CineTeatro" selector="director">director
	^director</body>

<body package="CineTeatro" selector="director:">director: unIdPersona
	director := unIdPersona</body>

<body package="CineTeatro" selector="estado">estado
	^estado</body>

</methods>

<methods>
<class-id>ObraArtistica</class-id> <category>polimorfismo</category>

<body package="CineTeatro" selector="tipo">tipo
	"#pelicula o #teatro"
	^self subclassResponsibility</body>

<body package="CineTeatro" selector="tipoTexto">tipoTexto
	^self subclassResponsibility</body>

<body package="CineTeatro" selector="puedePresentarseEn:">puedePresentarseEn: unaSala
	^self subclassResponsibility</body>

<body package="CineTeatro" selector="admiteCriticas">admiteCriticas
	^false</body>

</methods>

<methods>
<class-id>ObraArtistica</class-id> <category>estado</category>

<body package="CineTeatro" selector="estaEnCartel">estaEnCartel
	^estado = #enCartel</body>

<body package="CineTeatro" selector="ponerEnCartel">ponerEnCartel
	estado := #enCartel</body>

<body package="CineTeatro" selector="sacarDeCartel">sacarDeCartel
	estado := #fueraDeCartel</body>

</methods>

<methods>
<class-id>ObraArtistica</class-id> <category>elenco</category>

<body package="CineTeatro" selector="agregarAlElenco:">agregarAlElenco: unIdPersona
	(elenco includes: unIdPersona) ifTrue: [^self error: 'La persona ya forma parte del elenco'].
	elenco add: unIdPersona</body>

<body package="CineTeatro" selector="participa:">participa: unIdPersona
	"La persona dirige o actua en la obra"
	^director = unIdPersona or: [elenco includes: unIdPersona]</body>

</methods>

<methods>
<class-id>ObraArtistica</class-id> <category>printing</category>

<body package="CineTeatro" selector="printOn:">printOn: aStream
	aStream nextPutAll: '#' , id printString , ' ' , titulo , ' [' , self tipoTexto , ', ' , duracion printString , ' min, ' , clasificacion , (self estaEnCartel ifTrue: [', en cartel]'] ifFalse: [', fuera de cartel]'])</body>

</methods>

<methods>
<class-id>Pelicula</class-id> <category>initialize-release</category>

<body package="CineTeatro" selector="initialize">initialize
	super initialize.
	criticas := OrderedCollection new</body>

</methods>

<methods>
<class-id>Pelicula</class-id> <category>accessing</category>

<body package="CineTeatro" selector="criticas">criticas
	^criticas</body>

</methods>

<methods>
<class-id>Pelicula</class-id> <category>polimorfismo</category>

<body package="CineTeatro" selector="tipo">tipo
	^#pelicula</body>

<body package="CineTeatro" selector="tipoTexto">tipoTexto
	^'Pelicula'</body>

<body package="CineTeatro" selector="puedePresentarseEn:">puedePresentarseEn: unaSala
	^unaSala permitePeliculas</body>

<body package="CineTeatro" selector="admiteCriticas">admiteCriticas
	^true</body>

</methods>

<methods>
<class-id>Pelicula</class-id> <category>criticas</category>

<body package="CineTeatro" selector="agregarCritica:">agregarCritica: unaCritica
	(criticas anySatisfy: [:c | c idCritico = unaCritica idCritico])
		ifTrue: [^self error: 'Ese critico ya califico esta pelicula'].
	criticas add: unaCritica</body>

<body package="CineTeatro" selector="promedioCriticas">promedioCriticas
	"Si no tiene criticas el promedio es 0 (evita dividir por cero)"
	criticas isEmpty ifTrue: [^0].
	^(criticas inject: 0 into: [:suma :c | suma + c puntaje]) / criticas size</body>

</methods>

<methods>
<class-id>ObraTeatro</class-id> <category>polimorfismo</category>

<body package="CineTeatro" selector="tipo">tipo
	^#teatro</body>

<body package="CineTeatro" selector="tipoTexto">tipoTexto
	^'Obra de teatro'</body>

<body package="CineTeatro" selector="puedePresentarseEn:">puedePresentarseEn: unaSala
	^unaSala permiteTeatro</body>

</methods>

<methods>
<class-id>Butaca class</class-id> <category>instance creation</category>

<body package="CineTeatro" selector="fila:numero:x:y:">fila: unaLetra numero: unNumero x: unX y: unY
	^self new
		fila: unaLetra;
		numero: unNumero;
		posicionX: unX;
		posicionY: unY;
		yourself</body>

</methods>

<methods>
<class-id>Butaca</class-id> <category>accessing</category>

<body package="CineTeatro" selector="fila">fila
	^fila</body>

<body package="CineTeatro" selector="fila:">fila: unaLetra
	fila := unaLetra</body>

<body package="CineTeatro" selector="numero">numero
	^numero</body>

<body package="CineTeatro" selector="numero:">numero: unNumero
	numero := unNumero</body>

<body package="CineTeatro" selector="posicionX">posicionX
	^posicionX</body>

<body package="CineTeatro" selector="posicionX:">posicionX: unX
	posicionX := unX</body>

<body package="CineTeatro" selector="posicionY">posicionY
	^posicionY</body>

<body package="CineTeatro" selector="posicionY:">posicionY: unY
	posicionY := unY</body>

</methods>

<methods>
<class-id>Butaca</class-id> <category>consultas</category>

<body package="CineTeatro" selector="codigo">codigo
	"Ej: C4 = fila C, butaca 4"
	^fila , numero printString</body>

</methods>

<methods>
<class-id>Butaca</class-id> <category>printing</category>

<body package="CineTeatro" selector="printOn:">printOn: aStream
	aStream nextPutAll: self codigo</body>

</methods>

<methods>
<class-id>Sala class</class-id> <category>instance creation</category>

<body package="CineTeatro" selector="new">new
	^super new initialize</body>

</methods>

<methods>
<class-id>Sala</class-id> <category>initialize-release</category>

<body package="CineTeatro" selector="initialize">initialize
	nombre := ''.
	permitePeliculas := false.
	permiteTeatro := false.
	butacas := OrderedCollection new</body>

</methods>

<methods>
<class-id>Sala</class-id> <category>accessing</category>

<body package="CineTeatro" selector="id">id
	^id</body>

<body package="CineTeatro" selector="id:">id: unId
	id := unId</body>

<body package="CineTeatro" selector="nombre">nombre
	^nombre</body>

<body package="CineTeatro" selector="nombre:">nombre: unNombre
	nombre := unNombre</body>

<body package="CineTeatro" selector="permitePeliculas">permitePeliculas
	^permitePeliculas</body>

<body package="CineTeatro" selector="permitePeliculas:">permitePeliculas: unBooleano
	permitePeliculas := unBooleano</body>

<body package="CineTeatro" selector="permiteTeatro">permiteTeatro
	^permiteTeatro</body>

<body package="CineTeatro" selector="permiteTeatro:">permiteTeatro: unBooleano
	permiteTeatro := unBooleano</body>

<body package="CineTeatro" selector="butacas">butacas
	^butacas</body>

</methods>

<methods>
<class-id>Sala</class-id> <category>butacas</category>

<body package="CineTeatro" selector="generarButacasFilas:porFila:">generarButacasFilas: cantFilas porFila: cantPorFila
	"Crea las butacas A1, A2... dejando un pasillo central en el plano"
	| letra x |
	butacas := OrderedCollection new.
	1 to: cantFilas do: [:f |
		letra := String with: (Character value: 64 + f).
		1 to: cantPorFila do: [:n |
			x := n &gt; (cantPorFila // 2) ifTrue: [n + 1] ifFalse: [n].
			butacas add: (Butaca fila: letra numero: n x: x y: f)]]</body>

<body package="CineTeatro" selector="capacidad">capacidad
	^butacas size</body>

<body package="CineTeatro" selector="butacaDeCodigo:">butacaDeCodigo: unCodigo
	^butacas detect: [:b | b codigo = unCodigo asUppercase] ifNone: [nil]</body>

<body package="CineTeatro" selector="planoMarcando:">planoMarcando: codigosOcupados
	"Dibuja el plano con las posiciones (x, y) de las butacas. Ocupadas: XX; libres: su numero."
	| ws maxX maxY |
	butacas isEmpty ifTrue: [^'(sala sin butacas)'].
	ws := WriteStream on: (String new: 500).
	maxX := butacas inject: 0 into: [:m :b | m max: b posicionX].
	maxY := butacas inject: 0 into: [:m :b | m max: b posicionY].
	ws nextPutAll: '    PANTALLA / ESCENARIO'; cr; cr.
	1 to: maxY do: [:y | | fila |
		fila := butacas select: [:b | b posicionY = y].
		fila isEmpty ifFalse: [
			ws nextPutAll: ' ' , fila first fila , '  '.
			1 to: maxX do: [:x | | b |
				b := fila detect: [:each | each posicionX = x] ifNone: [nil].
				b isNil
					ifTrue: [ws nextPutAll: '   ']
					ifFalse: [
						(codigosOcupados includes: b codigo)
							ifTrue: [ws nextPutAll: ' XX']
							ifFalse: [ws nextPutAll: (b numero &lt; 10 ifTrue: ['  '] ifFalse: [' ']) , b numero printString]]].
			ws cr]].
	ws cr; nextPutAll: '  XX = ocupada    nn = libre (numero de butaca)'.
	^ws contents</body>

</methods>

<methods>
<class-id>Sala</class-id> <category>printing</category>

<body package="CineTeatro" selector="tiposPermitidosTexto">tiposPermitidosTexto
	(permitePeliculas and: [permiteTeatro]) ifTrue: [^'peliculas y teatro'].
	^permitePeliculas ifTrue: ['solo peliculas'] ifFalse: ['solo teatro']</body>

<body package="CineTeatro" selector="printOn:">printOn: aStream
	aStream nextPutAll: '#' , id printString , ' ' , nombre , ' (' , self capacidad printString , ' butacas, ' , self tiposPermitidosTexto , ')'</body>

</methods>

<methods>
<class-id>Funcion class</class-id> <category>instance creation</category>

<body package="CineTeatro" selector="new">new
	^super new initialize</body>

</methods>

<methods>
<class-id>Funcion</class-id> <category>initialize-release</category>

<body package="CineTeatro" selector="initialize">initialize
	listaReservas := OrderedCollection new.
	listaVentas := OrderedCollection new</body>

</methods>

<methods>
<class-id>Funcion</class-id> <category>accessing</category>

<body package="CineTeatro" selector="id">id
	^id</body>

<body package="CineTeatro" selector="id:">id: unId
	id := unId</body>

<body package="CineTeatro" selector="idPeliculaObra">idPeliculaObra
	^idPeliculaObra</body>

<body package="CineTeatro" selector="idPeliculaObra:">idPeliculaObra: unId
	idPeliculaObra := unId</body>

<body package="CineTeatro" selector="idSala">idSala
	^idSala</body>

<body package="CineTeatro" selector="idSala:">idSala: unId
	idSala := unId</body>

<body package="CineTeatro" selector="fecha">fecha
	^fecha</body>

<body package="CineTeatro" selector="fecha:">fecha: unaFecha
	fecha := unaFecha</body>

<body package="CineTeatro" selector="horaInicio">horaInicio
	^horaInicio</body>

<body package="CineTeatro" selector="horaInicio:">horaInicio: unaHora
	horaInicio := unaHora</body>

<body package="CineTeatro" selector="precioEntrada">precioEntrada
	^precioEntrada</body>

<body package="CineTeatro" selector="precioEntrada:">precioEntrada: unPrecio
	precioEntrada := unPrecio</body>

<body package="CineTeatro" selector="listaReservas">listaReservas
	^listaReservas</body>

<body package="CineTeatro" selector="listaVentas">listaVentas
	^listaVentas</body>

</methods>

<methods>
<class-id>Funcion</class-id> <category>horarios</category>

<body package="CineTeatro" selector="inicioEnSegundos">inicioEnSegundos
	^fecha asSeconds + horaInicio asSeconds</body>

<body package="CineTeatro" selector="finEnSegundosConDuracion:">finEnSegundosConDuracion: minutos
	^self inicioEnSegundos + (minutos * 60)</body>

<body package="CineTeatro" selector="seSuperponeDesde:hasta:duracion:">seSuperponeDesde: inicioSeg hasta: finSeg duracion: minutos
	"Dos intervalos se pisan si cada uno empieza antes de que termine el otro"
	^inicioSeg &lt; (self finEnSegundosConDuracion: minutos) and: [self inicioEnSegundos &lt; finSeg]</body>

<body package="CineTeatro" selector="segundosHastaInicio:">segundosHastaInicio: ahoraSeg
	^self inicioEnSegundos - ahoraSeg</body>

<body package="CineTeatro" selector="comenzoA:">comenzoA: ahoraSeg
	^ahoraSeg &gt;= self inicioEnSegundos</body>

</methods>

<methods>
<class-id>Funcion</class-id> <category>ocupacion</category>

<body package="CineTeatro" selector="agregarReserva:">agregarReserva: unaReserva
	listaReservas add: unaReserva</body>

<body package="CineTeatro" selector="agregarVenta:">agregarVenta: unaVenta
	listaVentas add: unaVenta</body>

<body package="CineTeatro" selector="reservasPendientes">reservasPendientes
	^listaReservas select: [:r | r estaPendiente]</body>

<body package="CineTeatro" selector="tieneMovimientos">tieneMovimientos
	"Tiene reservas pendientes o ventas (las reservas pagadas ya estan en sus ventas)"
	^self reservasPendientes notEmpty or: [listaVentas notEmpty]</body>

<body package="CineTeatro" selector="codigosOcupados">codigosOcupados
	"Butacas vendidas o reservadas (las reservas pagadas ya estan en sus ventas)"
	| ocupados |
	ocupados := Set new.
	self reservasPendientes do: [:r | ocupados addAll: r codigosButacas].
	listaVentas do: [:v | ocupados addAll: v codigosButacas].
	^ocupados</body>

<body package="CineTeatro" selector="estaOcupada:">estaOcupada: unCodigo
	^self codigosOcupados includes: unCodigo</body>

<body package="CineTeatro" selector="cantidadOcupadas">cantidadOcupadas
	^self codigosOcupados size</body>

<body package="CineTeatro" selector="estaAgotadaCon:">estaAgotadaCon: unaCapacidad
	^self cantidadOcupadas &gt;= unaCapacidad</body>

<body package="CineTeatro" selector="porcentajeOcupacionCon:">porcentajeOcupacionCon: unaCapacidad
	unaCapacidad = 0 ifTrue: [^0].
	^self cantidadOcupadas * 100 / unaCapacidad</body>

</methods>

<methods>
<class-id>Funcion</class-id> <category>printing</category>

<body package="CineTeatro" selector="printOn:">printOn: aStream
	aStream nextPutAll: 'Funcion #' , id printString</body>

</methods>

<methods>
<class-id>EstadoReserva</class-id> <category>transiciones</category>

<body package="CineTeatro" selector="confirmar:">confirmar: unaReserva
	"Se compraron las entradas de la reserva"
	^self subclassResponsibility</body>

<body package="CineTeatro" selector="cancelar:faltando:">cancelar: unaReserva faltando: segundos
	"Cancelar faltando esa cantidad de segundos para la funcion"
	^self subclassResponsibility</body>

</methods>

<methods>
<class-id>EstadoReserva</class-id> <category>consultas</category>

<body package="CineTeatro" selector="nombre">nombre
	^self subclassResponsibility</body>

<body package="CineTeatro" selector="estaPendiente">estaPendiente
	^false</body>

<body package="CineTeatro" selector="estaConfirmada">estaConfirmada
	^false</body>

<body package="CineTeatro" selector="estaCancelada">estaCancelada
	^false</body>

</methods>

<methods>
<class-id>EstadoReserva</class-id> <category>printing</category>

<body package="CineTeatro" selector="printOn:">printOn: aStream
	aStream nextPutAll: self nombre</body>

</methods>

<methods>
<class-id>ReservaPendiente</class-id> <category>transiciones</category>

<body package="CineTeatro" selector="confirmar:">confirmar: unaReserva
	unaReserva estado: ReservaConfirmada new</body>

<body package="CineTeatro" selector="cancelar:faltando:">cancelar: unaReserva faltando: segundos
	segundos &gt;= Reserva segundosLimiteCancelacion
		ifFalse: [^self error: 'Faltan menos de 24 horas para la funcion: la reserva quedo firme, no se puede anular y el socio debe pagarla'].
	unaReserva fechaCancelacion: Timestamp now.
	unaReserva estado: ReservaCancelada new</body>

</methods>

<methods>
<class-id>ReservaPendiente</class-id> <category>consultas</category>

<body package="CineTeatro" selector="nombre">nombre
	^'pendiente'</body>

<body package="CineTeatro" selector="estaPendiente">estaPendiente
	^true</body>

</methods>

<methods>
<class-id>ReservaConfirmada</class-id> <category>transiciones</category>

<body package="CineTeatro" selector="confirmar:">confirmar: unaReserva
	^self error: 'La reserva ya esta pagada'</body>

<body package="CineTeatro" selector="cancelar:faltando:">cancelar: unaReserva faltando: segundos
	^self error: 'No se puede cancelar una reserva ya pagada'</body>

</methods>

<methods>
<class-id>ReservaConfirmada</class-id> <category>consultas</category>

<body package="CineTeatro" selector="nombre">nombre
	^'confirmada'</body>

<body package="CineTeatro" selector="estaConfirmada">estaConfirmada
	^true</body>

</methods>

<methods>
<class-id>ReservaCancelada</class-id> <category>transiciones</category>

<body package="CineTeatro" selector="confirmar:">confirmar: unaReserva
	^self error: 'La reserva esta cancelada: no se puede pagar'</body>

<body package="CineTeatro" selector="cancelar:faltando:">cancelar: unaReserva faltando: segundos
	^self error: 'La reserva ya esta cancelada'</body>

</methods>

<methods>
<class-id>ReservaCancelada</class-id> <category>consultas</category>

<body package="CineTeatro" selector="nombre">nombre
	^'cancelada'</body>

<body package="CineTeatro" selector="estaCancelada">estaCancelada
	^true</body>

</methods>

<methods>
<class-id>Reserva class</class-id> <category>instance creation</category>

<body package="CineTeatro" selector="new">new
	^super new initialize</body>

</methods>

<methods>
<class-id>Reserva class</class-id> <category>constantes</category>

<body package="CineTeatro" selector="segundosLimiteCancelacion">segundosLimiteCancelacion
	"24 horas"
	^86400</body>

</methods>

<methods>
<class-id>Reserva</class-id> <category>initialize-release</category>

<body package="CineTeatro" selector="initialize">initialize
	listaButacasReservadas := OrderedCollection new.
	fechaReserva := Timestamp now.
	estado := ReservaPendiente new</body>

</methods>

<methods>
<class-id>Reserva</class-id> <category>accessing</category>

<body package="CineTeatro" selector="id">id
	^id</body>

<body package="CineTeatro" selector="id:">id: unId
	id := unId</body>

<body package="CineTeatro" selector="idSocio">idSocio
	^idSocio</body>

<body package="CineTeatro" selector="idSocio:">idSocio: unId
	idSocio := unId</body>

<body package="CineTeatro" selector="idFuncion">idFuncion
	^idFuncion</body>

<body package="CineTeatro" selector="idFuncion:">idFuncion: unId
	idFuncion := unId</body>

<body package="CineTeatro" selector="listaButacasReservadas">listaButacasReservadas
	^listaButacasReservadas</body>

<body package="CineTeatro" selector="listaButacasReservadas:">listaButacasReservadas: unasButacas
	listaButacasReservadas := unasButacas asOrderedCollection</body>

<body package="CineTeatro" selector="fechaReserva">fechaReserva
	^fechaReserva</body>

<body package="CineTeatro" selector="fechaCancelacion">fechaCancelacion
	^fechaCancelacion</body>

<body package="CineTeatro" selector="fechaCancelacion:">fechaCancelacion: unTimestamp
	fechaCancelacion := unTimestamp</body>

<body package="CineTeatro" selector="estado">estado
	^estado</body>

<body package="CineTeatro" selector="estado:">estado: unEstadoReserva
	"Lo usan los objetos EstadoReserva para hacer la transicion"
	estado := unEstadoReserva</body>

</methods>

<methods>
<class-id>Reserva</class-id> <category>estado</category>

<body package="CineTeatro" selector="confirmar">confirmar
	"El estado actual decide si se puede pagar"
	estado confirmar: self</body>

<body package="CineTeatro" selector="cancelarFaltando:">cancelarFaltando: segundos
	"El estado actual decide si se puede cancelar"
	estado cancelar: self faltando: segundos</body>

<body package="CineTeatro" selector="puedeCancelarseFaltando:">puedeCancelarseFaltando: segundos
	^self estaPendiente and: [segundos &gt;= self class segundosLimiteCancelacion]</body>

<body package="CineTeatro" selector="estaPendiente">estaPendiente
	^estado estaPendiente</body>

<body package="CineTeatro" selector="estaConfirmada">estaConfirmada
	^estado estaConfirmada</body>

<body package="CineTeatro" selector="estaCancelada">estaCancelada
	^estado estaCancelada</body>

</methods>

<methods>
<class-id>Reserva</class-id> <category>consultas</category>

<body package="CineTeatro" selector="cantidadButacas">cantidadButacas
	^listaButacasReservadas size</body>

<body package="CineTeatro" selector="codigosButacas">codigosButacas
	^listaButacasReservadas collect: [:b | b codigo]</body>

<body package="CineTeatro" selector="textoButacas">textoButacas
	^self codigosButacas inject: '' into: [:texto :c | texto isEmpty ifTrue: [c] ifFalse: [texto , ' ' , c]]</body>

</methods>

<methods>
<class-id>Reserva</class-id> <category>printing</category>

<body package="CineTeatro" selector="printOn:">printOn: aStream
	aStream nextPutAll: 'Reserva #' , id printString , ' [' , self textoButacas , '] ' , estado nombre</body>

</methods>

<methods>
<class-id>Venta class</class-id> <category>instance creation</category>

<body package="CineTeatro" selector="new">new
	^super new initialize</body>

</methods>

<methods>
<class-id>Venta class</class-id> <category>medios de pago</category>

<body package="CineTeatro" selector="mediosDePago">mediosDePago
	^#(#efectivo #tarjeta #transferencia)</body>

<body package="CineTeatro" selector="textoMedio:">textoMedio: unMedio
	unMedio = #efectivo ifTrue: [^'Efectivo'].
	unMedio = #tarjeta ifTrue: [^'Tarjeta de credito'].
	unMedio = #transferencia ifTrue: [^'Transferencia'].
	^'?'</body>

</methods>

<methods>
<class-id>Venta</class-id> <category>initialize-release</category>

<body package="CineTeatro" selector="initialize">initialize
	fecha := Timestamp now.
	monto := 0.
	medioPago := #efectivo.
	butacasVendidas := OrderedCollection new</body>

</methods>

<methods>
<class-id>Venta</class-id> <category>accessing</category>

<body package="CineTeatro" selector="id">id
	^id</body>

<body package="CineTeatro" selector="id:">id: unId
	id := unId</body>

<body package="CineTeatro" selector="idReserva">idReserva
	^idReserva</body>

<body package="CineTeatro" selector="idReserva:">idReserva: unId
	idReserva := unId</body>

<body package="CineTeatro" selector="idFuncion">idFuncion
	^idFuncion</body>

<body package="CineTeatro" selector="idFuncion:">idFuncion: unId
	idFuncion := unId</body>

<body package="CineTeatro" selector="fecha">fecha
	^fecha</body>

<body package="CineTeatro" selector="fecha:">fecha: unTimestamp
	fecha := unTimestamp</body>

<body package="CineTeatro" selector="monto">monto
	^monto</body>

<body package="CineTeatro" selector="monto:">monto: unMonto
	monto := unMonto</body>

<body package="CineTeatro" selector="medioPago">medioPago
	^medioPago</body>

<body package="CineTeatro" selector="medioPago:">medioPago: unMedio
	medioPago := unMedio</body>

<body package="CineTeatro" selector="butacasVendidas">butacasVendidas
	^butacasVendidas</body>

<body package="CineTeatro" selector="butacasVendidas:">butacasVendidas: unasButacas
	butacasVendidas := unasButacas asOrderedCollection</body>

</methods>

<methods>
<class-id>Venta</class-id> <category>consultas</category>

<body package="CineTeatro" selector="esDirecta">esDirecta
	^idReserva isNil</body>

<body package="CineTeatro" selector="esDeSocio">esDeSocio
	"Las reservas solo las hacen socios: una venta con reserva es de un socio"
	^idReserva notNil</body>

<body package="CineTeatro" selector="cantidadEntradas">cantidadEntradas
	^butacasVendidas size</body>

<body package="CineTeatro" selector="codigosButacas">codigosButacas
	^butacasVendidas collect: [:b | b codigo]</body>

<body package="CineTeatro" selector="textoButacas">textoButacas
	^self codigosButacas inject: '' into: [:texto :c | texto isEmpty ifTrue: [c] ifFalse: [texto , ' ' , c]]</body>

<body package="CineTeatro" selector="textoMedioPago">textoMedioPago
	^self class textoMedio: medioPago</body>

</methods>

<methods>
<class-id>Venta</class-id> <category>printing</category>

<body package="CineTeatro" selector="printOn:">printOn: aStream
	aStream nextPutAll: 'Venta #' , id printString , ' [' , self textoButacas , '] ' , monto printString , ' ' , self textoMedioPago</body>

</methods>

<methods>
<class-id>AdministradorCine class</class-id> <category>instance creation</category>

<body package="CineTeatro" selector="new">new
	^super new initialize</body>

<body package="CineTeatro" selector="archivoPorDefecto">archivoPorDefecto
	^'cineTeatro.bos'</body>

<body package="CineTeatro" selector="cargar">cargar
	"Administrador guardado en el archivo por defecto (o uno vacio si todavia no existe)"
	^self enArchivo: self archivoPorDefecto</body>

<body package="CineTeatro" selector="enArchivo:">enArchivo: unNombreArchivo
	"Lee el sistema completo del archivo. Si no existe (primer uso) o esta danado, empieza vacio."
	| admin |
	admin := nil.
	unNombreArchivo asFilename exists ifTrue: [
		admin := [self leerDe: unNombreArchivo]
			on: Error
			do: [:e |
				Transcript cr; show: 'No se pudo leer ' , unNombreArchivo , ': ' , e description.
				e return: nil]].
	(admin isKindOf: self) ifFalse: [admin := self new].
	admin archivo: unNombreArchivo.
	^admin</body>

<body package="CineTeatro" selector="leerDe:">leerDe: unNombreArchivo
	"El stream se cierra siempre, aunque el archivo este danado"
	| stream bos |
	stream := unNombreArchivo asFilename readStream.
	^[bos := BinaryObjectStorage onOld: stream.
	  bos next]
		ensure: [bos isNil ifTrue: [stream close] ifFalse: [bos close]]</body>

</methods>

<methods>
<class-id>AdministradorCine</class-id> <category>initialize-release</category>

<body package="CineTeatro" selector="initialize">initialize
	archivo := self class archivoPorDefecto.
	self vaciar</body>

<body package="CineTeatro" selector="vaciar">vaciar
	personas := OrderedCollection new.
	socios := OrderedCollection new.
	criticos := OrderedCollection new.
	obras := OrderedCollection new.
	salas := OrderedCollection new.
	funciones := OrderedCollection new</body>

</methods>

<methods>
<class-id>AdministradorCine</class-id> <category>accessing</category>

<body package="CineTeatro" selector="personas">personas
	^personas</body>

<body package="CineTeatro" selector="socios">socios
	^socios</body>

<body package="CineTeatro" selector="criticos">criticos
	^criticos</body>

<body package="CineTeatro" selector="obras">obras
	^obras</body>

<body package="CineTeatro" selector="salas">salas
	^salas</body>

<body package="CineTeatro" selector="funciones">funciones
	^funciones</body>

<body package="CineTeatro" selector="archivo">archivo
	^archivo</body>

<body package="CineTeatro" selector="archivo:">archivo: unNombreArchivo
	archivo := unNombreArchivo</body>

</methods>

<methods>
<class-id>AdministradorCine</class-id> <category>persistencia</category>

<body package="CineTeatro" selector="guardar">guardar
	"Guarda el sistema completo en un unico archivo BOSS. El stream se cierra siempre."
	| stream bos |
	[stream := archivo asFilename writeStream.
	 [bos := BinaryObjectStorage onNew: stream.
	  bos nextPut: self]
		ensure: [bos isNil ifTrue: [stream close] ifFalse: [bos close]]]
			on: Error
			do: [:e | self error: 'No se pudieron guardar los datos en disco: ' , e description]</body>

</methods>

<methods>
<class-id>AdministradorCine</class-id> <category>auxiliares</category>

<body package="CineTeatro" selector="ahoraEnSegundos">ahoraEnSegundos
	"Hora real del sistema"
	^Timestamp now asSeconds</body>

<body package="CineTeatro" selector="segundosDe:hora:">segundosDe: unaFecha hora: unaHora
	^unaFecha asSeconds + unaHora asSeconds</body>

<body package="CineTeatro" selector="siguienteIdEn:">siguienteIdEn: unaColeccion
	^(unaColeccion inject: 0 into: [:max :e | max max: e id]) + 1</body>

<body package="CineTeatro" selector="registrar:en:">registrar: unElemento en: unaColeccion
	"Agrega el elemento controlando que su id no este repetido"
	(unaColeccion anySatisfy: [:e | e id = unElemento id])
		ifTrue: [^self error: 'Ya existe un registro con id ' , unElemento id printString].
	unaColeccion add: unElemento.
	^unElemento</body>

<body package="CineTeatro" selector="buscar:en:nombre:">buscar: unId en: unaColeccion nombre: unNombre
	^unaColeccion detect: [:e | e id = unId] ifNone: [self error: 'No existe ' , unNombre , ' con id ' , unId printString]</body>

<body package="CineTeatro" selector="opcional:">opcional: unTexto
	^unTexto isNil ifTrue: [''] ifFalse: [unTexto trimSeparators]</body>

<body package="CineTeatro" selector="todasLasReservas">todasLasReservas
	^funciones inject: OrderedCollection new into: [:todas :f | todas addAll: f listaReservas; yourself]</body>

<body package="CineTeatro" selector="todasLasVentas">todasLasVentas
	^funciones inject: OrderedCollection new into: [:todas :f | todas addAll: f listaVentas; yourself]</body>

<body package="CineTeatro" selector="ordenarFunciones:">ordenarFunciones: unaColeccion
	^(unaColeccion asSortedCollection: [:a :b | a inicioEnSegundos &lt;= b inicioEnSegundos]) asOrderedCollection</body>

<body package="CineTeatro" selector="textoFuncion:">textoFuncion: unaFuncion
	^'#' , unaFuncion id printString , ' "' , (self obraDe: unaFuncion) titulo , '" del ' , unaFuncion fecha printString , ' a las ' , unaFuncion horaInicio printString</body>

</methods>

<methods>
<class-id>AdministradorCine</class-id> <category>busquedas</category>

<body package="CineTeatro" selector="personaId:">personaId: unId
	^self buscar: unId en: personas nombre: 'una persona'</body>

<body package="CineTeatro" selector="personaConDni:">personaConDni: unDni
	^personas detect: [:p | p dni = unDni] ifNone: [nil]</body>

<body package="CineTeatro" selector="socioId:">socioId: unId
	^self buscar: unId en: socios nombre: 'un socio'</body>

<body package="CineTeatro" selector="socioDePersona:">socioDePersona: unIdPersona
	^socios detect: [:s | s idPersona = unIdPersona] ifNone: [nil]</body>

<body package="CineTeatro" selector="criticoId:">criticoId: unId
	^self buscar: unId en: criticos nombre: 'un critico'</body>

<body package="CineTeatro" selector="obraId:">obraId: unId
	^self buscar: unId en: obras nombre: 'una pelicula/obra'</body>

<body package="CineTeatro" selector="salaId:">salaId: unId
	^self buscar: unId en: salas nombre: 'una sala'</body>

<body package="CineTeatro" selector="funcionId:">funcionId: unId
	^self buscar: unId en: funciones nombre: 'una funcion'</body>

<body package="CineTeatro" selector="reservaId:">reservaId: unId
	^self buscar: unId en: self todasLasReservas nombre: 'una reserva'</body>

<body package="CineTeatro" selector="obraDe:">obraDe: unaFuncion
	^self obraId: unaFuncion idPeliculaObra</body>

<body package="CineTeatro" selector="salaDe:">salaDe: unaFuncion
	^self salaId: unaFuncion idSala</body>

<body package="CineTeatro" selector="capacidadDe:">capacidadDe: unaFuncion
	^(self salaDe: unaFuncion) capacidad</body>

<body package="CineTeatro" selector="estaAgotada:">estaAgotada: unaFuncion
	^unaFuncion estaAgotadaCon: (self capacidadDe: unaFuncion)</body>

<body package="CineTeatro" selector="nombreDePersona:">nombreDePersona: unIdPersona
	unIdPersona isNil ifTrue: [^'-'].
	^(personas detect: [:p | p id = unIdPersona] ifNone: [nil])
		ifNil: ['(persona ' , unIdPersona printString , ')']
		ifNotNil: [:p | p nombre]</body>

<body package="CineTeatro" selector="nombreDeSocio:">nombreDeSocio: unIdSocio
	| socio |
	socio := socios detect: [:s | s id = unIdSocio] ifNone: [nil].
	socio isNil ifTrue: [^'(socio ' , unIdSocio printString , ')'].
	^self nombreDePersona: socio idPersona</body>

<body package="CineTeatro" selector="sociosActivos">sociosActivos
	^socios select: [:s | s estaActivo]</body>

<body package="CineTeatro" selector="obrasEnCartel">obrasEnCartel
	^obras select: [:o | o estaEnCartel]</body>

<body package="CineTeatro" selector="funcionesDisponibles">funcionesDisponibles
	"Funciones que todavia no empezaron y tienen butacas libres (para reservar o vender)"
	| ahora |
	ahora := self ahoraEnSegundos.
	^self ordenarFunciones: (funciones reject: [:f | (f comenzoA: ahora) or: [self estaAgotada: f]])</body>

<body package="CineTeatro" selector="reservasPendientes">reservasPendientes
	^self todasLasReservas select: [:r | r estaPendiente]</body>

<body package="CineTeatro" selector="esCancelable:">esCancelable: unaReserva
	^unaReserva puedeCancelarseFaltando: ((self funcionId: unaReserva idFuncion) segundosHastaInicio: self ahoraEnSegundos)</body>

</methods>

<methods>
<class-id>AdministradorCine</class-id> <category>validaciones</category>

<body package="CineTeatro" selector="validarTexto:campo:">validarTexto: unTexto campo: unCampo
	"Rechaza textos vacios en campos obligatorios"
	(unTexto isNil or: [unTexto trimSeparators isEmpty]) ifTrue: [^self error: 'El campo ' , unCampo , ' es obligatorio'].
	^unTexto trimSeparators</body>

<body package="CineTeatro" selector="validarNombre:">validarNombre: unNombre
	"Nombre y apellido: al menos dos palabras, solo letras y cada palabra con mayuscula
	 (salvo conectores como de o del). Devuelve el texto con un solo espacio entre palabras."
	| palabras |
	palabras := ((self validarTexto: unNombre campo: 'nombre y apellido') tokensBasedOn: Character space) reject: [:p | p isEmpty].
	palabras do: [:p |
		(p allSatisfy: [:c | c isLetter or: [c = $']]) ifFalse: [^self error: 'El nombre y apellido solo pueden contener letras'].
		(p first isUppercase or: [self conectores includes: p]) ifFalse: [^self error: 'Cada palabra del nombre y apellido debe empezar con mayuscula: ' , p]].
	(palabras reject: [:p | self conectores includes: p]) size &gt;= 2 ifFalse: [^self error: 'Ingrese nombre y apellido (por ejemplo: Laura Gomez)'].
	((self conectores includes: palabras first) or: [self conectores includes: palabras last])
		ifTrue: [^self error: 'El nombre y apellido no puede empezar ni terminar con de, del, la, las, los o y'].
	^palabras inject: '' into: [:texto :p | texto isEmpty ifTrue: [p] ifFalse: [texto , ' ' , p]]</body>

<body package="CineTeatro" selector="conectores">conectores
	^#('de' 'del' 'la' 'las' 'los' 'y')</body>

<body package="CineTeatro" selector="validarDni:">validarDni: unDni
	| dni |
	dni := self validarTexto: unDni campo: 'DNI'.
	(dni allSatisfy: [:c | c isDigit]) ifFalse: [^self error: 'El DNI debe ser numerico (sin puntos)'].
	(dni size between: 7 and: 8) ifFalse: [^self error: 'El DNI debe tener 7 u 8 digitos'].
	^dni</body>

<body package="CineTeatro" selector="validarDniNuevo:">validarDniNuevo: unDni
	| dni |
	dni := self validarDni: unDni.
	(self personaConDni: dni) isNil ifFalse: [^self error: 'Ya existe una persona con DNI ' , dni].
	^dni</body>

<body package="CineTeatro" selector="validarFechaNacimiento:">validarFechaNacimiento: unaFecha
	unaFecha isNil ifTrue: [^self error: 'La fecha de nacimiento es obligatoria'].
	unaFecha &gt; Date today ifTrue: [^self error: 'La fecha de nacimiento no puede ser futura'].
	^unaFecha</body>

<body package="CineTeatro" selector="validarSexo:">validarSexo: unSexo
	(unSexo notNil and: [#('F' 'M' 'X') includes: unSexo asUppercase]) ifFalse: [^self error: 'Sexo invalido (F, M o X)'].
	^unSexo asUppercase</body>

<body package="CineTeatro" selector="validarCelular:">validarCelular: unCelular
	"Es opcional, pero si se ingresa debe tener solo numeros"
	| celular |
	celular := self opcional: unCelular.
	(celular allSatisfy: [:c | c isDigit]) ifFalse: [^self error: 'El celular solo puede contener numeros (sin espacios ni guiones)'].
	^celular</body>

<body package="CineTeatro" selector="validarUsuarioNuevo:">validarUsuarioNuevo: unUsuario
	| usuario |
	usuario := self validarTexto: unUsuario campo: 'nombre de usuario'.
	(criticos anySatisfy: [:c | c nombreUsuario = usuario]) ifTrue: [^self error: 'El nombre de usuario ya existe'].
	^usuario</body>

<body package="CineTeatro" selector="validarPuntaje:">validarPuntaje: unPuntaje
	(unPuntaje isInteger and: [unPuntaje between: 1 and: 5]) ifFalse: [^self error: 'El puntaje debe ser un entero entre 1 y 5'].
	^unPuntaje</body>

<body package="CineTeatro" selector="validarDuracion:">validarDuracion: minutos
	(minutos isInteger and: [minutos &gt; 0]) ifFalse: [^self error: 'La duracion debe ser un entero mayor a cero'].
	^minutos</body>

<body package="CineTeatro" selector="clasificaciones">clasificaciones
	^#('ATP' '+13' '+16' '+18')</body>

<body package="CineTeatro" selector="validarNombreSalaNuevo:">validarNombreSalaNuevo: unNombre
	| nombre |
	nombre := self validarTexto: unNombre campo: 'nombre de la sala'.
	(salas anySatisfy: [:s | s nombre = nombre]) ifTrue: [^self error: 'Ya existe una sala con ese nombre'].
	^nombre</body>

<body package="CineTeatro" selector="validarFilas:">validarFilas: cantFilas
	(cantFilas isInteger and: [cantFilas between: 1 and: 26]) ifFalse: [^self error: 'La cantidad de filas debe estar entre 1 y 26 (A..Z)'].
	^cantFilas</body>

<body package="CineTeatro" selector="validarButacasPorFila:">validarButacasPorFila: cantPorFila
	(cantPorFila isInteger and: [cantPorFila between: 1 and: 40]) ifFalse: [^self error: 'Las butacas por fila deben estar entre 1 y 40'].
	^cantPorFila</body>

<body package="CineTeatro" selector="validarPermitePeliculas:teatro:">validarPermitePeliculas: pelis teatro: teatro
	(pelis or: [teatro]) ifFalse: [^self error: 'La sala debe permitir peliculas, teatro o ambos']</body>

<body package="CineTeatro" selector="validarPrecio:">validarPrecio: unPrecio
	((unPrecio isKindOf: Number) and: [unPrecio &gt; 0]) ifFalse: [^self error: 'El precio de la entrada debe ser un numero mayor a cero'].
	^unPrecio</body>

<body package="CineTeatro" selector="validarFechaFuncion:">validarFechaFuncion: unaFecha
	unaFecha isNil ifTrue: [^self error: 'Debe indicar la fecha de la funcion'].
	unaFecha &lt; Date today ifTrue: [^self error: 'No se puede programar una funcion en una fecha pasada'].
	^unaFecha</body>

<body package="CineTeatro" selector="validarHorarioObra:sala:fecha:hora:">validarHorarioObra: unIdObra sala: unIdSala fecha: unaFecha hora: unaHora
	"La funcion no puede empezar en el pasado ni superponerse con otra funcion de la misma sala"
	| obra inicio fin conflictos |
	obra := self obraId: unIdObra.
	self validarFechaFuncion: unaFecha.
	unaHora isNil ifTrue: [^self error: 'Debe indicar la hora de la funcion'].
	inicio := self segundosDe: unaFecha hora: unaHora.
	inicio &gt; self ahoraEnSegundos ifFalse: [^self error: 'No se puede programar una funcion en el pasado'].
	fin := inicio + (obra duracion * 60).
	conflictos := self funcionesEnSala: unIdSala desde: inicio hasta: fin.
	conflictos isEmpty ifFalse: [^self error: 'La sala no esta libre en ese horario: se superpone con la funcion ' , (self textoFuncion: conflictos first)].
	^unaHora</body>

<body package="CineTeatro" selector="validarFuncionDisponible:">validarFuncionDisponible: unaFuncion
	(unaFuncion comenzoA: self ahoraEnSegundos) ifTrue: [^self error: 'La funcion ya comenzo o finalizo'].
	(self estaAgotada: unaFuncion) ifTrue: [^self error: 'La funcion esta agotada']</body>

<body package="CineTeatro" selector="butacas:paraFuncion:">butacas: unosCodigos paraFuncion: unaFuncion
	"Controla los codigos ingresados y devuelve las butacas de la sala"
	| sala codigos |
	sala := self salaDe: unaFuncion.
	codigos := unosCodigos collect: [:c | c asUppercase].
	codigos isEmpty ifTrue: [^self error: 'Debe indicar al menos una butaca'].
	codigos asSet size = codigos size ifFalse: [^self error: 'Hay butacas repetidas'].
	^codigos collect: [:c | | b |
		b := sala butacaDeCodigo: c.
		b isNil ifTrue: [^self error: 'La butaca ' , c , ' no existe en la sala ' , sala nombre].
		(unaFuncion estaOcupada: c) ifTrue: [^self error: 'La butaca ' , c , ' ya esta reservada o vendida'].
		b]</body>

<body package="CineTeatro" selector="validarMedioPago:">validarMedioPago: unMedio
	(Venta mediosDePago includes: unMedio) ifFalse: [^self error: 'Medio de pago invalido: debe ser efectivo, tarjeta o transferencia']</body>

<body package="CineTeatro" selector="validarDesde:hasta:">validarDesde: unaFecha hasta: otraFecha
	(unaFecha isNil or: [otraFecha isNil]) ifTrue: [^self error: 'Debe indicar las dos fechas'].
	unaFecha &gt; otraFecha ifTrue: [^self error: 'La fecha hasta no puede ser anterior a la fecha desde'].
	^otraFecha</body>

<body package="CineTeatro" selector="validarDesde:hora:hasta:hora:">validarDesde: fecha1 hora: hora1 hasta: fecha2 hora: hora2
	(self segundosDe: fecha2 hora: hora2) &gt; (self segundosDe: fecha1 hora: hora1)
		ifFalse: [^self error: 'El fin del intervalo debe ser posterior al inicio'].
	^hora2</body>

</methods>

<methods>
<class-id>AdministradorCine</class-id> <category>gestion personas</category>

<body package="CineTeatro" selector="altaPersonaNombre:dni:fechaNacimiento:sexo:domicilio:email:celular:">altaPersonaNombre: unNombre dni: unDni fechaNacimiento: unaFecha sexo: unSexo domicilio: unDomicilio email: unEmail celular: unCelular
	| persona |
	persona := Persona new
		id: (self siguienteIdEn: personas);
		nombre: (self validarNombre: unNombre);
		dni: (self validarDniNuevo: unDni);
		fechaNacimiento: (self validarFechaNacimiento: unaFecha);
		sexo: (self validarSexo: unSexo);
		domicilio: (self opcional: unDomicilio);
		email: (self opcional: unEmail);
		celular: (self validarCelular: unCelular);
		yourself.
	self registrar: persona en: personas.
	self guardar.
	^persona</body>

<body package="CineTeatro" selector="modificarPersona:nombre:domicilio:email:celular:">modificarPersona: unId nombre: unNombre domicilio: unDomicilio email: unEmail celular: unCelular
	| persona nombre celular |
	persona := self personaId: unId.
	nombre := self validarNombre: unNombre.
	celular := self validarCelular: unCelular.
	persona
		nombre: nombre;
		domicilio: (self opcional: unDomicilio);
		email: (self opcional: unEmail);
		celular: celular.
	self guardar.
	^persona</body>

<body package="CineTeatro" selector="bajaPersona:">bajaPersona: unId
	"Solo se puede eliminar una persona que no sea socio, critico ni participe de una pelicula/obra"
	| persona |
	persona := self personaId: unId.
	(self socioDePersona: unId) isNil ifFalse: [^self error: 'No se puede eliminar: la persona es socio (puede darlo de baja como socio)'].
	(criticos anySatisfy: [:c | c idPersona = unId]) ifTrue: [^self error: 'No se puede eliminar: la persona esta registrada como critico'].
	(obras anySatisfy: [:o | o participa: unId]) ifTrue: [^self error: 'No se puede eliminar: la persona dirige o actua en una pelicula/obra'].
	personas remove: persona.
	self guardar.
	^persona</body>

</methods>

<methods>
<class-id>AdministradorCine</class-id> <category>gestion socios</category>

<body package="CineTeatro" selector="altaSocioPersona:">altaSocioPersona: unIdPersona
	| persona existente socio |
	persona := self personaId: unIdPersona.
	existente := self socioDePersona: unIdPersona.
	existente isNil ifFalse: [
		existente estaActivo
			ifTrue: [^self error: persona nombre , ' ya es socio activo']
			ifFalse: [^self error: persona nombre , ' es socio inactivo: use Reactivar socio']].
	socio := Socio new
		id: (self siguienteIdEn: socios);
		idPersona: unIdPersona;
		yourself.
	self registrar: socio en: socios.
	self guardar.
	^socio</body>

<body package="CineTeatro" selector="darDeBajaSocio:">darDeBajaSocio: unIdSocio
	| socio |
	socio := self socioId: unIdSocio.
	socio estaActivo ifFalse: [^self error: 'El socio ya esta inactivo'].
	socio desactivar.
	self guardar.
	^socio</body>

<body package="CineTeatro" selector="reactivarSocio:">reactivarSocio: unIdSocio
	| socio |
	socio := self socioId: unIdSocio.
	socio estaActivo ifTrue: [^self error: 'El socio ya esta activo'].
	socio activar.
	self guardar.
	^socio</body>

</methods>

<methods>
<class-id>AdministradorCine</class-id> <category>gestion criticos</category>

<body package="CineTeatro" selector="altaCriticoPersona:usuario:">altaCriticoPersona: unIdPersona usuario: unUsuario
	| critico |
	self personaId: unIdPersona.
	(criticos anySatisfy: [:c | c idPersona = unIdPersona]) ifTrue: [^self error: 'La persona ya esta registrada como critico'].
	critico := Critico new
		id: (self siguienteIdEn: criticos);
		idPersona: unIdPersona;
		nombreUsuario: (self validarUsuarioNuevo: unUsuario);
		yourself.
	self registrar: critico en: criticos.
	self guardar.
	^critico</body>

<body package="CineTeatro" selector="registrarCriticaDe:pelicula:resena:puntaje:">registrarCriticaDe: unIdCritico pelicula: unIdObra resena: unTexto puntaje: unPuntaje
	| obra critica |
	self criticoId: unIdCritico.
	obra := self obraId: unIdObra.
	obra admiteCriticas ifFalse: [^self error: 'Las obras de teatro no admiten criticas'].
	critica := Critica
		critico: unIdCritico
		resena: (self validarTexto: unTexto campo: 'resena')
		puntaje: (self validarPuntaje: unPuntaje).
	obra agregarCritica: critica.
	self guardar.
	^critica</body>

</methods>

<methods>
<class-id>AdministradorCine</class-id> <category>gestion obras</category>

<body package="CineTeatro" selector="registrarObra:titulo:descripcion:duracion:clasificacion:director:">registrarObra: unaObra titulo: unTitulo descripcion: unaDescripcion duracion: minutos clasificacion: unaClasificacion director: unIdDirector
	(self clasificaciones includes: unaClasificacion) ifFalse: [^self error: 'Clasificacion invalida (ATP, +13, +16 o +18)'].
	unIdDirector isNil ifFalse: [self personaId: unIdDirector].
	unaObra
		id: (self siguienteIdEn: obras);
		titulo: (self validarTexto: unTitulo campo: 'titulo');
		descripcion: (self opcional: unaDescripcion);
		duracion: (self validarDuracion: minutos);
		clasificacion: unaClasificacion;
		director: unIdDirector.
	self registrar: unaObra en: obras.
	self guardar.
	^unaObra</body>

<body package="CineTeatro" selector="altaPeliculaTitulo:descripcion:duracion:clasificacion:director:">altaPeliculaTitulo: unTitulo descripcion: unaDescripcion duracion: minutos clasificacion: unaClasificacion director: unIdDirector
	^self registrarObra: Pelicula new titulo: unTitulo descripcion: unaDescripcion duracion: minutos clasificacion: unaClasificacion director: unIdDirector</body>

<body package="CineTeatro" selector="altaObraTeatroTitulo:descripcion:duracion:clasificacion:director:">altaObraTeatroTitulo: unTitulo descripcion: unaDescripcion duracion: minutos clasificacion: unaClasificacion director: unIdDirector
	^self registrarObra: ObraTeatro new titulo: unTitulo descripcion: unaDescripcion duracion: minutos clasificacion: unaClasificacion director: unIdDirector</body>

<body package="CineTeatro" selector="agregarAlElenco:obra:">agregarAlElenco: unIdPersona obra: unIdObra
	| obra |
	self personaId: unIdPersona.
	obra := self obraId: unIdObra.
	obra agregarAlElenco: unIdPersona.
	self guardar.
	^obra</body>

<body package="CineTeatro" selector="ponerEnCartel:">ponerEnCartel: unIdObra
	| obra |
	obra := self obraId: unIdObra.
	obra ponerEnCartel.
	self guardar.
	^obra</body>

<body package="CineTeatro" selector="sacarDeCartel:">sacarDeCartel: unIdObra
	| obra |
	obra := self obraId: unIdObra.
	obra sacarDeCartel.
	self guardar.
	^obra</body>

</methods>

<methods>
<class-id>AdministradorCine</class-id> <category>gestion salas</category>

<body package="CineTeatro" selector="altaSalaNombre:filas:butacasPorFila:permitePeliculas:permiteTeatro:">altaSalaNombre: unNombre filas: cantFilas butacasPorFila: cantPorFila permitePeliculas: pelis permiteTeatro: teatro
	| sala |
	self validarFilas: cantFilas.
	self validarButacasPorFila: cantPorFila.
	self validarPermitePeliculas: pelis teatro: teatro.
	sala := Sala new
		id: (self siguienteIdEn: salas);
		nombre: (self validarNombreSalaNuevo: unNombre);
		permitePeliculas: pelis;
		permiteTeatro: teatro;
		yourself.
	sala generarButacasFilas: cantFilas porFila: cantPorFila.
	self registrar: sala en: salas.
	self guardar.
	^sala</body>

</methods>

<methods>
<class-id>AdministradorCine</class-id> <category>gestion funciones</category>

<body package="CineTeatro" selector="programarFuncionObra:sala:fecha:hora:precio:">programarFuncionObra: unIdObra sala: unIdSala fecha: unaFecha hora: unaHora precio: unPrecio
	| obra sala funcion |
	obra := self obraId: unIdObra.
	sala := self salaId: unIdSala.
	obra estaEnCartel ifFalse: [^self error: 'Solo se pueden programar funciones de peliculas/obras en cartel'].
	(obra puedePresentarseEn: sala) ifFalse: [^self error: 'La sala ' , sala nombre , ' no admite ' , obra tipoTexto].
	self validarHorarioObra: unIdObra sala: unIdSala fecha: unaFecha hora: unaHora.
	self validarPrecio: unPrecio.
	funcion := Funcion new
		id: (self siguienteIdEn: funciones);
		idPeliculaObra: unIdObra;
		idSala: unIdSala;
		fecha: unaFecha;
		horaInicio: unaHora;
		precioEntrada: unPrecio;
		yourself.
	self registrar: funcion en: funciones.
	self guardar.
	^funcion</body>

<body package="CineTeatro" selector="eliminarFuncion:">eliminarFuncion: unIdFuncion
	"Solo se puede eliminar una funcion sin reservas pendientes ni ventas"
	| funcion |
	funcion := self funcionId: unIdFuncion.
	funcion tieneMovimientos ifTrue: [^self error: 'No se puede eliminar: la funcion tiene reservas pendientes o entradas vendidas'].
	funciones remove: funcion.
	self guardar.
	^funcion</body>

<body package="CineTeatro" selector="modificarPrecio:funcion:">modificarPrecio: unPrecio funcion: unIdFuncion
	| funcion |
	funcion := self funcionId: unIdFuncion.
	(funcion comenzoA: self ahoraEnSegundos) ifTrue: [^self error: 'No se puede cambiar el precio de una funcion que ya comenzo'].
	funcion precioEntrada: (self validarPrecio: unPrecio).
	self guardar.
	^funcion</body>

</methods>

<methods>
<class-id>AdministradorCine</class-id> <category>transacciones</category>

<body package="CineTeatro" selector="reservarSocio:funcion:butacas:">reservarSocio: unIdSocio funcion: unIdFuncion butacas: unosCodigos
	| socio funcion reserva |
	socio := self socioId: unIdSocio.
	socio estaActivo ifFalse: [^self error: 'Solo los socios activos pueden reservar'].
	funcion := self funcionId: unIdFuncion.
	self validarFuncionDisponible: funcion.
	reserva := Reserva new
		id: (self siguienteIdEn: self todasLasReservas);
		idSocio: unIdSocio;
		idFuncion: unIdFuncion;
		listaButacasReservadas: (self butacas: unosCodigos paraFuncion: funcion);
		yourself.
	funcion agregarReserva: reserva.
	self guardar.
	^reserva</body>

<body package="CineTeatro" selector="cancelarReserva:">cancelarReserva: unIdReserva
	"El estado de la reserva decide: solo una pendiente con 24 horas o mas de anticipacion se cancela"
	| reserva funcion |
	reserva := self reservaId: unIdReserva.
	funcion := self funcionId: reserva idFuncion.
	reserva cancelarFaltando: (funcion segundosHastaInicio: self ahoraEnSegundos).
	self guardar.
	^reserva</body>

<body package="CineTeatro" selector="montoReserva:">montoReserva: unaReserva
	"Precio de las entradas con el descuento de socio"
	| funcion |
	funcion := self funcionId: unaReserva idFuncion.
	^(self socioId: unaReserva idSocio) aplicarDescuentoA: funcion precioEntrada * unaReserva cantidadButacas</body>

<body package="CineTeatro" selector="venderReserva:medioPago:">venderReserva: unIdReserva medioPago: unMedio
	"Venta a partir de una reserva pendiente: mismas butacas, descuento de socio y la reserva queda confirmada"
	| reserva funcion venta |
	self validarMedioPago: unMedio.
	reserva := self reservaId: unIdReserva.
	funcion := self funcionId: reserva idFuncion.
	reserva confirmar.
	venta := Venta new
		id: (self siguienteIdEn: self todasLasVentas);
		idReserva: reserva id;
		idFuncion: funcion id;
		medioPago: unMedio;
		butacasVendidas: reserva listaButacasReservadas copy;
		monto: (self montoReserva: reserva);
		yourself.
	funcion agregarVenta: venta.
	self guardar.
	^venta</body>

<body package="CineTeatro" selector="venderFuncion:butacas:medioPago:">venderFuncion: unIdFuncion butacas: unosCodigos medioPago: unMedio
	"Venta directa: no se registra la persona y no hay reserva"
	| funcion butacas venta |
	self validarMedioPago: unMedio.
	funcion := self funcionId: unIdFuncion.
	self validarFuncionDisponible: funcion.
	butacas := self butacas: unosCodigos paraFuncion: funcion.
	venta := Venta new
		id: (self siguienteIdEn: self todasLasVentas);
		idReserva: nil;
		idFuncion: funcion id;
		medioPago: unMedio;
		butacasVendidas: butacas;
		monto: funcion precioEntrada * butacas size;
		yourself.
	funcion agregarVenta: venta.
	self guardar.
	^venta</body>

</methods>

<methods>
<class-id>AdministradorCine</class-id> <category>consultas</category>

<body package="CineTeatro" selector="funcionesEnSala:desde:hasta:">funcionesEnSala: unIdSala desde: inicioSeg hasta: finSeg
	"Funciones de la sala que se superponen con el intervalo"
	^self ordenarFunciones: (funciones select: [:f |
		f idSala = unIdSala and: [f seSuperponeDesde: inicioSeg hasta: finSeg duracion: (self obraDe: f) duracion]])</body>

<body package="CineTeatro" selector="salaLibre:desde:hora:hasta:hora:">salaLibre: unIdSala desde: fecha1 hora: hora1 hasta: fecha2 hora: hora2
	"Consulta 1: la sala esta libre entre esas fechas y horarios?"
	self salaId: unIdSala.
	self validarDesde: fecha1 hora: hora1 hasta: fecha2 hora: hora2.
	^(self funcionesEnSala: unIdSala desde: (self segundosDe: fecha1 hora: hora1) hasta: (self segundosDe: fecha2 hora: hora2)) isEmpty</body>

<body package="CineTeatro" selector="funcionesDelDia:">funcionesDelDia: unaFecha
	"Consulta 2a: funciones de una fecha"
	unaFecha isNil ifTrue: [^self error: 'Debe indicar una fecha'].
	^self ordenarFunciones: (funciones select: [:f | f fecha = unaFecha])</body>

<body package="CineTeatro" selector="funcionesDeObra:">funcionesDeObra: unIdObra
	"Consulta 2b: funciones de una pelicula/obra"
	self obraId: unIdObra.
	^self ordenarFunciones: (funciones select: [:f | f idPeliculaObra = unIdObra])</body>

<body package="CineTeatro" selector="sociosConReservasPendientes">sociosConReservasPendientes
	"Consulta 3: socios con reservas pendientes de pago (socio -&gt; reservas)"
	| pendientes resultado |
	pendientes := self reservasPendientes.
	resultado := OrderedCollection new.
	socios do: [:s | | suyas |
		suyas := pendientes select: [:r | r idSocio = s id].
		suyas isEmpty ifFalse: [resultado add: s -&gt; suyas]].
	^resultado</body>

<body package="CineTeatro" selector="peliculasEnCarteleraPorCriticas">peliculasEnCarteleraPorCriticas
	"Consulta 4: peliculas en cartel con criticas, de mejor a peor promedio"
	^((obras select: [:o | o admiteCriticas and: [o estaEnCartel and: [o criticas notEmpty]]])
		asSortedCollection: [:a :b | a promedioCriticas &gt;= b promedioCriticas]) asOrderedCollection</body>

<body package="CineTeatro" selector="resumenIngresosDesde:hasta:">resumenIngresosDesde: fecha1 hasta: fecha2
	"Consulta 5: ingresos entre fechas, total y discriminado por socios y no socios"
	| ventas deSocios deNoSocios resumen |
	self validarDesde: fecha1 hasta: fecha2.
	ventas := self todasLasVentas select: [:v | v fecha asDate between: fecha1 and: fecha2].
	deSocios := ventas select: [:v | v esDeSocio].
	deNoSocios := ventas reject: [:v | v esDeSocio].
	resumen := Dictionary new.
	resumen at: #ventas put: ventas.
	resumen at: #total put: (self totalDe: ventas).
	resumen at: #totalSocios put: (self totalDe: deSocios).
	resumen at: #totalNoSocios put: (self totalDe: deNoSocios).
	resumen at: #entradasSocios put: (deSocios inject: 0 into: [:s :v | s + v cantidadEntradas]).
	resumen at: #entradasNoSocios put: (deNoSocios inject: 0 into: [:s :v | s + v cantidadEntradas]).
	^resumen</body>

<body package="CineTeatro" selector="totalDe:">totalDe: unasVentas
	^unasVentas inject: 0 into: [:s :v | s + v monto]</body>

<body package="CineTeatro" selector="ocupacionPromedioPorObra">ocupacionPromedioPorObra
	"Consulta 6: ocupacion promedio (%) de cada pelicula/obra (Array: obra, cantidad de funciones, % promedio).
	 Sin funciones la ocupacion es 0 (evita dividir por cero)."
	| resultado |
	resultado := obras collect: [:o | | fs promedio |
		fs := funciones select: [:f | f idPeliculaObra = o id].
		promedio := fs isEmpty
			ifTrue: [0]
			ifFalse: [(fs inject: 0 into: [:s :f | s + (f porcentajeOcupacionCon: (self capacidadDe: f))]) / fs size].
		Array with: o with: fs size with: promedio].
	^(resultado asSortedCollection: [:a :b | (a at: 3) &gt;= (b at: 3)]) asOrderedCollection</body>

<body package="CineTeatro" selector="funcionesAgotadas">funcionesAgotadas
	"Consulta 7"
	^self ordenarFunciones: (funciones select: [:f | self estaAgotada: f])</body>

<body package="CineTeatro" selector="butacasDeFuncion:">butacasDeFuncion: unIdFuncion
	"Consulta 8: codigos de las butacas ocupadas y de las disponibles (Array: ocupadas, disponibles)"
	| funcion todas ocupadas |
	funcion := self funcionId: unIdFuncion.
	todas := (self salaDe: funcion) butacas collect: [:b | b codigo].
	ocupadas := funcion codigosOcupados.
	^Array
		with: (todas select: [:c | ocupadas includes: c])
		with: (todas reject: [:c | ocupadas includes: c])</body>

<body package="CineTeatro" selector="reservasVencidasSinPagar">reservasVencidasSinPagar
	"Consulta 9: reservas pendientes cuya funcion empieza en menos de 24 horas (ya no se pueden anular)"
	^self reservasPendientes reject: [:r | self esCancelable: r]</body>

<body package="CineTeatro" selector="obrasEnCarteleraDeTipo:">obrasEnCarteleraDeTipo: unTipo
	"Consulta 10: peliculas (#pelicula) u obras de teatro (#teatro) en cartel"
	^self obrasEnCartel select: [:o | o tipo = unTipo]</body>

</methods>

<methods>
<class-id>AdministradorCine</class-id> <category>datos de prueba</category>

<body package="CineTeatro" selector="cargarDatosPrueba">cargarDatosPrueba
	"Borra todo y carga datos de prueba. Las fechas son relativas al momento actual (hora real)."
	| p o s f |
	self vaciar.
	p := self cargarPersonasPrueba.
	self cargarSociosYCriticosPrueba: p.
	s := self cargarSalasPrueba.
	o := self cargarObrasPrueba: p.
	self cargarCriticasPrueba: o.
	f := self cargarFuncionesPrueba: o salas: s.
	self cargarMovimientosPrueba: f.
	(o at: 5) sacarDeCartel.
	self guardar</body>

<body package="CineTeatro" selector="cargarPersonasPrueba">cargarPersonasPrueba
	| datos |
	datos := #(
		#('Laura Gomez' '30111222' 12 3 1990 'F' 'San Martin 120, C. del Uruguay' 'laura.gomez@mail.com' '3442401122')
		#('Martin Rodriguez' '28444555' 4 7 1985 'M' 'Rocamora 455, C. del Uruguay' 'mrodriguez@mail.com' '3442402233')
		#('Sofia Fernandez' '35666777' 22 11 1994 'F' 'Galarza 890, C. del Uruguay' 'sofi.fer@mail.com' '3442403344')
		#('Diego Lopez' '25888999' 9 1 1978 'M' 'Belgrano 33, C. del Uruguay' 'diegol@mail.com' '3442404455')
		#('Valeria Martinez' '32123456' 17 5 1988 'F' '9 de Julio 777, C. del Uruguay' 'vale.mtz@mail.com' '3442405566')
		#('Joaquin Perez' '38222333' 2 2 1997 'M' 'Urquiza 1200, C. del Uruguay' 'joaco.cine@mail.com' '3442406677')
		#('Camila Sanchez' '36333444' 30 8 1995 'F' 'Moreno 56, C. del Uruguay' 'camisanchez@mail.com' '3442407788')
		#('Lucas Romero' '31444555' 14 6 1989 'M' 'Mitre 980, C. del Uruguay' 'lucas.romero@mail.com' '3442408899')
		#('Julieta Diaz' '24555666' 25 12 1975 'F' 'Rivadavia 300, Buenos Aires' 'jdiaz.dir@mail.com' '1155501001')
		#('Tomas Alvarez' '22666777' 8 10 1970 'M' 'Corrientes 1500, Buenos Aires' 'talvarez@mail.com' '1155501002')
		#('Ana Torres' '33777888' 19 4 1991 'F' 'Santa Fe 2100, Buenos Aires' 'ana.torres@mail.com' '1155501003')
		#('Pablo Ruiz' '29888999' 11 9 1986 'M' 'Callao 640, Buenos Aires' 'pablo.ruiz@mail.com' '1155501004')).
	^datos collect: [:d |
		self
			altaPersonaNombre: (d at: 1)
			dni: (d at: 2)
			fechaNacimiento: (Date newDay: (d at: 3) monthNumber: (d at: 4) year: (d at: 5))
			sexo: (d at: 6)
			domicilio: (d at: 7)
			email: (d at: 8)
			celular: (d at: 9)]</body>

<body package="CineTeatro" selector="cargarSociosYCriticosPrueba:">cargarSociosYCriticosPrueba: p
	"Socios: personas 1 a 5 y 12 (la 5 queda inactiva). Criticos: personas 6, 7 y 8."
	#(1 2 3 4 5 12) do: [:i | self altaSocioPersona: (p at: i) id].
	self darDeBajaSocio: (self socioDePersona: (p at: 5) id) id.
	self altaCriticoPersona: (p at: 6) id usuario: 'joaco_cinefilo'.
	self altaCriticoPersona: (p at: 7) id usuario: 'cami.critica'.
	self altaCriticoPersona: (p at: 8) id usuario: 'lucas_en_pantalla'</body>

<body package="CineTeatro" selector="cargarSalasPrueba">cargarSalasPrueba
	| resultado |
	resultado := OrderedCollection new.
	resultado add: (self altaSalaNombre: 'Sala 1 Lumiere' filas: 6 butacasPorFila: 10 permitePeliculas: true permiteTeatro: false).
	resultado add: (self altaSalaNombre: 'Sala 2 Borges' filas: 8 butacasPorFila: 12 permitePeliculas: true permiteTeatro: true).
	resultado add: (self altaSalaNombre: 'Sala 3 Microcine' filas: 2 butacasPorFila: 3 permitePeliculas: true permiteTeatro: false).
	resultado add: (self altaSalaNombre: 'Teatro Principal' filas: 10 butacasPorFila: 14 permitePeliculas: false permiteTeatro: true).
	^resultado</body>

<body package="CineTeatro" selector="cargarObrasPrueba:">cargarObrasPrueba: p
	| resultado obra |
	resultado := OrderedCollection new.
	obra := self altaPeliculaTitulo: 'La ultima funcion' descripcion: 'Un viejo proyectorista intenta salvar el cine de su pueblo.' duracion: 110 clasificacion: 'ATP' director: (p at: 9) id.
	#(11 12) do: [:i | obra agregarAlElenco: (p at: i) id].
	resultado add: obra.
	obra := self altaPeliculaTitulo: 'Viento del sur' descripcion: 'Drama familiar en la costa del rio Uruguay.' duracion: 125 clasificacion: '+13' director: (p at: 10) id.
	#(11) do: [:i | obra agregarAlElenco: (p at: i) id].
	resultado add: obra.
	obra := self altaPeliculaTitulo: 'Noche de estreno' descripcion: 'Thriller durante el estreno de una obra.' duracion: 98 clasificacion: '+16' director: (p at: 9) id.
	#(12) do: [:i | obra agregarAlElenco: (p at: i) id].
	resultado add: obra.
	obra := self altaPeliculaTitulo: 'El faro' descripcion: 'Dos guardianes aislados en una isla durante una tormenta.' duracion: 105 clasificacion: '+13' director: (p at: 10) id.
	#(11 12) do: [:i | obra agregarAlElenco: (p at: i) id].
	resultado add: obra.
	obra := self altaPeliculaTitulo: 'Ciudad de papel' descripcion: 'Comedia romantica.' duracion: 92 clasificacion: 'ATP' director: (p at: 9) id.
	resultado add: obra.
	obra := self altaObraTeatroTitulo: 'La casa de Bernarda Alba' descripcion: 'Clasico de Federico Garcia Lorca.' duracion: 100 clasificacion: '+13' director: (p at: 9) id.
	#(11) do: [:i | obra agregarAlElenco: (p at: i) id].
	resultado add: obra.
	obra := self altaObraTeatroTitulo: 'Hamlet' descripcion: 'Tragedia de William Shakespeare.' duracion: 150 clasificacion: '+13' director: (p at: 10) id.
	#(12) do: [:i | obra agregarAlElenco: (p at: i) id].
	resultado add: obra.
	^resultado</body>

<body package="CineTeatro" selector="cargarCriticasPrueba:">cargarCriticasPrueba: o
	| c1 c2 c3 |
	c1 := (criticos at: 1) id.
	c2 := (criticos at: 2) id.
	c3 := (criticos at: 3) id.
	self registrarCriticaDe: c1 pelicula: (o at: 1) id resena: 'Emotiva y muy bien actuada.' puntaje: 5.
	self registrarCriticaDe: c2 pelicula: (o at: 1) id resena: 'Un homenaje al cine de barrio.' puntaje: 4.
	self registrarCriticaDe: c3 pelicula: (o at: 1) id resena: 'Imperdible.' puntaje: 5.
	self registrarCriticaDe: c1 pelicula: (o at: 2) id resena: 'Buena fotografia, ritmo lento.' puntaje: 4.
	self registrarCriticaDe: c2 pelicula: (o at: 2) id resena: 'Correcta, sin sorpresas.' puntaje: 3.
	self registrarCriticaDe: c1 pelicula: (o at: 3) id resena: 'Atrapante de principio a fin.' puntaje: 4.
	self registrarCriticaDe: c2 pelicula: (o at: 3) id resena: 'Gran giro final.' puntaje: 5.
	self registrarCriticaDe: c3 pelicula: (o at: 3) id resena: 'Algo previsible.' puntaje: 3.
	self registrarCriticaDe: c3 pelicula: (o at: 4) id resena: 'Visualmente impactante pero confusa.' puntaje: 3.
	self registrarCriticaDe: c2 pelicula: (o at: 5) id resena: 'Liviana y divertida.' puntaje: 3</body>

<body package="CineTeatro" selector="cargarFuncionesPrueba:salas:">cargarFuncionesPrueba: o salas: s
	"Funciones a partir de manana (obra, sala, dias desde hoy, hora, minutos, precio)
	 y al final una que empieza dentro de unas horas, para probar la regla de las 24 horas."
	| datos resultado inicio |
	datos := #(
		#(1 1 1 18 0 5000)
		#(2 1 1 21 0 5000)
		#(6 4 2 20 0 8000)
		#(3 3 2 19 0 4500)
		#(4 2 3 21 30 5000)
		#(7 4 4 20 0 8500)
		#(1 2 5 18 0 5000)
		#(3 1 6 20 0 4500)).
	resultado := (datos collect: [:d |
		self
			programarFuncionObra: (o at: (d at: 1)) id
			sala: (s at: (d at: 2)) id
			fecha: (Date today addDays: (d at: 3))
			hora: (Time fromSeconds: (d at: 4) * 3600 + ((d at: 5) * 60))
			precio: (d at: 6)]) asOrderedCollection.
	inicio := self ahoraEnSegundos + (3 * 3600).
	inicio := Timestamp fromSeconds: inicio - (inicio \\ 3600).
	resultado add: (self
		programarFuncionObra: (o at: 4) id
		sala: (s at: 3) id
		fecha: inicio asDate
		hora: inicio asTime
		precio: 5000).
	^resultado</body>

<body package="CineTeatro" selector="cargarMovimientosPrueba:">cargarMovimientosPrueba: f
	"Ventas directas y con reserva, una reserva cancelada y dos reservas pendientes:
	 una cancelable (funcion en mas de 24 horas) y otra que ya no se puede anular (funcion en pocas horas)."
	| socio r |
	socio := [:nroPersona | (self socioDePersona: (personas at: nroPersona) id) id].
	r := self reservarSocio: (socio value: 1) funcion: (f at: 1) id butacas: #('C4' 'C5').
	self venderReserva: r id medioPago: #tarjeta.
	self venderFuncion: (f at: 1) id butacas: #('D1' 'D2' 'D3') medioPago: #efectivo.
	self venderFuncion: (f at: 1) id butacas: #('E7' 'E8') medioPago: #transferencia.
	self venderFuncion: (f at: 2) id butacas: #('B1' 'B2') medioPago: #tarjeta.
	r := self reservarSocio: (socio value: 2) funcion: (f at: 3) id butacas: #('E6' 'E7' 'E8').
	self venderReserva: r id medioPago: #efectivo.
	self venderFuncion: (f at: 3) id butacas: #('A5' 'A6' 'A7' 'A8' 'A9' 'A10') medioPago: #transferencia.
	"Funcion 4 en el Microcine (6 butacas): queda agotada"
	self venderFuncion: (f at: 4) id butacas: #('A1' 'A2' 'A3') medioPago: #efectivo.
	self venderFuncion: (f at: 4) id butacas: #('B1' 'B2' 'B3') medioPago: #tarjeta.
	"Reserva pendiente cancelable (la funcion es dentro de 3 dias)"
	self reservarSocio: (socio value: 3) funcion: (f at: 5) id butacas: #('C3' 'C4').
	self venderFuncion: (f at: 6) id butacas: #('D3' 'D4' 'D5' 'D6' 'D7' 'D8') medioPago: #efectivo.
	"Reserva cancelada sin costo"
	r := self reservarSocio: (socio value: 4) funcion: (f at: 6) id butacas: #('A1' 'A2').
	self cancelarReserva: r id.
	self venderFuncion: (f at: 7) id butacas: #('F1' 'F2' 'F3' 'F4' 'F5') medioPago: #efectivo.
	"Reserva pendiente que ya no se puede anular (la funcion empieza en pocas horas)"
	self reservarSocio: (socio value: 12) funcion: (f at: 9) id butacas: #('B2' 'B3').
	self venderFuncion: (f at: 9) id butacas: #('A1') medioPago: #efectivo</body>

</methods>

<methods>
<class-id>VentanaCine class</class-id> <category>interface specs</category>

<body package="CineTeatro" selector="windowSpec">windowSpec
	"Tools.UIPainter new openOnClass: self andSelector: #windowSpec"

	&lt;resource: #canvas&gt;
	^#(#{UI.FullSpec}
		#window:
		#(#{UI.WindowSpec}
			#label: 'Gestion de Cine / Teatro'
			#min: #(#{Core.Point} 1122 546)
			#max: #(#{Core.Point} 0 0 )
			#bounds: #(#{Graphics.Rectangle} 60 40 1182 811) )
		#component:
		#(#{UI.SpecCollection}
			#collection: #(
				#(#{UI.LabelSpec} #layout: #(#{Core.Point} 10 8) #name: #titulo #label: 'ADMINISTRADOR DEL CINE / TEATRO' #style: #large)
				#(#{UI.LabelSpec} #layout: #(#{Core.Point} 12 41) #label: 'GESTION: PERSONAS')
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 10 63 224 86) #name: #altaPersona #model: #altaPersona #label: 'Alta de persona' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 10 88 224 111) #name: #modificarPersona #model: #modificarPersona #label: 'Modificar persona' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 10 113 224 136) #name: #bajaPersona #model: #bajaPersona #label: 'Eliminar persona' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 10 138 224 161) #name: #listarPersonas #model: #listarPersonas #label: 'Listar personas' #defaultable: true)
				#(#{UI.LabelSpec} #layout: #(#{Core.Point} 12 166) #label: 'GESTION: SOCIOS')
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 10 188 224 211) #name: #altaSocio #model: #altaSocio #label: 'Alta de socio' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 10 213 224 236) #name: #bajaSocio #model: #bajaSocio #label: 'Dar de baja socio' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 10 238 224 261) #name: #reactivarSocio #model: #reactivarSocio #label: 'Reactivar socio' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 10 263 224 286) #name: #listarSocios #model: #listarSocios #label: 'Listar socios' #defaultable: true)
				#(#{UI.LabelSpec} #layout: #(#{Core.Point} 12 291) #label: 'GESTION: CRITICOS')
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 10 313 224 336) #name: #altaCritico #model: #altaCritico #label: 'Alta de critico' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 10 338 224 361) #name: #registrarCritica #model: #registrarCritica #label: 'Registrar critica' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 10 363 224 386) #name: #listarCriticos #model: #listarCriticos #label: 'Listar criticos' #defaultable: true)
				#(#{UI.LabelSpec} #layout: #(#{Core.Point} 234 41) #label: 'GESTION: PELICULAS / OBRAS')
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 232 63 446 86) #name: #altaPelicula #model: #altaPelicula #label: 'Alta de pelicula' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 232 88 446 111) #name: #altaObraTeatro #model: #altaObraTeatro #label: 'Alta de obra de teatro' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 232 113 446 136) #name: #agregarElenco #model: #agregarElenco #label: 'Agregar al elenco' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 232 138 446 161) #name: #cambiarEstadoCartel #model: #cambiarEstadoCartel #label: 'Poner / sacar de cartel' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 232 163 446 186) #name: #listarObras #model: #listarObras #label: 'Listar peliculas y obras' #defaultable: true)
				#(#{UI.LabelSpec} #layout: #(#{Core.Point} 234 191) #label: 'GESTION: SALAS')
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 232 213 446 236) #name: #altaSala #model: #altaSala #label: 'Alta de sala' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 232 238 446 261) #name: #listarSalas #model: #listarSalas #label: 'Listar salas (con plano)' #defaultable: true)
				#(#{UI.LabelSpec} #layout: #(#{Core.Point} 234 266) #label: 'GESTION: FUNCIONES')
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 232 288 446 311) #name: #programarFuncion #model: #programarFuncion #label: 'Programar funcion' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 232 313 446 336) #name: #eliminarFuncion #model: #eliminarFuncion #label: 'Eliminar funcion' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 232 338 446 361) #name: #cambiarPrecio #model: #cambiarPrecio #label: 'Cambiar precio' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 232 363 446 386) #name: #listarFunciones #model: #listarFunciones #label: 'Listar funciones' #defaultable: true)
				#(#{UI.LabelSpec} #layout: #(#{Core.Point} 456 41) #label: 'TRANSACCIONES')
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 454 63 668 86) #name: #nuevaReserva #model: #nuevaReserva #label: 'Nueva reserva (socios)' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 454 88 668 111) #name: #cancelarReserva #model: #cancelarReserva #label: 'Cancelar reserva' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 454 113 668 136) #name: #pagarReserva #model: #pagarReserva #label: 'Pagar reserva (venta)' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 454 138 668 161) #name: #ventaDirecta #model: #ventaDirecta #label: 'Venta directa' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 454 163 668 186) #name: #listarReservas #model: #listarReservas #label: 'Listar reservas' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 454 188 668 211) #name: #listarVentas #model: #listarVentas #label: 'Listar ventas' #defaultable: true)
				#(#{UI.LabelSpec} #layout: #(#{Core.Point} 456 216) #label: 'PERSISTENCIA / DATOS')
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 454 238 668 261) #name: #cargarDatosPrueba #model: #cargarDatosPrueba #label: 'Cargar datos de prueba' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 454 263 668 286) #name: #recargarDisco #model: #recargarDisco #label: 'Recargar desde disco' #defaultable: true)
				#(#{UI.LabelSpec} #layout: #(#{Core.Point} 678 41) #label: 'CONSULTAS DEL ENUNCIADO')
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 676 63 890 86) #name: #consultaSalaLibre #model: #consultaSalaLibre #label: '1. Sala libre?' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 676 88 890 111) #name: #consultaFuncionesPorFecha #model: #consultaFuncionesPorFecha #label: '2. Funciones por fecha' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 676 113 890 136) #name: #consultaFuncionesPorObra #model: #consultaFuncionesPorObra #label: '2. Funciones por pelicula/obra' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 676 138 890 161) #name: #consultaReservasPendientes #model: #consultaReservasPendientes #label: '3. Reservas pendientes de pago' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 676 163 890 186) #name: #consultaMejoresCriticas #model: #consultaMejoresCriticas #label: '4. Mejores criticas' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 676 188 890 211) #name: #consultaIngresos #model: #consultaIngresos #label: '5. Resumen de ingresos' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 676 213 890 236) #name: #consultaOcupacion #model: #consultaOcupacion #label: '6. Ocupacion promedio' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 676 238 890 261) #name: #consultaAgotadas #model: #consultaAgotadas #label: '7. Funciones agotadas' #defaultable: true)
				#(#{UI.LabelSpec} #layout: #(#{Core.Point} 900 41) #label: 'CONSULTAS PROPIAS')
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 898 63 1112 86) #name: #consultaButacas #model: #consultaButacas #label: '8. Butacas de una funcion' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 898 88 1112 111) #name: #consultaReservasVencidas #model: #consultaReservasVencidas #label: '9. Reservas vencidas sin pagar' #defaultable: true)
				#(#{UI.ActionButtonSpec} #layout: #(#{Graphics.Rectangle} 898 113 1112 136) #name: #consultaCarteleraPorTipo #model: #consultaCarteleraPorTipo #label: '10. Cartelera por tipo' #defaultable: true)
				#(#{UI.TextEditorSpec} #layout: #(#{Graphics.LayoutFrame} 10 0 396 0 -10 1 -10 1) #name: #salida #model: #salida #isReadOnly: true #tabRequiresControl: true #style: #fixed) ) ) )</body>

</methods>

<methods>
<class-id>VentanaCine</class-id> <category>initialize-release</category>

<body package="CineTeatro" selector="initialize">initialize
	super initialize.
	admin := AdministradorCine cargar.
	salida := String new asValue</body>

<body package="CineTeatro" selector="postOpenWith:">postOpenWith: aBuilder
	super postOpenWith: aBuilder.
	self mostrarBienvenida</body>

</methods>

<methods>
<class-id>VentanaCine</class-id> <category>aspects</category>

<body package="CineTeatro" selector="salida">salida
	^salida</body>

</methods>

<methods>
<class-id>VentanaCine</class-id> <category>dialogos</category>

<body package="CineTeatro" selector="pedir:">pedir: unMensaje
	^self pedir: unMensaje inicial: ''</body>

<body package="CineTeatro" selector="pedir:inicial:">pedir: unMensaje inicial: unTexto
	"Pide un dato obligatorio. Dejarlo vacio o Cancelar cancela la accion."
	| r |
	r := Dialog request: unMensaje initialAnswer: unTexto.
	(r isNil or: [r trimSeparators isEmpty]) ifTrue: [^AccionCancelada new raise].
	^r trimSeparators</body>

<body package="CineTeatro" selector="pedirOpcional:inicial:">pedirOpcional: unMensaje inicial: unTexto
	| r |
	r := Dialog request: unMensaje , ' (opcional)' initialAnswer: unTexto.
	^r isNil ifTrue: [''] ifFalse: [r trimSeparators]</body>

<body package="CineTeatro" selector="confirmar:">confirmar: unMensaje
	^Dialog confirm: unMensaje</body>

<body package="CineTeatro" selector="avisar:">avisar: unMensaje
	Dialog warn: unMensaje</body>

<body package="CineTeatro" selector="elegir:de:titulo:">elegir: unBloqueTexto de: unaColeccion titulo: unTitulo
	"Muestra una lista para elegir un elemento (unBloqueTexto dice como se ve cada uno). Cancelar cancela la accion."
	| r |
	unaColeccion isEmpty ifTrue: [^self error: 'No hay elementos para elegir (' , unTitulo , ')'].
	r := Dialog choose: unTitulo fromList: (unaColeccion asArray collect: unBloqueTexto) values: unaColeccion asArray lines: 18 cancel: [nil].
	r isNil ifTrue: [^AccionCancelada new raise].
	^r</body>

</methods>

<methods>
<class-id>VentanaCine</class-id> <category>dialogos con validacion</category>

<body package="CineTeatro" selector="preguntar:inicial:validando:">preguntar: unBloquePregunta inicial: unTexto validando: unBloque
	"Hace la pregunta y valida la respuesta apenas se ingresa. unBloque recibe el texto y devuelve
	 el valor convertido (o lanza un error). Si no es valido avisa y vuelve a preguntar con lo escrito."
	| texto |
	texto := unTexto.
	[texto := unBloquePregunta value: texto.
	 [^unBloque value: texto]
		on: Error
		do: [:e |
			self avisar: e description.
			e return: nil]] repeat</body>

<body package="CineTeatro" selector="pedir:validando:">pedir: unMensaje validando: unBloque
	^self pedir: unMensaje inicial: '' validando: unBloque</body>

<body package="CineTeatro" selector="pedir:inicial:validando:">pedir: unMensaje inicial: unTexto validando: unBloque
	^self preguntar: [:t | self pedir: unMensaje inicial: t] inicial: unTexto validando: unBloque</body>

<body package="CineTeatro" selector="pedirOpcional:inicial:validando:">pedirOpcional: unMensaje inicial: unTexto validando: unBloque
	^self preguntar: [:t | self pedirOpcional: unMensaje inicial: t] inicial: unTexto validando: unBloque</body>

<body package="CineTeatro" selector="esValido:">esValido: unBloque
	"Ejecuta una validacion; si falla avisa y responde false"
	^[unBloque value.
	  true]
		on: Error
		do: [:e |
			self avisar: e description.
			e return: false]</body>

<body package="CineTeatro" selector="pedirEntero:inicial:validando:">pedirEntero: unMensaje inicial: unNumero validando: unBloque
	^self
		pedir: unMensaje
		inicial: (unNumero isNil ifTrue: [''] ifFalse: [unNumero printString])
		validando: [:t | unBloque value: (self enteroDesde: t)]</body>

<body package="CineTeatro" selector="pedirNumero:inicial:validando:">pedirNumero: unMensaje inicial: unNumero validando: unBloque
	^self
		pedir: unMensaje
		inicial: (unNumero isNil ifTrue: [''] ifFalse: [unNumero printString])
		validando: [:t | unBloque value: (self numeroDesde: t)]</body>

<body package="CineTeatro" selector="pedirFecha:inicial:">pedirFecha: unMensaje inicial: unaFecha
	^self pedirFecha: unMensaje inicial: unaFecha validando: [:f | f]</body>

<body package="CineTeatro" selector="pedirFecha:inicial:validando:">pedirFecha: unMensaje inicial: unaFecha validando: unBloque
	^self
		pedir: unMensaje , ' (dd/mm/aaaa)'
		inicial: (unaFecha isNil ifTrue: [''] ifFalse: [self textoFecha: unaFecha])
		validando: [:t | unBloque value: (self fechaDesde: t)]</body>

<body package="CineTeatro" selector="pedirHora:inicial:">pedirHora: unMensaje inicial: unaHora
	^self pedirHora: unMensaje inicial: unaHora validando: [:h | h]</body>

<body package="CineTeatro" selector="pedirHora:inicial:validando:">pedirHora: unMensaje inicial: unaHora validando: unBloque
	^self
		pedir: unMensaje , ' (hh:mm)'
		inicial: (unaHora isNil ifTrue: [''] ifFalse: [self textoHora: unaHora])
		validando: [:t | unBloque value: (self horaDesde: t)]</body>

<body package="CineTeatro" selector="pedirButacas:paraFuncion:">pedirButacas: unMensaje paraFuncion: unaFuncion
	"Pide codigos de butaca y controla que existan en la sala y esten libres"
	^self
		pedir: unMensaje , ' (ej: C4 C5 C6)'
		validando: [:t | | codigos |
			codigos := self palabras: t.
			admin butacas: codigos paraFuncion: unaFuncion.
			codigos]</body>

<body package="CineTeatro" selector="pedirMedioPago">pedirMedioPago
	"Solo se elige el medio de pago; no se piden datos de tarjeta ni de transferencia"
	^self elegir: [:m | Venta textoMedio: m] de: Venta mediosDePago titulo: 'Medio de pago'</body>

<body package="CineTeatro" selector="confirmarCobro:medio:">confirmarCobro: unMonto medio: unMedio
	(self confirmar: 'Cobrar ' , (self textoMoneda: unMonto) , ' con ' , (Venta textoMedio: unMedio) , '?')
		ifFalse: [^AccionCancelada new raise]</body>

</methods>

<methods>
<class-id>VentanaCine</class-id> <category>conversion</category>

<body package="CineTeatro" selector="esEntero:">esEntero: unTexto
	^unTexto notEmpty and: [unTexto allSatisfy: [:c | c isDigit]]</body>

<body package="CineTeatro" selector="enteroDesde:">enteroDesde: unTexto
	| t |
	t := unTexto trimSeparators.
	(self esEntero: t) ifFalse: [^self error: 'Se esperaba un numero entero y se ingreso: ' , unTexto printString].
	^t asNumber</body>

<body package="CineTeatro" selector="numeroDesde:">numeroDesde: unTexto
	| t |
	t := unTexto trimSeparators copyReplaceAll: ',' with: '.'.
	(t notEmpty and: [(t allSatisfy: [:c | c isDigit or: [c = $.]]) and: [(t select: [:c | c = $.]) size &lt;= 1 and: [t first isDigit and: [t last isDigit]]]])
		ifFalse: [^self error: 'Numero invalido: ' , unTexto printString].
	^t asNumber</body>

<body package="CineTeatro" selector="fechaDesde:">fechaDesde: unTexto
	"Convierte dd/mm/aaaa en una fecha"
	| partes fecha |
	partes := (unTexto trimSeparators tokensBasedOn: $/) asOrderedCollection.
	(partes size = 3 and: [partes allSatisfy: [:p | self esEntero: p]])
		ifFalse: [^self error: 'Fecha invalida (use dd/mm/aaaa): ' , unTexto printString].
	fecha := [Date newDay: (partes at: 1) asNumber monthNumber: (partes at: 2) asNumber year: (partes at: 3) asNumber]
		on: Error
		do: [:e | e return: nil].
	fecha isNil ifTrue: [^self error: 'Fecha inexistente: ' , unTexto printString].
	^fecha</body>

<body package="CineTeatro" selector="horaDesde:">horaDesde: unTexto
	"Convierte hh:mm en una hora"
	| partes h m |
	partes := (unTexto trimSeparators tokensBasedOn: $:) asOrderedCollection.
	(partes size = 2 and: [partes allSatisfy: [:p | self esEntero: p]])
		ifFalse: [^self error: 'Hora invalida (use hh:mm): ' , unTexto printString].
	h := partes first asNumber.
	m := partes last asNumber.
	(h &lt;= 23 and: [m &lt;= 59]) ifFalse: [^self error: 'Hora fuera de rango: ' , unTexto printString].
	^Time fromSeconds: h * 3600 + (m * 60)</body>

<body package="CineTeatro" selector="palabras:">palabras: unTexto
	"Separa un texto en palabras (por espacios o comas)"
	^((unTexto copyReplaceAll: ',' with: ' ') tokensBasedOn: $ ) reject: [:p | p isEmpty]</body>

</methods>

<methods>
<class-id>VentanaCine</class-id> <category>formato</category>

<body package="CineTeatro" selector="dosDigitos:">dosDigitos: unEntero
	^unEntero &lt; 10 ifTrue: ['0' , unEntero printString] ifFalse: [unEntero printString]</body>

<body package="CineTeatro" selector="textoFecha:">textoFecha: unaFecha
	unaFecha isNil ifTrue: [^'-'].
	^(self dosDigitos: unaFecha dayOfMonth) , '/' , (self dosDigitos: unaFecha monthIndex) , '/' , unaFecha year printString</body>

<body package="CineTeatro" selector="textoHora:">textoHora: unaHora
	unaHora isNil ifTrue: [^'-'].
	^(self dosDigitos: unaHora hours) , ':' , (self dosDigitos: unaHora minutes)</body>

<body package="CineTeatro" selector="textoFechaHora:">textoFechaHora: unTimestamp
	unTimestamp isNil ifTrue: [^'-'].
	^(self textoFecha: unTimestamp asDate) , ' ' , (self textoHora: unTimestamp asTime)</body>

<body package="CineTeatro" selector="textoMoneda:">textoMoneda: unNumero
	"Formato $ 12.345,50"
	| centavos enteros ws |
	centavos := (unNumero * 100) rounded.
	enteros := (centavos // 100) printString.
	ws := WriteStream on: (String new: 20).
	enteros keysAndValuesDo: [:i :c |
		ws nextPut: c.
		((enteros size - i) \\ 3 = 0 and: [i &lt; enteros size]) ifTrue: [ws nextPut: $.]].
	^'$ ' , ws contents , ',' , (self dosDigitos: centavos \\ 100)</body>

<body package="CineTeatro" selector="textoDecimal:">textoDecimal: unNumero
	"Con un decimal: 4.7"
	^((unNumero * 10) rounded / 10) asFloat printString</body>

<body package="CineTeatro" selector="col:ancho:">col: unTexto ancho: n
	"Columna de ancho fijo (corta o completa con espacios y deja uno de separacion)"
	| s |
	s := unTexto isNil ifTrue: [''] ifFalse: [unTexto asString].
	s size &gt;= (n - 1) ifTrue: [^(s copyFrom: 1 to: n - 1) , ' '].
	^s , (String new: n - s size withAll: $ )</body>

<body package="CineTeatro" selector="linea:">linea: n
	^String new: n withAll: $-</body>

</methods>

<methods>
<class-id>VentanaCine</class-id> <category>salida</category>

<body package="CineTeatro" selector="ejecutar:">ejecutar: unBloque
	"Manejador central: los errores se muestran al usuario y si cancela no pasa nada"
	^[[unBloque value]
		on: AccionCancelada
		do: [:e | e return: nil]]
			on: Error
			do: [:e |
				self mostrar: 'ATENCION: ' , e description.
				self avisar: e description.
				e return: nil]</body>

<body package="CineTeatro" selector="mostrar:">mostrar: unTexto
	salida value: unTexto</body>

<body package="CineTeatro" selector="nuevoTexto:">nuevoTexto: unTitulo
	| ws |
	ws := WriteStream on: (String new: 2000).
	ws nextPutAll: unTitulo; cr; nextPutAll: (self linea: unTitulo size); cr.
	^ws</body>

<body package="CineTeatro" selector="mostrarBienvenida">mostrarBienvenida
	| ws |
	ws := self nuevoTexto: 'GESTION DE CINE / TEATRO - Paradigmas de Programacion'.
	ws cr; nextPutAll: 'Datos en disco: ' , admin archivo asFilename asAbsoluteFilename asString; cr.
	ws nextPutAll: 'Fecha y hora: ' , (self textoFechaHora: Timestamp now); cr; cr.
	ws nextPutAll: 'Personas: ' , admin personas size printString; cr.
	ws nextPutAll: 'Socios: ' , admin socios size printString , ' (' , admin sociosActivos size printString , ' activos)'; cr.
	ws nextPutAll: 'Criticos: ' , admin criticos size printString; cr.
	ws nextPutAll: 'Peliculas/obras: ' , admin obras size printString , ' (' , admin obrasEnCartel size printString , ' en cartel)'; cr.
	ws nextPutAll: 'Salas: ' , admin salas size printString; cr.
	ws nextPutAll: 'Funciones: ' , admin funciones size printString; cr.
	ws nextPutAll: 'Reservas: ' , admin todasLasReservas size printString , ' (' , admin reservasPendientes size printString , ' pendientes de pago)'; cr.
	ws nextPutAll: 'Ventas: ' , admin todasLasVentas size printString; cr; cr.
	admin personas isEmpty ifTrue: [ws nextPutAll: 'No hay datos cargados: use "Cargar datos de prueba" o empiece dando de alta personas, salas y obras.'; cr].
	ws nextPutAll: 'Todos los cambios se graban automaticamente en disco.'.
	self mostrar: ws contents</body>

<body package="CineTeatro" selector="descripcionPersona:">descripcionPersona: p
	^'#' , p id printString , ' ' , p nombre , ' | DNI ' , p dni , ' | Nac. ' , (self textoFecha: p fechaNacimiento) , ' | Sexo ' , p sexo , ' | ' , p domicilio , ' | ' , p email , ' | Cel ' , p celular</body>

<body package="CineTeatro" selector="descripcionSocio:">descripcionSocio: unSocio
	^'#' , unSocio id printString , ' ' , (admin nombreDeSocio: unSocio id) , (unSocio estaActivo ifTrue: [''] ifFalse: [' (inactivo)'])</body>

<body package="CineTeatro" selector="descripcionCortaFuncion:">descripcionCortaFuncion: f
	^'#' , f id printString , ' ' , (self textoFecha: f fecha) , ' ' , (self textoHora: f horaInicio) , ' ' , (admin obraDe: f) titulo , ' - ' , (admin salaDe: f) nombre</body>

<body package="CineTeatro" selector="descripcionFuncion:">descripcionFuncion: f
	| capacidad |
	capacidad := admin capacidadDe: f.
	^(self descripcionCortaFuncion: f) , ' | ' , (self textoMoneda: f precioEntrada) , ' | ' , f cantidadOcupadas printString , '/' , capacidad printString , ((f estaAgotadaCon: capacidad) ifTrue: [' AGOTADA'] ifFalse: [''])</body>

<body package="CineTeatro" selector="descripcionReserva:">descripcionReserva: r
	^'Reserva #' , r id printString , ' | ' , (admin nombreDeSocio: r idSocio) , ' | ' , r textoButacas , ' | funcion ' , (self descripcionCortaFuncion: (admin funcionId: r idFuncion)) , ' | ' , r estado nombre</body>

<body package="CineTeatro" selector="textoVenta:">textoVenta: v
	| ws |
	ws := self nuevoTexto: 'VENTA #' , v id printString.
	ws nextPutAll: 'Funcion: ' , (self descripcionCortaFuncion: (admin funcionId: v idFuncion)); cr.
	ws nextPutAll: 'Fecha: ' , (self textoFechaHora: v fecha); cr.
	ws nextPutAll: 'Tipo: ' , (v esDirecta ifTrue: ['venta directa (no socio)'] ifFalse: ['reserva #' , v idReserva printString , ' (socio, ' , Socio porcentajeDescuento printString , '% de descuento)']); cr.
	ws nextPutAll: 'Butacas: ' , v textoButacas , ' (' , v cantidadEntradas printString , ')'; cr.
	ws nextPutAll: 'Medio de pago: ' , v textoMedioPago; cr.
	ws nextPutAll: 'TOTAL: ' , (self textoMoneda: v monto); cr.
	^ws contents</body>

<body package="CineTeatro" selector="escribirFunciones:en:">escribirFunciones: unaColeccion en: ws
	unaColeccion isEmpty ifTrue: [^ws nextPutAll: '(no hay funciones)'; cr].
	unaColeccion do: [:f | ws nextPutAll: (self descripcionFuncion: f); cr]</body>

<body package="CineTeatro" selector="planoDe:">planoDe: unaFuncion
	^(admin salaDe: unaFuncion) planoMarcando: unaFuncion codigosOcupados</body>

<body package="CineTeatro" selector="elegirFuncion:entre:">elegirFuncion: unTitulo entre: unasFunciones
	^self elegir: [:f | self descripcionCortaFuncion: f] de: unasFunciones titulo: unTitulo</body>

<body package="CineTeatro" selector="elegirPersona:entre:">elegirPersona: unTitulo entre: unasPersonas
	^self elegir: [:p | p printString] de: unasPersonas titulo: unTitulo</body>

<body package="CineTeatro" selector="elegirSocio:entre:">elegirSocio: unTitulo entre: unosSocios
	^self elegir: [:s | self descripcionSocio: s] de: unosSocios titulo: unTitulo</body>

<body package="CineTeatro" selector="elegirReserva:entre:">elegirReserva: unTitulo entre: unasReservas
	^self elegir: [:r | self descripcionReserva: r] de: unasReservas titulo: unTitulo</body>

</methods>

<methods>
<class-id>VentanaCine</class-id> <category>personas</category>

<body package="CineTeatro" selector="altaPersona">altaPersona
	self ejecutar: [| p |
		p := admin
			altaPersonaNombre: (self pedir: 'Nombre y apellido' validando: [:t | admin validarNombre: t])
			dni: (self pedir: 'DNI (solo numeros)' validando: [:t | admin validarDniNuevo: t])
			fechaNacimiento: (self pedirFecha: 'Fecha de nacimiento' inicial: nil validando: [:f | admin validarFechaNacimiento: f])
			sexo: (self elegir: [:x | x] de: #('F' 'M' 'X') titulo: 'Sexo')
			domicilio: (self pedirOpcional: 'Domicilio' inicial: '')
			email: (self pedirOpcional: 'Email' inicial: '')
			celular: (self pedirOpcional: 'Celular (solo numeros)' inicial: '' validando: [:t | admin validarCelular: t]).
		self mostrar: 'Persona registrada:' , (String with: Character cr) , (self descripcionPersona: p)]</body>

<body package="CineTeatro" selector="modificarPersona">modificarPersona
	self ejecutar: [| p |
		p := self elegirPersona: 'Persona a modificar' entre: admin personas.
		admin
			modificarPersona: p id
			nombre: (self pedir: 'Nombre y apellido' inicial: p nombre validando: [:t | admin validarNombre: t])
			domicilio: (self pedirOpcional: 'Domicilio' inicial: p domicilio)
			email: (self pedirOpcional: 'Email' inicial: p email)
			celular: (self pedirOpcional: 'Celular (solo numeros)' inicial: p celular validando: [:t | admin validarCelular: t]).
		self mostrar: 'Persona modificada:' , (String with: Character cr) , (self descripcionPersona: p)]</body>

<body package="CineTeatro" selector="bajaPersona">bajaPersona
	self ejecutar: [| p |
		p := self elegirPersona: 'Persona a eliminar' entre: admin personas.
		(self confirmar: 'Eliminar a ' , p nombre , '?') ifTrue: [
			admin bajaPersona: p id.
			self mostrar: 'Se elimino a ' , p nombre]]</body>

<body package="CineTeatro" selector="listarPersonas">listarPersonas
	self ejecutar: [| ws |
		ws := self nuevoTexto: 'PERSONAS (' , admin personas size printString , ')'.
		ws nextPutAll: (self col: 'Id' ancho: 4) , (self col: 'Nombre' ancho: 22) , (self col: 'DNI' ancho: 10) , (self col: 'Nacimiento' ancho: 11) , (self col: 'Edad' ancho: 5) , (self col: 'Sx' ancho: 3) , (self col: 'Email' ancho: 25) , 'Celular'; cr.
		admin personas do: [:p |
			ws
				nextPutAll: (self col: p id printString ancho: 4);
				nextPutAll: (self col: p nombre ancho: 22);
				nextPutAll: (self col: p dni ancho: 10);
				nextPutAll: (self col: (self textoFecha: p fechaNacimiento) ancho: 11);
				nextPutAll: (self col: (p edadAl: Date today) printString ancho: 5);
				nextPutAll: (self col: p sexo ancho: 3);
				nextPutAll: (self col: p email ancho: 25);
				nextPutAll: p celular; cr].
		self mostrar: ws contents]</body>

</methods>

<methods>
<class-id>VentanaCine</class-id> <category>socios</category>

<body package="CineTeatro" selector="altaSocio">altaSocio
	self ejecutar: [| p s |
		p := self elegirPersona: 'Persona que se asocia' entre: (admin personas select: [:x | (admin socioDePersona: x id) isNil]).
		s := admin altaSocioPersona: p id.
		self mostrar: 'Nuevo socio: ' , (self descripcionSocio: s) , ' (' , Socio porcentajeDescuento printString , '% de descuento)']</body>

<body package="CineTeatro" selector="bajaSocio">bajaSocio
	self ejecutar: [| s |
		s := self elegirSocio: 'Socio a dar de baja' entre: admin sociosActivos.
		(self confirmar: 'Dar de baja (inactivo) al socio ' , (admin nombreDeSocio: s id) , '?') ifTrue: [
			admin darDeBajaSocio: s id.
			self mostrar: 'Socio dado de baja: ' , (self descripcionSocio: s)]]</body>

<body package="CineTeatro" selector="reactivarSocio">reactivarSocio
	self ejecutar: [| s |
		s := self elegirSocio: 'Socio a reactivar' entre: (admin socios reject: [:x | x estaActivo]).
		admin reactivarSocio: s id.
		self mostrar: 'Socio reactivado: ' , (self descripcionSocio: s)]</body>

<body package="CineTeatro" selector="listarSocios">listarSocios
	self ejecutar: [| ws |
		ws := self nuevoTexto: 'SOCIOS (' , admin socios size printString , ')'.
		ws nextPutAll: (self col: 'Id' ancho: 4) , (self col: 'Nombre' ancho: 22) , (self col: 'Alta' ancho: 11) , 'Estado'; cr.
		admin socios do: [:s |
			ws
				nextPutAll: (self col: s id printString ancho: 4);
				nextPutAll: (self col: (admin nombreDeSocio: s id) ancho: 22);
				nextPutAll: (self col: (self textoFecha: s fechaAlta) ancho: 11);
				nextPutAll: s estado asString; cr].
		self mostrar: ws contents]</body>

</methods>

<methods>
<class-id>VentanaCine</class-id> <category>criticos</category>

<body package="CineTeatro" selector="altaCritico">altaCritico
	self ejecutar: [| p c |
		p := self elegirPersona: 'Persona que se registra como critico' entre: (admin personas reject: [:x | admin criticos anySatisfy: [:k | k idPersona = x id]]).
		c := admin altaCriticoPersona: p id usuario: (self pedir: 'Nombre de usuario' validando: [:t | admin validarUsuarioNuevo: t]).
		self mostrar: 'Nuevo critico: ' , c printString , ' - ' , p nombre]</body>

<body package="CineTeatro" selector="registrarCritica">registrarCritica
	self ejecutar: [| c o critica |
		c := self elegir: [:k | k printString , ' ' , (admin nombreDePersona: k idPersona)] de: admin criticos titulo: 'Critico'.
		o := self elegir: [:x | x printString] de: (admin obras select: [:x | x admiteCriticas]) titulo: 'Pelicula a criticar (las obras de teatro no admiten criticas)'.
		critica := admin
			registrarCriticaDe: c id
			pelicula: o id
			resena: (self pedir: 'Resena')
			puntaje: (self pedirEntero: 'Puntaje (1 a 5)' inicial: nil validando: [:n | admin validarPuntaje: n]).
		self mostrar: 'Critica registrada para "' , o titulo , '": ' , critica printString , (String with: Character cr) , 'Nuevo promedio: ' , (self textoDecimal: o promedioCriticas)]</body>

<body package="CineTeatro" selector="listarCriticos">listarCriticos
	self ejecutar: [| ws |
		ws := self nuevoTexto: 'CRITICOS (' , admin criticos size printString , ')'.
		admin criticos do: [:c |
			ws nextPutAll: (self col: c printString ancho: 22) , (self col: (admin nombreDePersona: c idPersona) ancho: 22) , 'alta ' , (self textoFecha: c fechaAlta); cr].
		self mostrar: ws contents]</body>

</methods>

<methods>
<class-id>VentanaCine</class-id> <category>obras</category>

<body package="CineTeatro" selector="altaObra:">altaObra: esPelicula
	self ejecutar: [| titulo desc dur clasif dir o |
		titulo := self pedir: 'Titulo'.
		desc := self pedirOpcional: 'Descripcion' inicial: ''.
		dur := self pedirEntero: 'Duracion (minutos)' inicial: nil validando: [:n | admin validarDuracion: n].
		clasif := self elegir: [:x | x] de: admin clasificaciones titulo: 'Clasificacion'.
		dir := self elegir: [:p | p = #ninguno ifTrue: ['(sin director)'] ifFalse: [p printString]] de: (Array with: #ninguno) , admin personas asArray titulo: 'Director'.
		dir := dir = #ninguno ifTrue: [nil] ifFalse: [dir id].
		o := esPelicula
			ifTrue: [admin altaPeliculaTitulo: titulo descripcion: desc duracion: dur clasificacion: clasif director: dir]
			ifFalse: [admin altaObraTeatroTitulo: titulo descripcion: desc duracion: dur clasificacion: clasif director: dir].
		self mostrar: 'Registrada: ' , o printString]</body>

<body package="CineTeatro" selector="altaPelicula">altaPelicula
	self altaObra: true</body>

<body package="CineTeatro" selector="altaObraTeatro">altaObraTeatro
	self altaObra: false</body>

<body package="CineTeatro" selector="agregarElenco">agregarElenco
	self ejecutar: [| o p |
		o := self elegir: [:x | x printString] de: admin obras titulo: 'Pelicula/obra'.
		p := self elegirPersona: 'Persona que se agrega al elenco' entre: (admin personas reject: [:x | o elenco includes: x id]).
		admin agregarAlElenco: p id obra: o id.
		self mostrar: p nombre , ' se agrego al elenco de "' , o titulo , '"']</body>

<body package="CineTeatro" selector="cambiarEstadoCartel">cambiarEstadoCartel
	self ejecutar: [| o |
		o := self elegir: [:x | x printString] de: admin obras titulo: 'Pelicula/obra'.
		o estaEnCartel
			ifTrue: [admin sacarDeCartel: o id]
			ifFalse: [admin ponerEnCartel: o id].
		self mostrar: o printString]</body>

<body package="CineTeatro" selector="listarObras">listarObras
	self ejecutar: [| ws |
		ws := self nuevoTexto: 'PELICULAS Y OBRAS (' , admin obras size printString , ')'.
		admin obras do: [:o |
			ws cr; nextPutAll: o printString; cr.
			o descripcion isEmpty ifFalse: [ws nextPutAll: '   ' , o descripcion; cr].
			ws nextPutAll: '   Director: ' , (admin nombreDePersona: o director); cr.
			ws nextPutAll: '   Elenco: '.
			o elenco do: [:id | ws nextPutAll: (admin nombreDePersona: id)] separatedBy: [ws nextPutAll: ', '].
			ws cr.
			o admiteCriticas ifTrue: [
				ws nextPutAll: '   Criticas: ' , o criticas size printString , '  promedio: ' , (self textoDecimal: o promedioCriticas); cr.
				o criticas do: [:c |
					ws nextPutAll: '     - ' , (admin criticoId: c idCritico) printString , ' ' , c printString; cr]]].
		self mostrar: ws contents]</body>

</methods>

<methods>
<class-id>VentanaCine</class-id> <category>salas</category>

<body package="CineTeatro" selector="altaSala">altaSala
	self ejecutar: [| nombre filas porFila pelis teatro s |
		nombre := self pedir: 'Nombre de la sala' validando: [:t | admin validarNombreSalaNuevo: t].
		filas := self pedirEntero: 'Cantidad de filas (1 a 26)' inicial: nil validando: [:n | admin validarFilas: n].
		porFila := self pedirEntero: 'Butacas por fila (1 a 40)' inicial: nil validando: [:n | admin validarButacasPorFila: n].
		[pelis := self confirmar: 'La sala permite peliculas?'.
		 teatro := self confirmar: 'La sala permite obras de teatro?'.
		 self esValido: [admin validarPermitePeliculas: pelis teatro: teatro]] whileFalse.
		s := admin altaSalaNombre: nombre filas: filas butacasPorFila: porFila permitePeliculas: pelis permiteTeatro: teatro.
		self mostrar: 'Sala registrada: ' , s printString , (String with: Character cr with: Character cr) , (s planoMarcando: #())]</body>

<body package="CineTeatro" selector="listarSalas">listarSalas
	self ejecutar: [| ws |
		ws := self nuevoTexto: 'SALAS (' , admin salas size printString , ')'.
		admin salas do: [:s |
			ws cr; nextPutAll: s printString; cr; cr; nextPutAll: (s planoMarcando: #()); cr].
		self mostrar: ws contents]</body>

</methods>

<methods>
<class-id>VentanaCine</class-id> <category>funciones</category>

<body package="CineTeatro" selector="programarFuncion">programarFuncion
	self ejecutar: [| o s fecha hora precio f |
		o := self elegir: [:x | x printString] de: admin obrasEnCartel titulo: 'Pelicula/obra (en cartel)'.
		s := self elegir: [:x | x printString] de: (admin salas select: [:x | o puedePresentarseEn: x]) titulo: 'Sala (que admita ' , o tipoTexto , ')'.
		fecha := self pedirFecha: 'Fecha de la funcion' inicial: (Date today addDays: 1) validando: [:d | admin validarFechaFuncion: d].
		hora := self pedirHora: 'Hora de inicio' inicial: (Time fromSeconds: 20 * 3600) validando: [:h | admin validarHorarioObra: o id sala: s id fecha: fecha hora: h].
		precio := self pedirNumero: 'Precio de la entrada' inicial: 5000 validando: [:n | admin validarPrecio: n].
		f := admin programarFuncionObra: o id sala: s id fecha: fecha hora: hora precio: precio.
		self mostrar: 'Funcion programada:' , (String with: Character cr) , (self descripcionFuncion: f)]</body>

<body package="CineTeatro" selector="eliminarFuncion">eliminarFuncion
	self ejecutar: [| f |
		f := self elegirFuncion: 'Funcion a eliminar' entre: (admin ordenarFunciones: admin funciones).
		(self confirmar: 'Eliminar la funcion ' , (self descripcionCortaFuncion: f) , '?') ifTrue: [
			admin eliminarFuncion: f id.
			self mostrar: 'Funcion eliminada: ' , (self descripcionCortaFuncion: f)]]</body>

<body package="CineTeatro" selector="cambiarPrecio">cambiarPrecio
	self ejecutar: [| f |
		f := self elegirFuncion: 'Funcion' entre: (admin ordenarFunciones: (admin funciones reject: [:x | x comenzoA: admin ahoraEnSegundos])).
		admin modificarPrecio: (self pedirNumero: 'Nuevo precio' inicial: f precioEntrada validando: [:n | admin validarPrecio: n]) funcion: f id.
		self mostrar: 'Precio actualizado: ' , (self descripcionFuncion: f)]</body>

<body package="CineTeatro" selector="listarFunciones">listarFunciones
	self ejecutar: [| ws ahora |
		ahora := admin ahoraEnSegundos.
		ws := self nuevoTexto: 'FUNCIONES (' , admin funciones size printString , ')'.
		(admin ordenarFunciones: admin funciones) do: [:f |
			ws nextPutAll: ((f comenzoA: ahora) ifTrue: ['[pasada] '] ifFalse: ['[futura] ']) , (self descripcionFuncion: f); cr].
		self mostrar: ws contents]</body>

</methods>

<methods>
<class-id>VentanaCine</class-id> <category>transacciones</category>

<body package="CineTeatro" selector="nuevaReserva">nuevaReserva
	self ejecutar: [| s f r |
		s := self elegirSocio: 'Socio que reserva' entre: admin sociosActivos.
		f := self elegirFuncion: 'Funcion' entre: admin funcionesDisponibles.
		self mostrar: (self descripcionFuncion: f) , (String with: Character cr with: Character cr) , (self planoDe: f).
		r := admin reservarSocio: s id funcion: f id butacas: (self pedirButacas: 'Butacas a reservar' paraFuncion: f).
		self mostrar: 'Reserva #' , r id printString , ' registrada a nombre de ' , (admin nombreDeSocio: s id) , ' (pendiente de pago)' , (String with: Character cr) , 'Butacas: ' , r textoButacas , '   A pagar: ' , (self textoMoneda: (admin montoReserva: r)) , (String with: Character cr with: Character cr) , (self planoDe: f)]</body>

<body package="CineTeatro" selector="cancelarReserva">cancelarReserva
	self ejecutar: [| r |
		r := self elegirReserva: 'Reserva a cancelar' entre: admin reservasPendientes.
		(self confirmar: 'Cancelar la reserva #' , r id printString , '?') ifTrue: [
			admin cancelarReserva: r id.
			self mostrar: 'Reserva cancelada sin costo: ' , (self descripcionReserva: r)]]</body>

<body package="CineTeatro" selector="pagarReserva">pagarReserva
	self ejecutar: [| r medio v |
		r := self elegirReserva: 'Reserva a pagar' entre: admin reservasPendientes.
		medio := self pedirMedioPago.
		self confirmarCobro: (admin montoReserva: r) medio: medio.
		v := admin venderReserva: r id medioPago: medio.
		self mostrar: (self textoVenta: v)]</body>

<body package="CineTeatro" selector="ventaDirecta">ventaDirecta
	self ejecutar: [| f codigos medio v |
		f := self elegirFuncion: 'Funcion' entre: admin funcionesDisponibles.
		self mostrar: (self descripcionFuncion: f) , (String with: Character cr with: Character cr) , (self planoDe: f).
		codigos := self pedirButacas: 'Butacas a vender' paraFuncion: f.
		medio := self pedirMedioPago.
		self confirmarCobro: f precioEntrada * codigos size medio: medio.
		v := admin venderFuncion: f id butacas: codigos medioPago: medio.
		self mostrar: (self textoVenta: v) , (String with: Character cr with: Character cr) , (self planoDe: f)]</body>

<body package="CineTeatro" selector="listarReservas">listarReservas
	self ejecutar: [| ws |
		ws := self nuevoTexto: 'RESERVAS (' , admin todasLasReservas size printString , ')'.
		(admin todasLasReservas asSortedCollection: [:a :b | a id &lt;= b id]) do: [:r |
			ws nextPutAll: (self descripcionReserva: r) , ' | reservada ' , (self textoFechaHora: r fechaReserva).
			r estaCancelada ifTrue: [ws nextPutAll: ' | cancelada ' , (self textoFechaHora: r fechaCancelacion)].
			r estaPendiente ifTrue: [ws nextPutAll: ((admin esCancelable: r) ifTrue: [' | cancelable'] ifFalse: [' | YA NO SE PUEDE ANULAR'])].
			ws cr].
		self mostrar: ws contents]</body>

<body package="CineTeatro" selector="listarVentas">listarVentas
	self ejecutar: [| ws |
		ws := self nuevoTexto: 'VENTAS (' , admin todasLasVentas size printString , ')'.
		ws nextPutAll: (self col: 'Id' ancho: 4) , (self col: 'Fecha' ancho: 17) , (self col: 'Func.' ancho: 6) , (self col: 'Reserva' ancho: 8) , (self col: 'Butacas' ancho: 30) , (self col: 'Medio' ancho: 20) , 'Monto'; cr.
		(admin todasLasVentas asSortedCollection: [:a :b | a id &lt;= b id]) do: [:v |
			ws
				nextPutAll: (self col: v id printString ancho: 4);
				nextPutAll: (self col: (self textoFechaHora: v fecha) ancho: 17);
				nextPutAll: (self col: v idFuncion printString ancho: 6);
				nextPutAll: (self col: (v esDirecta ifTrue: ['-'] ifFalse: [v idReserva printString]) ancho: 8);
				nextPutAll: (self col: v textoButacas ancho: 30);
				nextPutAll: (self col: v textoMedioPago ancho: 20);
				nextPutAll: (self textoMoneda: v monto); cr].
		ws nextPutAll: 'TOTAL: ' , (self textoMoneda: (admin totalDe: admin todasLasVentas)).
		self mostrar: ws contents]</body>

</methods>

<methods>
<class-id>VentanaCine</class-id> <category>consultas</category>

<body package="CineTeatro" selector="consultaSalaLibre">consultaSalaLibre
	self ejecutar: [| s f1 h1 f2 h2 ws |
		s := self elegir: [:x | x printString] de: admin salas titulo: 'Sala'.
		f1 := self pedirFecha: 'Desde fecha' inicial: Date today.
		h1 := self pedirHora: 'Desde hora' inicial: (Time fromSeconds: 18 * 3600).
		f2 := self pedirFecha: 'Hasta fecha' inicial: f1 validando: [:d | admin validarDesde: f1 hasta: d].
		h2 := self pedirHora: 'Hasta hora' inicial: (Time fromSeconds: 23 * 3600) validando: [:h | admin validarDesde: f1 hora: h1 hasta: f2 hora: h].
		ws := self nuevoTexto: 'CONSULTA 1 - DISPONIBILIDAD DE SALA'.
		ws nextPutAll: s nombre , ' entre ' , (self textoFecha: f1) , ' ' , (self textoHora: h1) , ' y ' , (self textoFecha: f2) , ' ' , (self textoHora: h2) , ': '.
		(admin salaLibre: s id desde: f1 hora: h1 hasta: f2 hora: h2)
			ifTrue: [ws nextPutAll: 'LIBRE (se puede programar una nueva funcion)'; cr]
			ifFalse: [
				ws nextPutAll: 'OCUPADA. Funciones en ese horario:'; cr.
				self escribirFunciones: (admin funcionesEnSala: s id desde: (admin segundosDe: f1 hora: h1) hasta: (admin segundosDe: f2 hora: h2)) en: ws].
		self mostrar: ws contents]</body>

<body package="CineTeatro" selector="consultaFuncionesPorFecha">consultaFuncionesPorFecha
	self ejecutar: [| f ws |
		f := self pedirFecha: 'Fecha' inicial: Date today.
		ws := self nuevoTexto: 'CONSULTA 2 - FUNCIONES DEL ' , (self textoFecha: f).
		self escribirFunciones: (admin funcionesDelDia: f) en: ws.
		self mostrar: ws contents]</body>

<body package="CineTeatro" selector="consultaFuncionesPorObra">consultaFuncionesPorObra
	self ejecutar: [| o ws |
		o := self elegir: [:x | x printString] de: admin obras titulo: 'Pelicula/obra'.
		ws := self nuevoTexto: 'CONSULTA 2 - FUNCIONES DE "' , o titulo , '"'.
		self escribirFunciones: (admin funcionesDeObra: o id) en: ws.
		self mostrar: ws contents]</body>

<body package="CineTeatro" selector="consultaReservasPendientes">consultaReservasPendientes
	self ejecutar: [| ws lista |
		lista := admin sociosConReservasPendientes.
		ws := self nuevoTexto: 'CONSULTA 3 - CLIENTES CON RESERVAS PENDIENTES DE PAGO'.
		lista isEmpty ifTrue: [ws nextPutAll: '(no hay reservas pendientes)'; cr].
		lista do: [:par | | p |
			p := admin personaId: par key idPersona.
			ws cr; nextPutAll: (self descripcionSocio: par key) , ' | DNI ' , p dni , ' | Cel ' , p celular , ' | ' , p email; cr.
			par value do: [:r |
				ws nextPutAll: '   Reserva #' , r id printString , ' butacas ' , r textoButacas , ' | a pagar ' , (self textoMoneda: (admin montoReserva: r)).
				ws nextPutAll: ((admin esCancelable: r) ifTrue: [' | aun cancelable'] ifFalse: [' | YA NO SE PUEDE ANULAR: DEBE PAGARLA']); cr.
				ws nextPutAll: '      funcion ' , (self descripcionCortaFuncion: (admin funcionId: r idFuncion)); cr]].
		self mostrar: ws contents]</body>

<body package="CineTeatro" selector="consultaMejoresCriticas">consultaMejoresCriticas
	self ejecutar: [| ws pos |
		ws := self nuevoTexto: 'CONSULTA 4 - PELICULAS EN CARTELERA CON MEJORES CRITICAS'.
		pos := 0.
		admin peliculasEnCarteleraPorCriticas do: [:o |
			pos := pos + 1.
			ws nextPutAll: pos printString , '. ' , (self col: o titulo ancho: 28) , 'promedio ' , (self textoDecimal: o promedioCriticas) , ' (' , o criticas size printString , ' criticas)'; cr].
		pos = 0 ifTrue: [ws nextPutAll: '(no hay peliculas en cartel con criticas)'].
		self mostrar: ws contents]</body>

<body package="CineTeatro" selector="consultaIngresos">consultaIngresos
	self ejecutar: [| f1 f2 r ws |
		f1 := self pedirFecha: 'Desde' inicial: (Date today subtractDays: 30).
		f2 := self pedirFecha: 'Hasta' inicial: Date today validando: [:d | admin validarDesde: f1 hasta: d].
		r := admin resumenIngresosDesde: f1 hasta: f2.
		ws := self nuevoTexto: 'CONSULTA 5 - RESUMEN DE INGRESOS DEL ' , (self textoFecha: f1) , ' AL ' , (self textoFecha: f2).
		ws nextPutAll: 'Cantidad de ventas: ' , (r at: #ventas) size printString; cr; cr.
		ws nextPutAll: (self col: 'Tipo de cliente' ancho: 18) , (self col: 'Entradas' ancho: 10) , 'Importe'; cr.
		ws nextPutAll: (self col: 'Socios' ancho: 18) , (self col: (r at: #entradasSocios) printString ancho: 10) , (self textoMoneda: (r at: #totalSocios)); cr.
		ws nextPutAll: (self col: 'No socios' ancho: 18) , (self col: (r at: #entradasNoSocios) printString ancho: 10) , (self textoMoneda: (r at: #totalNoSocios)); cr.
		ws nextPutAll: (self linea: 45); cr.
		ws nextPutAll: (self col: 'TOTAL' ancho: 18) , (self col: ((r at: #entradasSocios) + (r at: #entradasNoSocios)) printString ancho: 10) , (self textoMoneda: (r at: #total)); cr.
		self mostrar: ws contents]</body>

<body package="CineTeatro" selector="consultaOcupacion">consultaOcupacion
	self ejecutar: [| ws |
		ws := self nuevoTexto: 'CONSULTA 6 - OCUPACION PROMEDIO DE CADA PELICULA/OBRA'.
		ws nextPutAll: (self col: 'Pelicula/obra' ancho: 30) , (self col: 'Tipo' ancho: 16) , (self col: 'Funciones' ancho: 11) , 'Ocupacion'; cr.
		admin ocupacionPromedioPorObra do: [:fila |
			ws nextPutAll: (self col: (fila at: 1) titulo ancho: 30) , (self col: (fila at: 1) tipoTexto ancho: 16) , (self col: (fila at: 2) printString ancho: 11) , (self textoDecimal: (fila at: 3)) , ' %'; cr].
		self mostrar: ws contents]</body>

<body package="CineTeatro" selector="consultaAgotadas">consultaAgotadas
	self ejecutar: [| ws |
		ws := self nuevoTexto: 'CONSULTA 7 - FUNCIONES AGOTADAS'.
		self escribirFunciones: admin funcionesAgotadas en: ws.
		self mostrar: ws contents]</body>

<body package="CineTeatro" selector="consultaButacas">consultaButacas
	self ejecutar: [| f r ws |
		f := self elegirFuncion: 'Funcion' entre: (admin ordenarFunciones: admin funciones).
		r := admin butacasDeFuncion: f id.
		ws := self nuevoTexto: 'CONSULTA 8 - BUTACAS DE LA FUNCION ' , (self descripcionCortaFuncion: f).
		ws nextPutAll: 'Ocupadas (' , (r at: 1) size printString , '): '.
		(r at: 1) do: [:c | ws nextPutAll: c] separatedBy: [ws space].
		ws cr; nextPutAll: 'Disponibles (' , (r at: 2) size printString , '): '.
		(r at: 2) do: [:c | ws nextPutAll: c] separatedBy: [ws space].
		ws cr; cr; nextPutAll: (self planoDe: f).
		self mostrar: ws contents]</body>

<body package="CineTeatro" selector="consultaReservasVencidas">consultaReservasVencidas
	self ejecutar: [| ws lista |
		lista := admin reservasVencidasSinPagar.
		ws := self nuevoTexto: 'CONSULTA 9 - RESERVAS VENCIDAS SIN PAGAR (funcion en menos de 24 horas)'.
		lista isEmpty ifTrue: [ws nextPutAll: '(no hay reservas vencidas sin pagar)'; cr].
		lista do: [:r |
			ws nextPutAll: (self descripcionReserva: r) , ' | a pagar ' , (self textoMoneda: (admin montoReserva: r)); cr].
		self mostrar: ws contents]</body>

<body package="CineTeatro" selector="consultaCarteleraPorTipo">consultaCarteleraPorTipo
	self ejecutar: [| tipo ws lista |
		tipo := self elegir: [:t | t = #pelicula ifTrue: ['Peliculas'] ifFalse: ['Obras de teatro']] de: #(#pelicula #teatro) titulo: 'Tipo de espectaculo'.
		lista := admin obrasEnCarteleraDeTipo: tipo.
		ws := self nuevoTexto: 'CONSULTA 10 - EN CARTELERA: ' , (tipo = #pelicula ifTrue: ['PELICULAS'] ifFalse: ['OBRAS DE TEATRO']).
		lista isEmpty ifTrue: [ws nextPutAll: '(no hay espectaculos de ese tipo en cartel)'; cr].
		lista do: [:o | ws nextPutAll: o printString; cr].
		self mostrar: ws contents]</body>

</methods>

<methods>
<class-id>VentanaCine</class-id> <category>persistencia</category>

<body package="CineTeatro" selector="cargarDatosPrueba">cargarDatosPrueba
	self ejecutar: [
		(self confirmar: 'Se borraran TODOS los datos actuales y se cargaran datos de prueba. Continuar?') ifTrue: [
			admin cargarDatosPrueba.
			self mostrarBienvenida]]</body>

<body package="CineTeatro" selector="recargarDisco">recargarDisco
	self ejecutar: [
		admin := AdministradorCine enArchivo: admin archivo.
		self mostrarBienvenida]</body>

</methods>

</st-source>
