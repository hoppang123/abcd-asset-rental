import React, { useEffect, useState } from 'react'
import api from './api'

export default function App() {
  const [assets, setAssets] = useState([])
  const [name, setName] = useState('')

  const load = async () => {
    const res = await api.get('/api/assets')
    setAssets(res.data)
  }

  useEffect(() => {
    load()
  }, [])

  const addAsset = async (e) => {
    e.preventDefault()
    if (!name.trim()) return
    await api.post('/api/assets', { name })
    setName('')
    await load()
  }

  const toggle = async (asset) => {
    if (asset.status === 'AVAILABLE') {
      await api.patch(`/api/assets/${asset.id}/checkout`)
    } else {
      await api.patch(`/api/assets/${asset.id}/return`)
    }
    await load()
  }

  return (
    <div className="container">
      <h1>abcd.com 자산 대여 관리</h1>

      <form className="row" onSubmit={addAsset}>
        <input
          value={name}
          onChange={(e) => setName(e.target.value)}
          placeholder="새 자산 이름"
        />
        <button type="submit">등록</button>
      </form>

      <div className="list">
        {assets.map((asset) => (
          <div className="card" key={asset.id}>
            <div>
              <strong>{asset.name}</strong>
              <div className="muted">상태: {asset.status}</div>
            </div>
            <button onClick={() => toggle(asset)}>
              {asset.status === 'AVAILABLE' ? '대여 처리' : '반납 처리'}
            </button>
          </div>
        ))}
        {assets.length === 0 && <p>등록된 자산이 없습니다.</p>}
      </div>
    </div>
  )
}
