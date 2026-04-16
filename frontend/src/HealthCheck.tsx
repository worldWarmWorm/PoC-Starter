import { useState, useEffect } from 'react'

function HealthCheck() {
    const [status, setStatus] = useState<string>('Connecting...')

    useEffect(() => {
        fetch('/api/health-check')
            .then(res => res.json())
            .then(data => setStatus(data.message || 'Unknown response'))
            .catch(err => setStatus(`Error: ${err.message}`))
    }, [])

    return (
        <div style={{
            minHeight: '100vh',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            fontFamily: 'system-ui, sans-serif',
            background: '#f8fafc'
        }}>
            <div style={{ padding: '2rem', background: 'white', borderRadius: '8px', boxShadow: '0 4px 6px -1px rgb(0 0 0 / 0.1)' }}>
                <h2 style={{ color: status === 'Backend is on!' ? '#16a34a' : '#dc2626' }}>
                    ⚡ {status}
                </h2>
            </div>
        </div>
    )
}

export default HealthCheck