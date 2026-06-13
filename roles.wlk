import criaturas.*
// roles
object guardian {

    method poderOfensivo() = 100
    method esExtraordinario(criatura) = criatura.poderMagico() > 50
    method cambioDeRol() = new Domador(mascotas=#{new Mascota(edad=1,tieneCuernos=false)})


}
class Domador {
    const property mascotas = #{}

    method agregarMascota(mascota) {
        mascotas.add(mascota)
    }

    method poderOfensivo() = 150 * mascotas.count({m => m.tieneCuernos()})
    method esExtraordinario(criatura) = criatura.poderMagico() >= 15 && mascotas.all({m => m.esVeterana()})
    method cambioDeRol() = if (mascotas.any({m => m.tieneCuernos()})) hechicero else self.error("Ritual cancelado") 
}
object hechicero {

    method poderOfensivo() = 0
    method esExtraordinario() = true
    method cambioDeRol() = guardian

}
class Mascota{
    const edad
    const property tieneCuernos

    method esVeterana() = edad >= 10
}