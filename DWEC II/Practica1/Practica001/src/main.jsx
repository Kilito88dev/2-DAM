import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import './index.css'
import App1 from './App1.jsx'
import Pelicula from './App12.jsx'

createRoot(document.getElementById('root')).render(
  <StrictMode>
    <App1 />
    <h2>Bloque 2</h2>
    <Pelicula />
  </StrictMode>,
)
