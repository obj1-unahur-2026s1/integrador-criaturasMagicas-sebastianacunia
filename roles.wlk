import criaturas.*
// roles
object guardian {

    method poderOfensivo() = 100
    method esExtraordinario(criatura) = criatura.poderMagico() > 50
    method siguienteRol() = new Domador(mascotas=#{new Mascota(edad=1,tieneCuernos=false)})


}
class Domador {
    const mascotas = #{}

    method agregarMascota(mascota) {
        mascotas.add(mascota)
    }

    method poderOfensivo() = 150 * mascotas.sum({m => m.tieneCuernos()})
    method esExtraordinario(criatura) = criatura.poderMagico() >= 15 && mascotas.all({m => m.esVeterana()})
    method siguienteRol() = if (mascotas.any({m => m.tieneCuernos()})) hechicero else self.error("Ritual cancelado")
}
object hechicero {

    method poderOfensivo() = 0
    method esExtraordinario() = true
    method siguienteRol() = guardian

}
class Mascota{
    const edad
    const property tieneCuernos

    method esVeterana() = edad >= 10
}