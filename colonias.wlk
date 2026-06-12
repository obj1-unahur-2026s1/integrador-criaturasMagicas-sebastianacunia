class Colonia{
    const property criaturas = #{}

    method poderOfensivo() = criaturas.sum({c => c.poderOfensivo()})
    method conquistarArea(unArea) {
        if (self.poderOfensivo() > unArea.poderDefensivo()) {
            unArea.cambiarColoniaHabitante(self)
        } else {
            criaturas.forEach({c => c.poderMagico() * 0.85})
        }

    }

}
class Area {
    var coloniaHabitante
    method poderDefensivo()
    method cambiarColoniaHabitante(nuevaColonia) {
        coloniaHabitante = nuevaColonia
    }
}
class Claro inherits Area {
    override method poderDefensivo() = 100 + coloniaHabitante.poderOfensivo()
}
class Castillo inherits Area {
    override method poderDefensivo() = 200 * coloniaHabitante.criaturas().count({c => c.esCriaturaFromidable()})
}

// var property position = game.center()
// method text() = position().toString() + "0"position.y().toString()
// method image() = "cell64.png"