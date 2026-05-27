object cachito{
    var property color = "Rojo"
    method capacidad() = 4
    method velocidad() = 150
    method peso() = 1300
}
object corsaAzul{
    var property color = "Azul"
    method capacidad() = 4
    method velocidad() = 150
    method peso() = 1300
}
object corsaVerde{
    var property color = "Verde"
    method capacidad() = 4
    method velocidad() = 150
    method peso() = 1300
}
class Corsa{
    var color
    method capacidad() = 4
    method velocidad() = 150
    method peso() = 1300
    method color() = color

    method Corsa(unColor){
        color = unColor
    }


}
class Kwid{
    var tieneTanqueAdicional
    var color = "Azul"

    method capacidad() = if(tieneTanqueAdicional) 3 else 4
    method velocidad() = if(tieneTanqueAdicional) 11 else 120
    method peso() = 1200 + if(tieneTanqueAdicional) 150 else 0
    

    method ponerTanqueAdicional(){ tieneTanqueAdicional = true }
    method sacarTanqueAdicional(){ tieneTanqueAdicional = false }
}
object trafic{
    var interior = comodo
    var motor = pulenta
    
    method color() = "Blanco"
    method peso() = 4000 + motor.peso() + interior.peso()
    method velocidad() = motor.velocidad()
    method capacidad() = interior.capacidad()
    

    method cambiarInterior(unInterior){ interior = unInterior }
    method cambiarMotor(unMotor){ motor = unMotor }
}
object comodo{
    method capacidad() = 5
    method peso() = 700
}
object popular{
    method capacidad() = 12
    method peso() = 1000
}
object pulenta{
    method peso() = 800
    method velocidad() = 130
}
object bataton{
    method peso() = 500
    method velocidad() = 80
}

class AutoEspecial{
    const property capacidad
    const property velocidad
    const property peso
    const property color
}

//instancia var autoEspecial = new AutoEspecial(capacidad=1, velocidadMaxima=300, peso=500, color="Negro")

class Pedido{
    const distancia
    var property tiempoMaximo
    var property cantidadDePasajeros
    const coloresIncompatibles = #{}

    method velocidadRequerida(){
        return distancia.div(tiempoMaximo)
    }

    method puedeSatisfacerPedido(unAuto){
        return unAuto.velocidad() >= self.velocidadRequerida() + 10 
        && unAuto.capacidad() >= cantidadDePasajeros
        && not coloresIncompatibles.contains(unAuto.color())
    }

    method agregarColorIncompatible(unColor){
        coloresIncompatibles.add(unColor)
    }

    method acelerar(){
        tiempoMaximo = (tiempoMaximo - 1).max(0)
    }

    method relajar(){
        tiempoMaximo = tiempoMaximo + 1
    }

}