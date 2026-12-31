#!/usr/bin/env bash
set -euo pipefail
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd -P)"
cd "$PROJECT_DIR"
: "${CAPTURE_URL:?Set CAPTURE_URL to the exact preview URL}"
: "${CAPTURE_DIR:?Set CAPTURE_DIR to the evidence directory}"
/usr/bin/time -p node --input-type=module - <<'CAPTURE'
import { createRequire } from 'node:module'
import { readFileSync, mkdirSync } from 'node:fs'
import { join, resolve } from 'node:path'

const run = async () => {
  const url = process.env.CAPTURE_URL
  const output = resolve(process.env.CAPTURE_DIR)
  const runtime = join(process.env.HOME, '.local/share/omgithub-playwright')
  const require = createRequire(join(runtime, 'package.json'))
  const { chromium } = require('playwright')
  const configPath = join(runtime, process.platform === 'darwin' ? 'metal.json' : 'linux.json')
  let config
  try { config = JSON.parse(readFileSync(configPath, 'utf8')) }
  catch (error) { throw Object.assign(new Error(`Browser configuration unavailable: ${error.message}`), { exitCode: 75 }) }
  if (process.platform === 'linux') {
    try { process.env.DISPLAY ||= ':' + readFileSync(join(runtime, 'display'), 'utf8').trim() }
    catch (error) { throw Object.assign(new Error(`Browser display unavailable: ${error.message}`), { exitCode: 75 }) }
  }
  mkdirSync(output, { recursive: true })
  let browser
  let failure
  const origin = new URL(url).origin
  try {
    try { browser = await chromium.launch({ ...config.browser.launchOptions, timeout: 30000 }) }
    catch (error) { throw Object.assign(error, { exitCode: 75 }) }
    for (const [name, width, height] of [['desktop', 1280, 800], ['mobile', 390, 844]]) {
      let page
      try { page = await browser.newPage({ viewport: { width, height }, deviceScaleFactor: 1, isMobile: name === 'mobile', hasTouch: name === 'mobile' }) }
      catch (error) { throw Object.assign(error, { exitCode: 75 }) }
      page.setDefaultTimeout(20000)
      const pageErrors = []
      const badResponses = []
      page.on('pageerror', error => pageErrors.push(error.message))
      page.on('response', response => {
        if (new URL(response.url()).origin === origin && response.status() >= 400) badResponses.push(`${response.status()} ${response.url()}`)
      })
      let response
      try { response = await page.goto(url, { waitUntil: 'load', timeout: 45000 }) }
      catch (error) {
        await page.close().catch(() => {})
        throw Object.assign(error, { exitCode: 75 })
      }
      if (!response?.ok()) {
        const status = response?.status()
        await page.close().catch(() => {})
        throw Object.assign(new Error(`Preview returned HTTP ${status ?? 'no response'} for ${url}`), { exitCode: !status || status >= 500 || status === 408 || status === 429 ? 75 : 1 })
      }
      try {
        await page.locator('#game-shell').waitFor({ state: 'visible', timeout: 15000 })
        await page.locator('#world').waitFor({ state: 'visible', timeout: 15000 })
        await page.waitForFunction(() => {
          const canvas = document.querySelector('#world')
          if (document.readyState !== 'complete' || !canvas || canvas.width < 1 || canvas.height < 1) return false
          const ctx = canvas.getContext('2d')
          if (!ctx) return false
          const p = ctx.getImageData(20, 20, 1, 1).data
          return p[3] > 0
        }, null, { timeout: 15000 })
        await page.locator('#start').waitFor({ state: 'visible', timeout: 5000 })
        await page.waitForTimeout(500)
        if (pageErrors.length) throw new Error(`JavaScript rendering error: ${pageErrors.join('; ')}`)
        const nonTransient = badResponses.filter(item => !/^5\d\d /.test(item))
        if (nonTransient.length) throw new Error(`Preview asset request failed: ${nonTransient.join('; ')}`)
        if (badResponses.length) throw Object.assign(new Error(`Temporary preview response failure: ${badResponses.join('; ')}`), { exitCode: 75 })
        await page.screenshot({ path: join(output, `final-${name}.png`), fullPage: true, timeout: 30000 })
        console.log(`Captured ${name} ${width}x${height}: ${join(output, `final-${name}.png`)}`)
      } catch (error) {
        if (error.exitCode) throw error
        if (error.name === 'TimeoutError') {
          const shellVisible = await page.locator('#game-shell').isVisible().catch(() => false)
          const screenshotExists = await page.locator('#world').isVisible().catch(() => false)
          throw Object.assign(new Error(`${shellVisible && screenshotExists ? 'Capture/render timed out' : 'Preview content did not render'} (${name}): ${error.message}`), { exitCode: shellVisible && screenshotExists ? 75 : 1 })
        }
        throw Object.assign(error, { exitCode: 1 })
      } finally {
        await page.close().catch(error => { console.error(`Could not close capture page: ${error.message}`) })
      }
    }
  } catch (error) {
    failure = error
  } finally {
    if (browser) {
      try { await browser.close() }
      catch (error) {
        console.error(`Could not close capture browser: ${error.message}`)
        failure ||= Object.assign(error, { exitCode: 75 })
      }
    }
  }
  if (failure) {
    console.error(failure)
    process.exitCode = failure.exitCode || 1
  }
}

await run()
CAPTURE
