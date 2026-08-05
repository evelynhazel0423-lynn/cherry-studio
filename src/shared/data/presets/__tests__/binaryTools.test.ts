import { describe, expect, it } from 'vitest'

import { isRuntimeDependency, PRESETS_BINARY_TOOLS, RUNTIME_INTERPRETERS } from '../binaryTools'

describe('PRESETS_BINARY_TOOLS', () => {
  it('registers anydoc with its canonical npm recipe', () => {
    expect(PRESETS_BINARY_TOOLS.find((tool) => tool.name === 'anydoc')).toMatchObject({
      displayName: 'anydoc',
      tool: 'npm:@firecrawl/anydoc',
      repoUrl: 'https://github.com/firecrawl/anydoc'
    })
  })
})

describe('isRuntimeDependency', () => {
  it('recognizes every registered interpreter, bare or with core:/@version', () => {
    for (const runtime of RUNTIME_INTERPRETERS) {
      expect(isRuntimeDependency(runtime)).toBe(true)
      expect(isRuntimeDependency(`core:${runtime}`)).toBe(true)
      expect(isRuntimeDependency(`${runtime}@1.2.3`)).toBe(true)
    }
  })

  it('rejects package-backend and unrelated specs', () => {
    expect(isRuntimeDependency('npm:ntn')).toBe(false)
    expect(isRuntimeDependency('pipx:something')).toBe(false)
    expect(isRuntimeDependency('gh')).toBe(false)
    expect(isRuntimeDependency('ruby')).toBe(false)
  })
})
