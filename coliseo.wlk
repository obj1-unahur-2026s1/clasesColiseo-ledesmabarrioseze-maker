class ArmaDeFilo {
  const longitud
  const filo

  method poderDeAtaque() {
    return filo * longitud
  }
}

class ArmaContundente {
  const peso

  method poderDeAtaque() {
    return peso
  }
}

object casco {
  method puntosDeArmadura(unGladiador) {
    return 10
  }
}

object escudo {
  method puntosDeArmadura(unGladiador) {
    return 5 + (unGladiador.destreza() * 0.1)
  }
}

class Gladiador {
  var vida = 100

  method vida() {
    return vida
  }
  
  method destreza()

  method fuerza()

  method poderDeAtaque()

  method defensa()

  method atacarA(unGladiador) {
    unGladiador.recibirDaño((self.poderDeAtaque() - unGladiador.defensa()).max(0))
  }

  method recibirDaño(cantidad) {
    vida = (vida - cantidad).max(0)
  }

  method pelearCon(unGladiador) {
    self.atacarA(unGladiador)
    if (unGladiador.vida() > 0) {
      unGladiador.atacarA(self)
    }
  }

}


class Mirmillon inherits Gladiador {
  const fuerza
  const arma
  var armadura

  override method destreza() {
    return 15
  }

  override method fuerza() {
    return fuerza
  }

  override method poderDeAtaque() {
    return arma.poderDeAtaque() + self.fuerza()
  }

  override method defensa() {
    return armadura.puntosDeArmadura(self) + self.destreza()
  }

  method cambiarArmadura(nuevaArmadura) {
    armadura = nuevaArmadura
  }
}

class Dimachaerus inherits Gladiador {
  var destreza
  const listaDeArmas = []

  override method destreza() {
    return destreza
  }

  override method fuerza() {
    return 10
  }

  override method poderDeAtaque() {
    return self.fuerza() + listaDeArmas.sum({ arma => arma.poderDeAtaque() })
  }

  override method defensa() {
    return self.destreza() / 2
  }

  override method atacarA(unGladiador) {
    super(unGladiador)
    destreza += 1
  }

  method agregarArma(unArma) {
    listaDeArmas.add(unArma)
  }

  method quitarArma(unArma) {
    listaDeArmas.remove(unArma)
  }
}

class Grupo {
  var nombre
  var peleasParticipadas = 0
  const miembros = #{}

  method nombre() {
    return nombre
  }

  method peleasParticipadas() {
    return peleasParticipadas
  }

  method agregarMiembro(unGladiador) {
    miembros.add(unGladiador)
  }

  method quitarMiembro(unGladiador) {
    miembros.remove(unGladiador)
  }

  method miembrosVivos() {
    return miembros.filter({ m => m.vida() > 0 })
  }

  method campeon() {
    return self.miembrosVivos().max({ m => m.poderDeAtaque() })
  }

  method registrarPelea() {
    peleasParticipadas += 1
  }
}

object creadorDeGrupos {

  var nombreGrupo = ""

  method crearGrupo(gladiadorCreador, otroGladiador) {
    
    if (gladiadorCreador.destreza() == 15) {
      nombreGrupo = "mirmillolandia"
    } else {
      nombreGrupo = "D-" + (gladiadorCreador.poderDeAtaque() + otroGladiador.poderDeAtaque())
    }
    
    return new Grupo(nombre = nombreGrupo, miembros = #{gladiadorCreador, otroGladiador})
  }
}

object coliseo {
  method organizarCombate(grupoA, grupoB) {
    grupoA.campeon().pelearCon(grupoB.campeon())
    grupoA.campeon().pelearCon(grupoB.campeon())
    grupoA.campeon().pelearCon(grupoB.campeon())
    grupoA.registrarPelea()
    grupoB.registrarPelea()
  }

  method organizarCombateIndividual(grupo, gladiadorSuelto) {
    if (gladiadorSuelto.vida() > 0) {
      grupo.campeon().pelearCon(gladiadorSuelto)
    }
    if (gladiadorSuelto.vida() > 0) {
      grupo.campeon().pelearCon(gladiadorSuelto)
    }
    if (gladiadorSuelto.vida() > 0) {
      grupo.campeon().pelearCon(gladiadorSuelto)
    }
    grupo.registrarPelea()
  }

  method curarGladiador(unGladiador) {
    if (unGladiador.vida() > 0) {
      unGladiador.recibirDaño(-100)
    }
  }

  method curarGrupo(unGrupo) {
    unGrupo.miembrosVivos().forEach({ m => self.curarGladiador(m) })
  }
}
