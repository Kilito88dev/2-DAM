function FichaAlumno ({nombre, idImagen, size, ciclo, modulos}){
  let url = "https://i.pravatar.cc/70?img="+idImagen
  return (
    <section className="ficha"> 
        <h2>{nombre}</h2> 
        <img src={url} alt={nombre} width={size} height={size} /> 
        <ul> 
          <li><b>Ciclo:</b> {ciclo}</li> 
          <li><b>Módulos aprobados:</b> {modulos}</li> 
        </ul> 
      </section> 
  )
}

export default function Ej14() { 
  return ( 
    <div> 
      <h1>Alumnado de 2º</h1> 
      <FichaAlumno nombre = {"Lucía Ferrer"} idImagen={5} size = {70} ciclo={"SMR"} modulos={8}/>
      <FichaAlumno nombre = {"Lucío Ferrer"} idImagen={7} size = {70} ciclo={"DAM"} modulos={3}/>
    </div> 
  ); 

} 

