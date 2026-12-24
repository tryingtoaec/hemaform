const held = [null, globalThis], free = [], decoder = new TextDecoder(), encoder = new TextEncoder()
let engine
const span = (at, length) => new Uint8Array(engine.memory.buffer, at >>> 0, length >>> 0)
const read = (at, length) => decoder.decode(span(at, length))
const keep = (value) => {
  if (value === undefined || value === null) return 0
  const slot = free.pop() ?? held.length
  held[slot] = value
  return slot
}
const drop = (slot) => {
  if (slot < 2) return
  held[slot] = null
  free.push(slot)
}
const parse = (at, length, data, count) => JSON.parse(read(at, length), (key, value) => {
  if (!value || typeof value !== 'object') return value
  if ('$' in value) return held[value.$]
  if ('#' in value) return span(data, (count >>> 0) * value['#'])
  if ('%' in value) return (given) => {
    const slot = keep(given)
    if (!engine.hf_back(value['%'], slot)) drop(slot)
  }
  return value
})
const follow = (on, name) => name === '' ? held[on] : name.split('.').reduce((value, part) => value?.[part], held[on])
const env = {
  hf_call(on, name, named, args, listed, data, count) {
    const method = read(name, named), list = parse(args, listed, data, count), target = held[on]
    if (method === '.') return keep(follow(on, list[0]))
    if (method === 'new') return keep(Reflect.construct(target, list))
    return keep(target[method](...list))
  },
  hf_put(on, name, named, value, length) { held[on][read(name, named)] = parse(value, length, 0, 0) },
  hf_number: (on, name, named) => Number(follow(on, read(name, named)) ?? 0),
  hf_text(on, name, named, out, room) {
    const bytes = encoder.encode(String(follow(on, read(name, named)) ?? ''))
    if (bytes.length <= room >>> 0) span(out, bytes.length).set(bytes)
    return bytes.length
  },
  hf_bytes(on, out, room) {
    const value = held[on], bytes = ArrayBuffer.isView(value) ? new Uint8Array(value.buffer, value.byteOffset, value.byteLength) : new Uint8Array(value)
    span(out, Math.min(room >>> 0, bytes.length)).set(bytes.subarray(0, room >>> 0))
    return bytes.length
  },
  hf_drop: drop,
  hf_now: () => performance.now(),
  hf_wall: () => Date.now(),
}
const packed = await fetch('hemaform.wasm.deflate', { cache: 'no-cache' })
const source = new Response(packed.body.pipeThrough(new DecompressionStream('deflate-raw')), { headers: { 'content-type': 'application/wasm' } })
engine = (await WebAssembly.instantiateStreaming(source, { env })).instance.exports
engine.__wasm_call_ctors?.()
engine.hf_start()
