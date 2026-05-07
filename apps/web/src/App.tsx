import { useEffect, useState } from 'react'
import './App.css'

type HealthResponse = {
  status: string
  service: string
}

type BrokerStatusResponse = {
  BROKER_MODE: string
  EXECUTION_MODE: string
  ALLOW_LIVE_ORDERS: boolean
}

type LoadState<T> =
  | { state: 'loading' }
  | { state: 'ready'; data: T }
  | { state: 'error'; message: string }

async function loadJson<T>(url: string): Promise<T> {
  const response = await fetch(url)

  if (!response.ok) {
    throw new Error(`${response.status} ${response.statusText}`)
  }

  return response.json() as Promise<T>
}

function App() {
  const [health, setHealth] = useState<LoadState<HealthResponse>>({ state: 'loading' })
  const [broker, setBroker] = useState<LoadState<BrokerStatusResponse>>({ state: 'loading' })

  useEffect(() => {
    let mounted = true

    async function loadStatus() {
      try {
        const [healthData, brokerData] = await Promise.all([
          loadJson<HealthResponse>('/api/health'),
          loadJson<BrokerStatusResponse>('/api/broker/status')
        ])

        if (!mounted) return

        setHealth({ state: 'ready', data: healthData })
        setBroker({ state: 'ready', data: brokerData })
      } catch (error) {
        if (!mounted) return

        const message = error instanceof Error ? error.message : 'Unknown error'
        setHealth({ state: 'error', message })
        setBroker({ state: 'error', message })
      }
    }

    void loadStatus()

    return () => {
      mounted = false
    }
  }, [])

  const liveOrdersEnabled =
    broker.state === 'ready' ? broker.data.ALLOW_LIVE_ORDERS : false

  return (
    <main className="app-shell">
      <section className="status-panel" aria-labelledby="dashboard-title">
        <div className="panel-heading">
          <p className="eyebrow">Trading Analysis</p>
          <h1 id="dashboard-title">Market Lab</h1>
        </div>

        <dl className="status-grid">
          <div className="status-item">
            <dt>Backend status</dt>
            <dd>
              {health.state === 'ready'
                ? `${health.data.status} (${health.data.service})`
                : health.state === 'error'
                  ? `error: ${health.message}`
                  : 'loading'}
            </dd>
          </div>

          <div className="status-item">
            <dt>Broker mode</dt>
            <dd>{broker.state === 'ready' ? broker.data.BROKER_MODE : broker.state}</dd>
          </div>

          <div className="status-item">
            <dt>Execution mode</dt>
            <dd>{broker.state === 'ready' ? broker.data.EXECUTION_MODE : broker.state}</dd>
          </div>

          <div className="status-item safety">
            <dt>LIVE ORDERS ENABLED:</dt>
            <dd>{String(liveOrdersEnabled)}</dd>
          </div>
        </dl>
      </section>
    </main>
  )
}

export default App
