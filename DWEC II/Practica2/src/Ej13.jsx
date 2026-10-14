function Producto ({prod, cantidad}){
  
  return (
    <h5 >
      {cantidad} x {prod.nombre} ( {prod.precio} € ) = {prod.precio*cantidad};
    </h5>
  )
}

export default function Ej13() {
  return (
    <>
        <h1>ej13</h1>
        <Producto prod={{ nombre: 'Teclado', precio: 49.9 }} cantidad={2} /> 
        <Producto prod={{ nombre: '1', precio: 49.9 }} cantidad={2} /> 
        <Producto prod={{ nombre: '2', precio: 49.9 }} cantidad={2} /> 
        <Producto prod={{ nombre: '3', precio: 49.9 }} cantidad={2} /> 
    </>
  )
}

