class Dependencia{
    const flotaDeRodados = []
    const pedidos = []
    var cantidadEmpleados

    method agregarAFlota(unRodado){ flotaDeRodados.add(unRodado) }
    method quitarDeFlota(unRodado){ flotaDeRodados.remove(unRodado) }
    method pesoTotalDeFlota() = flotaDeRodados.sum({ r => r.peso() })
    method estaBienEquipada() = flotaDeRodados.size() >= 3 && self.tieneTodosRodadosRapidos()

    method tieneTodosRodadosRapidos() = flotaDeRodados.all({ r => r.velocidad() > 100 })

    method capacidadTotalEnColor(color) = self.rodadosDeColor(color).sum({ r => r.capacidad() })
    method rodadosDeColor(color) = flotaDeRodados.filter({ r => r.color() == color })

    method colorDelRodadoMasRapido() = flotaDeRodados.max({ r => r.velocidad() }).color()
    method capacidadTotalDeLaFlota() = flotaDeRodados.sum({ r => r.capacidad() })
    method capacidadFaltante() = (cantidadEmpleados - self.capacidadTotalDeLaFlota()).max(0)
    method esGrande() = cantidadEmpleados >= 40 and flotaDeRodados.size() >= 5

    method totalPasajerosEnPedidos(){
        return pedidos.sum({ p => p.cantidadDePasajeros() })
    }

    method pedidosQueNoPuedenSerSatisfechos(){
        return pedidos.filter({p => not self.hayAlgunAutoQuePuedaSatisfacer(p)})
    }

    method hayAlgunAutoQuePuedaSatisfacer(unPedido){
        return flotaDeRodados.any({a => unPedido.puedeSatisfacerPedido(a)})
    }


}