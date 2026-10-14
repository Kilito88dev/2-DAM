function Insignia ({texto, color}){
  
  return (
    <h1 style={{color: color}}>
        {texto}
    </h1>
  )
}

function Ej11() {
  return (
    <>
      <Insignia texto={"React"} color={"red"}/>
      <br />
      <Insignia texto={"Javascript"} color={"yellow"}/>
      <br />
      <Insignia texto={"CSS"} color={"pink"}/>
    </>
  )
}

export default Ej11
