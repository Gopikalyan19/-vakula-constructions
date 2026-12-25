// Spacing scale = design pixels on the 1472px artboard, emitted as rem so the page scales fluidly.
const px = { px: '1px' }; for (let i = 0; i <= 1400; i += 0.5) px[i] = i / 16 + 'rem';
const fs = {}; for (let i = 9; i <= 120; i += 0.5) fs[i] = i / 16 + 'rem';
module.exports = {
  content: ['./.build/*.html'],
  theme: {
    screens: { sm: '640px', lg: '1152px' },
    spacing: px, fontSize: fs,
    extend: {
      lineHeight: px, borderRadius: { card: '0.25rem' }, maxWidth: px, minHeight: px,
      fontFamily: { sans: ['Overpass', 'system-ui', 'sans-serif'], mono: ['"Overpass Mono"', 'ui-monospace', 'monospace'] },
      colors: { paper: '#fefcfd', ink: '#222021', mute: '#6f6d6e', line: '#e9e6e5', coal: '#262425', panel: '#363435', cream: '#f7eedd', espresso: '#352821' },
      keyframes: { slide: { to: { transform: 'translateX(-50%)' } } },
      animation: { logos: 'slide 90s linear infinite', words: 'slide 80s linear infinite' }
    }
  }
}
