object cuartel {

  const evas = []
  const pilotos = []

  method registrarEva(unEva) {

    if (evas.contains(unEva)) {
      self.error("El EVA ya esta registrado")
    }
    evas.add(unEva)

  }

  method registrarPiloto(unPiloto) {

    if (pilotos.contains(unPiloto)) {
      self.error("El piloto ya esta registrado")
    }
    pilotos.add(unPiloto)

  }

  method evas() {

    return evas

  }

  method pilotos() {

    return pilotos

  }

  method cantidadDeEvas() {

    return evas.size()

  }

  method intentarSincronizar(unPiloto, unEva) {

    unPiloto.sincronizarCon(unEva)

  }

  method ordenarSincronizacionMasiva(unPiloto) {

    evas.forEach({ unEva => self.sincronizarSiPuede(unPiloto, unEva) })

  }

  method sincronizarSiPuede(unPiloto, unEva) {

    if (unPiloto.puedeSincronizarCon(unEva)) {
      unPiloto.sincronizarCon(unEva)
    }

  }

  method promedioPuntosEntrenamiento() {

    if (pilotos.isEmpty()) {
      self.error("No hay pilotos registrados para calcular el promedio")
    }
    return pilotos.sum({ unPiloto => unPiloto.puntosEntrenamiento() }) / pilotos.size()

  }

  method pilotoMasEntrenado() {

    if (pilotos.isEmpty()) {
      self.error("No hay pilotos en la base")
    }
    return pilotos.max({ unPiloto => unPiloto.puntosEntrenamiento() })

  }

  method listaValoresAT() {

    return evas.map({ unEva => unEva.campoAT() })

  }

  method evasDisponiblesPara(unPiloto) {

    return evas.filter({ unEva => unPiloto.puedeSincronizarCon(unEva) })

  }

  method todosLosPilotosPuedenOperar() {

    return pilotos.all({ unPiloto => self.puedeOperarAlgunEva(unPiloto) })

  }

  method puedeOperarAlgunEva(unPiloto) {

    return evas.any({ unEva => unPiloto.puedeSincronizarCon(unEva) })

  }

  method pilotoEstaSatisfecho(unPiloto) {

    return unPiloto.estaSatisfecho()

  }

}

object eva01 {

  var campoAT = 2110
  var energia = 100
  var property horasTranscurridas = 0

  method campoAT() {

    return campoAT

  }

  method energia() {

    return energia

  }

  method sincronizarConPiloto(unPiloto) {

    if (self.puedeSincronizarConPiloto(unPiloto)) {
      energia = energia - 25
      campoAT = (campoAT + 1).min(2150)
      unPiloto.aumentarPuntosEntrenamiento(2)
    }

  }

  method puedeSincronizarConPiloto(unPiloto) {

    return unPiloto.puntosEntrenamiento() >= 4 && self.energia() > 30

  }

  method aumentarEnergia(){

    energia = (energia + horasTranscurridas * 30).min(100)

  }

}

object eva02 {

  var energia = 100
  var modoCombate = standard
  var property horasTranscurridas = 0

  method energia(){

    return energia

  }

  method campoAT(){

    return 2114

  }

  method puedeSincronizarConPiloto(unPiloto) {

    return unPiloto.puntosEntrenamiento() >= 2 && self.energia() > 20

  }

  method sincronizarConPiloto(unPiloto) {

    if (self.puedeSincronizarConPiloto(unPiloto)) {
      modoCombate.aplicarConsecuenciaA02Y(unPiloto)
    }

  }

  method modoCombate() {

    return modoCombate

  }

  method modoCombate(nuevoModo) {

    modoCombate = nuevoModo

  }

  method aumentarEnergia() {

    energia = (energia + 25 * horasTranscurridas).min(100)

  }

  method consumirEnergia(unaEnergia) {

    energia = (energia - unaEnergia).max(0)

  }

}

object eva00 {

  var campoAT = 2100

  method campoAT() {

    return campoAT

  }

  method energia() {

    return 100

  }

  method puedeSincronizarConPiloto(unPiloto) {

    return true

  }

  method sincronizarConPiloto(unPiloto) {

    unPiloto.aumentarPuntosEntrenamiento(1)

  }

  method mejorarCampoAT(unValor) {

    if (unValor > campoAT && unValor <= 2150) {
      campoAT = unValor
    }

  }

}

object standard {

  method aplicarConsecuenciaA02Y(unPiloto){

    unPiloto.aumentarPuntosEntrenamiento(1)
    eva02.consumirEnergia(10)

  }

}

object ataque {

  method aplicarConsecuenciaA02Y(unPiloto){

    unPiloto.aumentarPuntosEntrenamiento(3)
    eva02.consumirEnergia(20)

  }

}

object berserk {

  method aplicarConsecuenciaA02Y(unPiloto){

    unPiloto.aumentarPuntosEntrenamiento(6)
    eva02.consumirEnergia(35)

  }

}

object asuka {

  var puntosEntrenamiento = 5
  var ultimoEvaSincronizado = null

  method puntosEntrenamiento() {

    return puntosEntrenamiento

  }

  method aumentarPuntosEntrenamiento(unosPuntos) {

    puntosEntrenamiento = puntosEntrenamiento + unosPuntos

  }

  method puedeSincronizarCon(unEva) {

    return unEva.puedeSincronizarConPiloto(self)

  }

  method sincronizarCon(unEva) {

    if (self.puedeSincronizarCon(unEva)) {
      unEva.sincronizarConPiloto(self)
      ultimoEvaSincronizado = unEva
    }

  }

  method estaSatisfecho() {

    return ultimoEvaSincronizado != null && ultimoEvaSincronizado.campoAT() > 2115

  }

}

object shinji {

  var puntosEntrenamiento = 2
  var necesitaDescansar = false
  const evasSincronizados = #{}

  method puntosEntrenamiento() {

    return puntosEntrenamiento

  }

  method aumentarPuntosEntrenamiento(unosPuntos) {

    puntosEntrenamiento = puntosEntrenamiento + unosPuntos

  }

  method puedeSincronizarCon(unEva) {

    return unEva.puedeSincronizarConPiloto(self) && not necesitaDescansar

  }

  method sincronizarCon(unEva) {

    if (self.puedeSincronizarCon(unEva)) {
      unEva.sincronizarConPiloto(self)
      evasSincronizados.add(unEva)
      necesitaDescansar = true
    }

  }

  method descansar() {

    necesitaDescansar = false

  }

  method estaSatisfecho() {

    return evasSincronizados.size() == cuartel.cantidadDeEvas()

  }

}

object rei {

  var puntosEntrenamiento = 0
  var cantidadSincronizaciones = 0

  method puntosEntrenamiento() {

    return puntosEntrenamiento

  }

  method aumentarPuntosEntrenamiento(unosPuntos) {

    puntosEntrenamiento = puntosEntrenamiento + unosPuntos

  }

  method puedeSincronizarCon(unEva) {

    return unEva.puedeSincronizarConPiloto(self) && unEva.campoAT() >= 2110 && cantidadSincronizaciones < 5

  }

  method sincronizarCon(unEva) {

    if (self.puedeSincronizarCon(unEva)) {
      unEva.sincronizarConPiloto(self)
      cantidadSincronizaciones = cantidadSincronizaciones + 1
    }

  }

  method estaSatisfecho() {

    return cantidadSincronizaciones >= 1

  }

}