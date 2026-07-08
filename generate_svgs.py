# -*- coding: utf-8 -*-
import os

base_dir = r"d:\Jaloliddin\hamma narsa\reklama-agency\assets\images\services"

def create_svg(path, title, content_svg, is_hero=True):
    width = 1200 if is_hero else 800
    height = 600 if is_hero else 600
    
    svg = f"""<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {width} {height}" width="100%" height="100%">
  <defs>
    <!-- Glow filter -->
    <filter id="glow" x="-20%" y="-20%" width="140%" height="140%">
      <feGaussianBlur stdDeviation="12" result="blur" />
      <feMerge>
        <feMergeNode in="blur" />
        <feMergeNode in="SourceGraphic" />
      </feMerge>
    </filter>
    <filter id="glow-soft" x="-10%" y="-10%" width="120%" height="120%">
      <feGaussianBlur stdDeviation="6" result="blur" />
      <feMerge>
        <feMergeNode in="blur" />
        <feMergeNode in="SourceGraphic" />
      </feMerge>
    </filter>
    <!-- Gradients -->
    <linearGradient id="grad-dark" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="#070718" />
      <stop offset="50%" stop-color="#0a0a24" />
      <stop offset="100%" stop-color="#12123a" />
    </linearGradient>
    <linearGradient id="grad-accent" x1="0%" y1="0%" x2="100%" y2="0%">
      <stop offset="0%" stop-color="#1A1AFF" />
      <stop offset="50%" stop-color="#0099FF" />
      <stop offset="100%" stop-color="#FF6B35" />
    </linearGradient>
    <linearGradient id="grad-blue" x1="0%" y1="0%" x2="0%" y2="100%">
      <stop offset="0%" stop-color="#00C0FF" />
      <stop offset="100%" stop-color="#0040FF" />
    </linearGradient>
    <linearGradient id="grad-orange" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="#FF9000" />
      <stop offset="100%" stop-color="#FF3000" />
    </linearGradient>
    <linearGradient id="grad-green" x1="0%" y1="0%" x2="0%" y2="100%">
      <stop offset="0%" stop-color="#00FF88" />
      <stop offset="100%" stop-color="#009944" />
    </linearGradient>
    <!-- Pattern for LED pixel grid -->
    <pattern id="pixel-grid" width="6" height="6" patternUnits="userSpaceOnUse">
      <circle cx="3" cy="3" r="1.5" fill="#ffffff" fill-opacity="0.07" />
    </pattern>
  </defs>

  <!-- Background -->
  <rect width="{width}" height="{height}" fill="url(#grad-dark)" />
  <rect width="{width}" height="{height}" fill="url(#pixel-grid)" />
  
  <!-- Subtle ambient glow -->
  <circle cx="{width//2}" cy="{height//2}" r="{width//3}" fill="#0099FF" fill-opacity="0.05" filter="url(#glow)" />
  
  <!-- Outer border/frame -->
  <rect x="15" y="15" width="{width - 30}" height="{height - 30}" rx="16" fill="none" stroke="#ffffff" stroke-opacity="0.05" stroke-width="2" />
  
  <!-- Graphic content -->
  {content_svg}
  
  <!-- Bottom Brand Ribbon -->
  <g transform="translate(40, {height - 50})">
    <rect width="180" height="28" rx="6" fill="#1A1AFF" fill-opacity="0.2" stroke="#0099FF" stroke-opacity="0.3" stroke-width="1" />
    <text x="90" y="18" font-family="'Montserrat', sans-serif" font-weight="800" font-size="11" fill="#0099FF" text-anchor="middle" letter-spacing="1">SHARQreklama</text>
  </g>
  <text x="{width - 40}" y="{height - 32}" font-family="'Inter', sans-serif" font-size="12" fill="#8888AA" text-anchor="end">{title}</text>
</svg>"""
    
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as f:
        f.write(svg)

