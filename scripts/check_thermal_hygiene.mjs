import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const root = path.resolve(__dirname, '..');
const enhancerPath = path.join(root, 'assets', 'enhancer.js');
const js = fs.readFileSync(enhancerPath, 'utf8');

const issues = [];

if (!js.includes('nm-player-active #exampleModalScrollable')) {
  issues.push('Missing GPU blur release on #exampleModalScrollable during nm-player-active');
}
if (!js.includes('.jw-settings-open #jw-jw-settings-menu.jw-settings-menu')) {
  issues.push('Missing Prime Video JW Player 8.51.18 .jw-settings-open selector fix');
}
if (!js.includes("document.body.classList.contains('nm-player-active')")) {
  issues.push('MutationObserver is not paused during active video playback');
}
if (!js.includes('t > 4.05 && rafId')) {
  issues.push('Offline canvas RAF loop is missing thermal stop guard');
}
if (!js.includes('cancelAnimationFrame(__nmSpringRaf)')) {
  issues.push('Spring animation RAF is not cancelled on visibilitychange hidden');
}

const javaDir = path.join(
  'C:',
  'Users',
  'HP Omnibook X Flip',
  '.gemini',
  'antigravity',
  'brain',
  'e662b58b-6eef-4cc6-8169-c154673217f0',
  'scratch',
  'nm_java',
  'src',
  'com',
  'reactnativecommunity',
  'webview'
);
if (fs.existsSync(javaDir)) {
  const dc = fs.readFileSync(path.join(javaDir, 'NMDisplayController.java'), 'utf8');
  if (!dc.includes('setVideoPlaybackActive')) issues.push('NMDisplayController missing setVideoPlaybackActive');
  if (!dc.includes('detachAssistiveObserver')) issues.push('NMDisplayController missing detachAssistiveObserver');
  const dm = fs.readFileSync(path.join(javaDir, 'NMDownloadManager.java'), 'utf8');
  const m = dm.match(/HLS_MAX_WORKERS\s*=\s*(\d+)/);
  if (!m || Number(m[1]) > 8) issues.push(`HLS_MAX_WORKERS too high: ${m ? m[1] : 'missing'}`);
}

if (issues.length) {
  console.error('THERMAL_HYGIENE_FAIL:');
  for (const i of issues) console.error(' - ' + i);
  process.exit(1);
}
console.log('THERMAL_HYGIENE_OK');
