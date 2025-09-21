import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './app/App'
import './index.css'
import { BrowserRouter } from 'react-router-dom'

ReactDOM.createRoot(document.getElementById('root')!).render(
  <React.StrictMode>
  <BrowserRouter>
      <main className='dark text-foreground bg-background h-full'>
        <App />
      </main>
    </BrowserRouter>
  </React.StrictMode>
)
