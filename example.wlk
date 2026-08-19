object paquete {
  var destino = matrix
  var pago = false
  
  method precio() = destino.precio()
  
  method pagar() {
    pago = true
  }

  method estaPago() = pago

  method puedeSerEntregadoPor(persona) {
    return self.estaPago() && destino.dejaPasar(persona)
  }
  method destino(_destino){
    destino = _destino
  }
}

object brooklyn {
  method precio() = 150
  method dejaPasar(persona) = persona.peso() <= 1000
}

object matrix {
  method precio() = 500
  method dejaPasar(persona) = persona.puedeLlamar()
}


object jeanGray {
  method peso() = 65
  method puedeLlamar() = true
}

object neo {
  var tieneCredito = true
  method peso() = 0
  method puedeLlamar() = tieneCredito
}

class saraConnor {
  var pesoPropio
  var vehiculo = moto  // o camion

  method peso() = pesoPropio + vehiculo.peso()
  method puedeLlamar() = false
}


object moto {
  method peso() = 100
}

class camion {
  var acoplados = 0
  method peso() = 500 + acoplados * 500
  method agregarAcoplado() {
    acoplados += 1
  }
}