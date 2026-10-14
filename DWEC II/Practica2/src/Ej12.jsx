function Insignia (props){
  
  return (
    <h1 style={{color: props.color}}>
        {props.texto}
    </h1>
  )
}

export default function Ej12() {
  return (
    <>
        <h1>ej12</h1>

      <Insignia texto={"React"} color={"red"}/>
      <br />
      <Insignia texto={"Javascript"} color={"yellow"}/>
      <br />
      <Insignia texto={"CSS"} color={"pink"}/>
    </>
  )
}