# Define all content for 10 services
services = {
    "led-ekran": {
        "hero": """
  <!-- Screen frame -->
  <rect x="200" y="100" width="800" height="360" rx="10" fill="#050510" stroke="#0099FF" stroke-width="6" filter="url(#glow)" />
  <!-- Display content -->
  <rect x="210" y="110" width="780" height="340" rx="6" fill="#02020a" />
  <path d="M210 380 Q 400 200, 600 300 T 990 280 L 990 450 L 210 450 Z" fill="url(#grad-blue)" opacity="0.85" />
  <path d="M210 410 Q 500 250, 750 350 T 990 320 L 990 450 L 210 450 Z" fill="url(#grad-orange)" opacity="0.6" />
  <!-- Grid overlay -->
  <rect x="210" y="110" width="780" height="340" rx="6" fill="url(#pixel-grid)" opacity="0.8" />
  <text x="600" y="270" font-family="'Montserrat', sans-serif" font-weight="900" font-size="54" fill="#ffffff" filter="url(#glow)" text-anchor="middle" letter-spacing="4">SHARQ LED</text>
""",
        "gallery-1": """
  <!-- Building facade outline -->
  <path d="M100 50 L 700 50 L 700 550 L 100 550 Z" fill="#0c0c20" stroke="#ffffff" stroke-opacity="0.05" />
  <rect x="150" y="120" width="500" height="280" rx="4" fill="#030310" stroke="#0099FF" stroke-width="4" filter="url(#glow-soft)" />
  <rect x="150" y="120" width="500" height="280" fill="url(#grad-orange)" opacity="0.8" />
  <rect x="150" y="120" width="500" height="280" fill="url(#pixel-grid)" />
  <text x="400" y="270" font-family="'Montserrat', sans-serif" font-weight="900" font-size="28" fill="#ffffff" text-anchor="middle">REKLAMA 24/7</text>
""",
        "gallery-2": """
  <!-- Stage -->
  <path d="M50 480 L 750 480 L 700 520 L 100 520 Z" fill="#15152a" />
  <rect x="120" y="100" width="560" height="320" rx="4" fill="#05050f" stroke="#FF6B35" stroke-width="4" />
  <rect x="120" y="100" width="560" height="320" fill="url(#grad-blue)" opacity="0.9" />
  <rect x="120" y="100" width="560" height="320" fill="url(#pixel-grid)" />
  <text x="400" y="270" font-family="'Montserrat', sans-serif" font-weight="800" font-size="32" fill="#ffffff" text-anchor="middle">CONFERENCE</text>
""",
        "gallery-3": """
  <!-- Pole -->
  <rect x="385" y="350" width="30" height="200" fill="#20203c" stroke="#555" stroke-width="1" />
  <!-- Screen Box -->
  <rect x="200" y="100" width="400" height="250" rx="8" fill="#020208" stroke="#00C0FF" stroke-width="4" filter="url(#glow-soft)" />
  <rect x="208" y="108" width="384" height="234" fill="url(#grad-orange)" opacity="0.8" />
  <rect x="208" y="108" width="384" height="234" fill="url(#pixel-grid)" />
  <text x="400" y="230" font-family="'Montserrat', sans-serif" font-weight="900" font-size="28" fill="#ffffff" text-anchor="middle">BRENDING</text>
"""
    },
    "tablo": {
        "hero": """
  <!-- Pharmacy Cross -->
  <g transform="translate(200, 130)" filter="url(#glow)">
    <path d="M 60 0 L 120 0 L 120 60 L 180 60 L 180 120 L 120 120 L 120 180 L 60 180 L 60 120 L 0 120 L 0 60 L 60 60 Z" fill="url(#grad-green)" />
    <path d="M 65 15 L 115 15 L 115 65 L 165 65 L 165 115 L 115 115 L 115 165 L 65 165 L 65 115 L 15 115 L 15 65 L 65 65 Z" fill="none" stroke="#ffffff" stroke-width="4" opacity="0.5" />
  </g>
  <!-- Running text board -->
  <rect x="440" y="170" width="600" height="120" rx="8" fill="#03030c" stroke="#FF6B35" stroke-width="4" filter="url(#glow)" />
  <text x="740" y="245" font-family="monospace" font-weight="900" font-size="48" fill="#FF6B35" text-anchor="middle" letter-spacing="2">SHARQ 24/7</text>
""",
        "gallery-1": """
  <rect x="100" y="180" width="600" height="180" rx="8" fill="#040410" stroke="#FF3000" stroke-width="3" filter="url(#glow-soft)" />
  <text x="400" y="290" font-family="monospace" font-weight="900" font-size="64" fill="#FF3000" text-anchor="middle" letter-spacing="4">OCHIQ / OPEN</text>
""",
        "gallery-2": """
  <rect x="250" y="100" width="300" height="380" rx="10" fill="#0b0b20" stroke="#0099FF" stroke-width="4" />
  <text x="400" y="160" font-family="'Montserrat', sans-serif" font-weight="700" font-size="28" fill="#0099FF" text-anchor="middle">USD/UZS</text>
  <text x="400" y="240" font-family="monospace" font-weight="900" font-size="42" fill="#00FF88" text-anchor="middle">12 850</text>
  <text x="400" y="320" font-family="'Montserrat', sans-serif" font-weight="700" font-size="28" fill="#0099FF" text-anchor="middle">EUR/UZS</text>
  <text x="400" y="400" font-family="monospace" font-weight="900" font-size="42" fill="#00FF88" text-anchor="middle">13 920</text>
""",
        "gallery-3": """
  <rect x="120" y="120" width="560" height="340" rx="8" fill="#03030c" stroke="#00C0FF" stroke-width="3" />
  <text x="150" y="180" font-family="monospace" font-size="22" fill="#00FF88">QOQON ------- 14:30 - JONADI</text>
  <text x="150" y="240" font-family="monospace" font-size="22" fill="#00FF88">NAMANGAN ----- 15:15 - KUTILMOQDA</text>
  <text x="150" y="300" font-family="monospace" font-size="22" fill="#00FF88">BUXORO ------- 16:00 - JONADI</text>
  <text x="150" y="360" font-family="monospace" font-size="22" fill="#00FF88">SAMARQAND ---- 17:45 - KUTILMOQDA</text>
"""
    },
    "bortma-harflar": {
        "hero": """
  <g transform="translate(150, 150)" filter="url(#glow)">
    <!-- S -->
    <path d="M 50 150 C 10 150, 10 80, 50 80 C 90 80, 90 10, 50 10" fill="none" stroke="#FF3000" stroke-width="48" stroke-linecap="round" opacity="0.3" transform="translate(5, 5)" />
    <path d="M 50 150 C 10 150, 10 80, 50 80 C 90 80, 90 10, 50 10" fill="none" stroke="#00C0FF" stroke-width="40" stroke-linecap="round" />
    <path d="M 50 150 C 10 150, 10 80, 50 80 C 90 80, 90 10, 50 10" fill="none" stroke="#ffffff" stroke-width="12" stroke-linecap="round" opacity="0.9" />
    <!-- H -->
    <g transform="translate(180, 0)">
      <line x1="20" y1="10" x2="20" y2="150" stroke="#FF3000" stroke-width="48" stroke-linecap="round" opacity="0.3" transform="translate(5, 5)" />
      <line x1="20" y1="10" x2="20" y2="150" stroke="#00C0FF" stroke-width="40" stroke-linecap="round" />
      <line x1="120" y1="10" x2="120" y2="150" stroke="#00C0FF" stroke-width="40" stroke-linecap="round" />
      <line x1="20" y1="80" x2="120" y2="80" stroke="#00C0FF" stroke-width="40" stroke-linecap="round" />
      <line x1="20" y1="10" x2="20" y2="150" stroke="#ffffff" stroke-width="12" stroke-linecap="round" opacity="0.9" />
      <line x1="120" y1="10" x2="120" y2="150" stroke="#ffffff" stroke-width="12" stroke-linecap="round" opacity="0.9" />
      <line x1="20" y1="80" x2="120" y2="80" stroke="#ffffff" stroke-width="12" stroke-linecap="round" opacity="0.9" />
    </g>
  </g>
  <text x="680" y="270" font-family="'Montserrat', sans-serif" font-weight="900" font-size="72" fill="#ffffff" filter="url(#glow)" letter-spacing="6">REKLAMA</text>
""",
        "gallery-1": """
  <!-- Wooden Wall -->
  <rect x="80" y="80" width="640" height="380" fill="#3a2512" rx="10" />
  <line x1="80" y1="170" x2="720" y2="170" stroke="#25160a" stroke-width="8" />
  <line x1="80" y1="270" x2="720" y2="270" stroke="#25160a" stroke-width="8" />
  <line x1="80" y1="370" x2="720" y2="370" stroke="#25160a" stroke-width="8" />
  <text x="400" y="290" font-family="'Montserrat', sans-serif" font-weight="900" font-size="54" fill="#FF9000" filter="url(#glow-soft)" text-anchor="middle" letter-spacing="4">OSH MARKAZI</text>
""",
        "gallery-2": """
  <rect x="80" y="80" width="640" height="380" fill="#1c1d2e" rx="10" />
  <polygon points="400,140 440,220 360,220" fill="#00C0FF" filter="url(#glow-soft)" opacity="0.8" />
  <text x="400" y="320" font-family="'Montserrat', sans-serif" font-weight="800" font-size="36" fill="#ffffff" text-anchor="middle">CREATIVE AGENCY</text>
""",
        "gallery-3": """
  <rect x="50" y="320" width="700" height="250" fill="#050510" />
  <text x="400" y="240" font-family="'Montserrat', sans-serif" font-weight="900" font-size="64" fill="#ffffff" filter="url(#glow)" text-anchor="middle" letter-spacing="8">HOTEL</text>
"""
    },
    "lightbox": {
        "hero": """
  <g transform="translate(300, 300)">
    <rect x="-240" y="-20" width="100" height="40" fill="#333" />
    <line x1="-140" y1="0" x2="0" y2="0" stroke="#222" stroke-width="12" />
    <circle cx="0" cy="0" r="190" fill="#111" stroke="#333" stroke-width="10" />
    <circle cx="0" cy="0" r="170" fill="#ffffff" filter="url(#glow)" />
    <circle cx="0" cy="0" r="170" fill="url(#pixel-grid)" opacity="0.1" />
    <path d="M-50, -40 L50, -40 L20, 40 L-20, 40 Z" fill="#1A1AFF" />
    <text x="0" y="90" font-family="'Montserrat', sans-serif" font-weight="900" font-size="32" fill="#070718" text-anchor="middle">COFFEE</text>
  </g>
  <rect x="620" y="160" width="460" height="280" rx="12" fill="#151515" stroke="#0099FF" stroke-width="8" filter="url(#glow)" />
  <rect x="635" y="175" width="430" height="250" rx="4" fill="#ffffff" />
  <text x="850" y="320" font-family="'Montserrat', sans-serif" font-weight="900" font-size="54" fill="#000000" text-anchor="middle">OPEN</text>
""",
        "gallery-1": """
  <rect x="150" y="100" width="500" height="350" rx="6" fill="#ffffff" stroke="#FF6B35" stroke-width="6" filter="url(#glow-soft)" />
  <text x="400" y="290" font-family="'Montserrat', sans-serif" font-weight="900" font-size="48" fill="#111111" text-anchor="middle">BOUTIQUE</text>
""",
        "gallery-2": """
  <circle cx="400" cy="270" r="160" fill="#ffffff" stroke="#111" stroke-width="12" filter="url(#glow-soft)" />
  <text x="400" y="290" font-family="'Montserrat', sans-serif" font-weight="800" font-size="42" fill="#FF6B35" text-anchor="middle">COFFEE</text>
""",
        "gallery-3": """
  <rect x="100" y="150" width="600" height="240" rx="6" fill="#111" stroke="#00FF88" stroke-width="4" />
  <rect x="110" y="160" width="580" height="220" fill="#fff" />
  <text x="250" y="270" font-family="sans-serif" font-weight="bold" font-size="28" fill="#222">BURGER - 25k</text>
  <text x="550" y="270" font-family="sans-serif" font-weight="bold" font-size="28" fill="#222">COLA - 10k</text>
"""
    },
    "stella": {
        "hero": """
  <g transform="translate(480, 60)" filter="url(#glow)">
    <rect x="-80" y="440" width="160" height="40" rx="6" fill="#444" />
    <rect x="-60" y="0" width="120" height="440" rx="10" fill="#15152a" stroke="#00C0FF" stroke-width="4" />
    <rect x="-45" y="40" width="90" height="100" rx="6" fill="#0099FF" opacity="0.3" />
    <path d="M-20, 60 L20, 60 L0, 110 Z" fill="#ffffff" />
    <rect x="-45" y="160" width="90" height="100" rx="6" fill="#FF6B35" opacity="0.3" />
    <text x="0" y="220" font-family="'Montserrat', sans-serif" font-weight="900" font-size="24" fill="#ffffff" text-anchor="middle">AUTO</text>
    <rect x="-45" y="280" width="90" height="120" rx="6" fill="#03030c" />
    <text x="0" y="325" font-family="monospace" font-weight="bold" font-size="18" fill="#00FF88">AI-95</text>
    <text x="0" y="350" font-family="monospace" font-weight="bold" font-size="18" fill="#ffffff">12 400</text>
  </g>
""",
        "gallery-1": """
  <rect x="320" y="50" width="160" height="460" rx="8" fill="#07071c" stroke="#FF3000" stroke-width="4" filter="url(#glow-soft)" />
  <text x="400" y="120" font-family="sans-serif" font-weight="bold" font-size="28" fill="#FF3000" text-anchor="middle">PETROL</text>
  <text x="400" y="220" font-family="monospace" font-size="24" fill="#00FF88" text-anchor="middle">95 - 12.500</text>
  <text x="400" y="280" font-family="monospace" font-size="24" fill="#00FF88" text-anchor="middle">92 - 10.800</text>
  <text x="400" y="340" font-family="monospace" font-size="24" fill="#00FF88" text-anchor="middle">DT - 13.100</text>
""",
        "gallery-2": """
  <rect x="300" y="80" width="200" height="400" rx="4" fill="#202030" stroke="#0099FF" stroke-width="2" />
  <rect x="310" y="100" width="180" height="70" fill="#fff" />
  <text x="400" y="145" font-family="sans-serif" font-weight="bold" font-size="18" fill="#111" text-anchor="middle">SHARQ HOLDING</text>
  <rect x="310" y="190" width="180" height="70" fill="#fff" />
  <text x="400" y="235" font-family="sans-serif" font-weight="bold" font-size="18" fill="#111" text-anchor="middle">CREATIVE LAB</text>
""",
        "gallery-3": """
  <rect x="340" y="50" width="120" height="450" fill="#111" stroke="#fff" stroke-opacity="0.2" stroke-width="4" />
  <circle cx="400" cy="150" r="40" fill="url(#grad-blue)" filter="url(#glow-soft)" />
  <text x="400" y="300" font-family="'Montserrat', sans-serif" font-weight="900" font-size="28" fill="#fff" text-anchor="middle">AUTO</text>
"""
    },
    "roll-up-va-shtendr": {
        "hero": """
  <!-- Roll Up Stand -->
  <g transform="translate(180, 80)">
    <rect x="-10" y="400" width="220" height="20" fill="#555" rx="3" />
    <rect x="90" y="420" width="20" height="15" fill="#333" />
    <rect x="0" y="20" width="200" height="380" fill="url(#grad-blue)" stroke="#ffffff" stroke-opacity="0.2" stroke-width="2" />
    <path d="M0 300 Q 100 200, 200 300 L 200 400 L 0 400 Z" fill="url(#grad-orange)" opacity="0.5" />
    <text x="100" y="120" font-family="'Montserrat', sans-serif" font-weight="900" font-size="24" fill="#ffffff" text-anchor="middle">EXPO 2026</text>
    <text x="100" y="160" font-family="'Inter', sans-serif" font-size="14" fill="#ffffff" text-anchor="middle">SHARQreklama</text>
  </g>
  <!-- Shtendr -->
  <g transform="translate(620, 140)">
    <polygon points="120,0 200,320 220,320 130,0" fill="#5c3a21" />
    <polygon points="120,0 40,320 20,320 110,0" fill="#5c3a21" />
    <polygon points="112,20 185,290 65,290 108,20" fill="#1e1e1e" />
    <text x="125" y="110" font-family="'Montserrat', sans-serif" font-weight="700" font-size="18" fill="#FF9000" text-anchor="middle">MENU</text>
    <text x="125" y="160" font-family="sans-serif" font-size="14" fill="#fff" text-anchor="middle">Coffee - 15k</text>
    <text x="125" y="200" font-family="sans-serif" font-size="14" fill="#fff" text-anchor="middle">Croissant - 12k</text>
  </g>
""",
        "gallery-1": """
  <rect x="250" y="50" width="300" height="450" fill="url(#grad-blue)" stroke="#ccc" stroke-width="4" />
  <text x="400" y="180" font-family="'Montserrat', sans-serif" font-weight="900" font-size="36" fill="#fff" text-anchor="middle">NEW PRODUCT</text>
  <text x="400" y="240" font-family="sans-serif" font-size="20" fill="#eee" text-anchor="middle">Biznesingiz uchun</text>
""",
        "gallery-2": """
  <polygon points="400,50 480,450 320,450" fill="#3a2212" />
  <polygon points="400,70 460,430 340,430" fill="#1a1a1a" />
  <text x="400" y="160" font-family="sans-serif" font-size="28" fill="#FF9000" text-anchor="middle">MENU</text>
  <text x="400" y="230" font-family="sans-serif" font-size="20" fill="#ffffff" text-anchor="middle">Lagmon - 25 000</text>
  <text x="400" y="280" font-family="sans-serif" font-size="20" fill="#ffffff" text-anchor="middle">Somsa - 8 000</text>
""",
        "gallery-3": """
  <rect x="280" y="100" width="240" height="360" rx="8" fill="#ffffff" stroke="#333" stroke-width="8" />
  <rect x="290" y="110" width="220" height="340" fill="#FF3000" />
  <text x="400" y="250" font-family="'Montserrat', sans-serif" font-weight="900" font-size="48" fill="#ffffff" text-anchor="middle">SALE</text>
  <text x="400" y="320" font-family="'Montserrat', sans-serif" font-weight="700" font-size="32" fill="#ffffff" text-anchor="middle">-50%</text>
"""
    },
    "avto-reklama": {
        "hero": """
  <!-- Delivery Van Graphic Mockup -->
  <g transform="translate(200, 150)">
    <circle cx="200" cy="240" r="50" fill="#111" stroke="#333" stroke-width="4" />
    <circle cx="200" cy="240" r="20" fill="#ccc" />
    <circle cx="600" cy="240" r="50" fill="#111" stroke="#333" stroke-width="4" />
    <circle cx="600" cy="240" r="20" fill="#ccc" />
    <path d="M 50 240 L 50 120 C 50 80, 100 50, 150 50 L 700 50 C 730 50, 750 80, 750 120 L 750 240 Z" fill="#f0f2f5" stroke="#bbb" stroke-width="4" />
    <path d="M 90 120 L 90 70 L 220 70 L 190 120 Z" fill="#222" />
    <path d="M 280 50 L 580 50 L 480 240 L 180 240 Z" fill="url(#grad-blue)" opacity="0.9" />
    <path d="M 400 50 L 700 50 L 600 240 L 300 240 Z" fill="url(#grad-orange)" opacity="0.6" />
    <text x="430" y="140" font-family="'Montserrat', sans-serif" font-weight="900" font-size="28" fill="#ffffff" filter="url(#glow-soft)" text-anchor="middle">TEZKOR YETKAZISH</text>
    <text x="430" y="175" font-family="'Inter', sans-serif" font-weight="bold" font-size="14" fill="#ffffff" text-anchor="middle">SHARQreklama</text>
  </g>
""",
        "gallery-1": """
  <rect x="100" y="180" width="600" height="240" rx="12" fill="#ffffff" stroke="#ccc" stroke-width="4" />
  <circle cx="220" cy="420" r="36" fill="#111" />
  <circle cx="580" cy="420" r="36" fill="#111" />
  <rect x="250" y="180" width="350" height="240" fill="url(#grad-blue)" />
  <text x="425" y="310" font-family="sans-serif" font-weight="bold" font-size="24" fill="#ffffff" text-anchor="middle">SHARQ LOGISTICS</text>
""",
        "gallery-2": """
  <path d="M 150 300 L 250 200 L 550 200 L 650 300 L 700 320 L 100 320 Z" fill="#e0e0e0" />
  <circle cx="380" cy="270" r="35" fill="url(#grad-orange)" />
  <text x="380" y="278" font-family="sans-serif" font-weight="bold" font-size="22" fill="#fff" text-anchor="middle">S</text>
""",
        "gallery-3": """
  <rect x="80" y="150" width="640" height="260" rx="10" fill="#0099FF" />
  <rect x="120" y="170" width="100" height="80" fill="#222" />
  <rect x="240" y="170" width="100" height="80" fill="#222" />
  <rect x="360" y="170" width="100" height="80" fill="#222" />
  <rect x="480" y="170" width="100" height="80" fill="#222" />
  <rect x="80" y="280" width="640" height="100" fill="#FF6B35" />
  <text x="400" y="340" font-family="sans-serif" font-weight="bold" font-size="32" fill="#fff" text-anchor="middle" letter-spacing="4">KATTA AKSION 1+1</text>
"""
    },
    "oynalarga-applikatsiya": {
        "hero": """
  <!-- Window glass -->
  <rect x="150" y="80" width="900" height="420" fill="#101030" stroke="#888" stroke-width="12" />
  <line x1="450" y1="80" x2="450" y2="500" stroke="#888" stroke-width="8" />
  <line x1="750" y1="80" x2="750" y2="500" stroke="#888" stroke-width="8" />
  <g transform="translate(300, 250)" filter="url(#glow)">
    <circle cx="0" cy="0" r="90" fill="#FF3000" />
    <text x="0" y="15" font-family="'Montserrat', sans-serif" font-weight="900" font-size="36" fill="#ffffff" text-anchor="middle">SALE</text>
    <text x="0" y="50" font-family="'Montserrat', sans-serif" font-weight="700" font-size="22" fill="#ffffff" text-anchor="middle">-50%</text>
  </g>
  <path d="M 458 400 L 600 200 L 742 400 Z" fill="#00C0FF" opacity="0.3" />
  <path d="M 470 420 L 600 250 L 730 420 Z" fill="#0099FF" opacity="0.6" />
  <text x="900" y="180" font-family="sans-serif" font-weight="bold" font-size="22" fill="#ffffff" text-anchor="middle">ISH VAXTI</text>
  <text x="900" y="240" font-family="sans-serif" font-size="18" fill="#00FF88" text-anchor="middle">09:00 - 20:00</text>
  <text x="900" y="300" font-family="sans-serif" font-size="18" fill="#ffffff" text-anchor="middle">Dam olishsiz</text>
""",
        "gallery-1": """
  <rect x="150" y="100" width="500" height="350" fill="#0c0e22" stroke="#555" stroke-width="6" />
  <polygon points="400,140 480,290 320,290" fill="#FF3000" filter="url(#glow-soft)" />
  <text x="400" y="245" font-family="sans-serif" font-weight="bold" font-size="28" fill="#fff" text-anchor="middle">SALE</text>
""",
        "gallery-2": """
  <rect x="100" y="100" width="600" height="350" fill="#101228" />
  <rect x="100" y="200" width="600" height="150" fill="#ffffff" fill-opacity="0.15" stroke="#ffffff" stroke-opacity="0.3" stroke-width="1" />
  <text x="400" y="285" font-family="sans-serif" font-weight="bold" font-size="32" fill="#ffffff" fill-opacity="0.4" text-anchor="middle">CONFERENCE ROOM</text>
""",
        "gallery-3": """
  <rect x="250" y="80" width="300" height="400" fill="none" stroke="#666" stroke-width="8" />
  <text x="400" y="160" font-family="sans-serif" font-weight="bold" font-size="24" fill="#ffffff" text-anchor="middle">WELCOME</text>
  <text x="400" y="230" font-family="sans-serif" font-size="18" fill="#ffffff" text-anchor="middle">Dushanba - Shanba</text>
  <text x="400" y="270" font-family="sans-serif" font-size="20" fill="#00FF88" text-anchor="middle">8:00 - 22:00</text>
"""
    },
    "peshlavha-tablichka": {
        "hero": """
  <g transform="translate(250, 150)" filter="url(#glow)">
    <rect x="-8" y="-8" width="716" height="316" rx="12" fill="#111" opacity="0.7" />
    <rect x="0" y="0" width="700" height="300" rx="12" fill="url(#grad-orange)" stroke="#ffb85a" stroke-width="4" />
    <path d="M 0 0 L 300 0 L 100 300 L 0 300 Z" fill="#ffffff" fill-opacity="0.15" />
    <circle cx="20" cy="20" r="8" fill="#444" stroke="#ffb85a" stroke-width="2" />
    <circle cx="680" cy="20" r="8" fill="#444" stroke="#ffb85a" stroke-width="2" />
    <circle cx="20" cy="280" r="8" fill="#444" stroke="#ffb85a" stroke-width="2" />
    <circle cx="680" cy="280" r="8" fill="#444" stroke="#ffb85a" stroke-width="2" />
    <text x="350" y="110" font-family="'Georgia', serif" font-weight="bold" font-size="42" fill="#070718" text-anchor="middle">SHARQreklama</text>
    <line x1="150" y1="145" x2="550" y2="145" stroke="#070718" stroke-width="3" />
    <text x="350" y="210" font-family="'Montserrat', sans-serif" font-weight="700" font-size="28" fill="#070718" text-anchor="middle" letter-spacing="2">DIREKTOR XONASI</text>
  </g>
""",
        "gallery-1": """
  <rect x="150" y="150" width="500" height="260" rx="6" fill="#1b1c2a" stroke="#fff" stroke-opacity="0.1" stroke-width="4" />
  <rect x="160" y="160" width="480" height="240" fill="none" stroke="#FF6B35" stroke-width="2" />
  <text x="400" y="260" font-family="'Georgia', serif" font-size="36" fill="#ffffff" text-anchor="middle">BUXGALTERIYA</text>
  <text x="400" y="320" font-family="sans-serif" font-size="18" fill="#FF6B35" text-anchor="middle">2-QAVAT / 204-XONA</text>
""",
        "gallery-2": """
  <rect x="200" y="120" width="400" height="260" rx="8" fill="#ffffff" fill-opacity="0.08" stroke="#ffffff" stroke-opacity="0.3" stroke-width="2" />
  <circle cx="220" cy="140" r="8" fill="#888" />
  <circle cx="580" cy="140" r="8" fill="#888" />
  <circle cx="220" cy="360" r="8" fill="#888" />
  <circle cx="580" cy="360" r="8" fill="#888" />
  <text x="400" y="260" font-family="sans-serif" font-weight="bold" font-size="36" fill="#00C0FF" text-anchor="middle">IT CENTER</text>
""",
        "gallery-3": """
  <polygon points="150,380 650,380 600,420 100,420" fill="#333" />
  <rect x="160" y="180" width="480" height="200" rx="4" fill="url(#grad-orange)" />
  <text x="400" y="295" font-family="sans-serif" font-weight="bold" font-size="36" fill="#111" text-anchor="middle">RECEPTION</text>
"""
    },
    "yol-belgilari": {
        "hero": """
  <g transform="translate(300, 100)" filter="url(#glow)">
    <rect x="280" y="320" width="40" height="150" fill="#444" />
    <rect x="0" y="0" width="600" height="320" rx="10" fill="#0040FF" stroke="#ffffff" stroke-width="8" />
    <text x="60" y="90" font-family="'Montserrat', sans-serif" font-weight="900" font-size="36" fill="#ffffff">TOSHKENT</text>
    <text x="450" y="90" font-family="'Montserrat', sans-serif" font-weight="900" font-size="36" fill="#00FF88">12 km</text>
    <line x1="40" y1="140" x2="560" y2="140" stroke="#ffffff" stroke-width="4" stroke-dasharray="8 8" />
    <text x="60" y="220" font-family="'Montserrat', sans-serif" font-weight="900" font-size="32" fill="#ffffff">SAVDO MARKAZI</text>
    <g transform="translate(480, 180)" stroke="#ffffff" stroke-width="8" stroke-linecap="round" stroke-linejoin="round" fill="none">
      <line x1="0" y1="30" x2="50" y2="30" />
      <polyline points="30,10 50,30 30,50" />
    </g>
  </g>
""",
        "gallery-1": """
  <rect x="250" y="80" width="300" height="320" rx="12" fill="#0040FF" stroke="#fff" stroke-width="6" />
  <text x="400" y="220" font-family="sans-serif" font-weight="bold" font-size="120" fill="#ffffff" text-anchor="middle">P</text>
  <text x="400" y="320" font-family="sans-serif" font-weight="bold" font-size="28" fill="#00FF88" text-anchor="middle">MIJOZLAR UCHUN</text>
""",
        "gallery-2": """
  <rect x="385" y="100" width="30" height="400" fill="#555" />
  <path d="M 150 160 L 385 160 L 385 220 L 150 220 L 110 190 Z" fill="#00FF88" />
  <text x="250" y="200" font-family="sans-serif" font-weight="bold" font-size="18" fill="#111">SHAHAR MARKAZI</text>
  <path d="M 385 260 L 620 260 L 660 290 L 620 320 L 385 320 Z" fill="#ffffff" />
  <text x="510" y="300" font-family="sans-serif" font-weight="bold" font-size="18" fill="#111">AVTOVOKZAL</text>
""",
        "gallery-3": """
  <rect x="150" y="100" width="500" height="350" rx="8" fill="#1c1d35" stroke="#fff" stroke-opacity="0.2" stroke-width="4" />
  <rect x="200" y="150" width="400" height="240" fill="#0b0b1c" />
  <line x1="200" y1="270" x2="600" y2="270" stroke="#00C0FF" stroke-width="12" />
  <line x1="400" y1="150" x2="400" y2="390" stroke="#FF6B35" stroke-width="12" />
  <circle cx="400" cy="270" r="16" fill="#ff3366" />
  <text x="430" y="280" font-family="sans-serif" font-size="14" fill="#ffffff">Siz shu yerdasiz</text>
"""
    }
}

for folder, content in services.items():
    for file_name, content_svg in content.items():
        is_hero = file_name == "hero"
        path = os.path.join(base_dir, folder, f"{file_name}.svg")
        create_svg(path, f"{folder.replace('-', ' ').upper()} - {file_name.upper()}", content_svg, is_hero)

print("40 high-fidelity vector SVGs created successfully!")
