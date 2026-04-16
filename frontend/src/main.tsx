import React from 'react'
import ReactDOM from 'react-dom/client'
import HealthCheck from './HealthCheck.tsx'

ReactDOM.createRoot(document.getElementById('root')!).render(
    <React.StrictMode>
        <HealthCheck />
    </React.StrictMode>,
)