// Bloque 1 — Tu primer componente 

// Nivel 2
// Crea un componente Cartelera que use <Pelicula /> tres veces seguidas dentro de un <div>.
// Prueba a definir function Pelicula() dentro de function Cartelera() (un componente anidado dentro de otro).
// Aunque “funcione”, ¿qué inconveniente le ves a hacerlo así?

export function Pelicula() {
    return (
      <h2> El gato con botas </h2>
    )
}

export default function Cartelera() {
  return (
    <>
      <Pelicula/>
      <Pelicula/>
      <Pelicula/>
    </>
  )
}


