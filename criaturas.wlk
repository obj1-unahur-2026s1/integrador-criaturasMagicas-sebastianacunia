import roles.*
class Criatura {
    var property poderMagico
    const property astucia
    //const rolesDisponibles = #{guardian, Domador, hechicero}
    var rol

    method ritualDeCambioDeRol() { rol = rol.cambioDeRol() }
    method poderOfensivo() {poderMagico * 10 + self.poderExtraPorRol()}
    method poderExtraPorRol() = rol.poderOfensivo()
    method esCriaturaAstuta()
    method esCriaturaExtraordinaria() = rol.esExtraordinario(self)
    method esCriaturaFormidable() = self.esCriaturaAstuta() || self.esCriaturaExtraordinaria()

}
class Duende inherits Criatura{

    override method poderOfensivo() { super() * 1.1 }
    override method esCriaturaAstuta() = false

}
class Hada inherits Criatura{
    var kmQuePuedeVolar = 2
    
    //method kmQuePuedeVolar() = kmQuePuedeVolar
    
    method aumetarRangoDeVuelo(cantidad) {
        kmQuePuedeVolar = (kmQuePuedeVolar + cantidad).min(25)
    }
    override method esCriaturaAstuta() = self.astucia() > 50
    override method esCriaturaExtraordinaria() = super() && kmQuePuedeVolar > 10

}



