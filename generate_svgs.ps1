# Script to generate 40 customized high-fidelity SVGs for the 10 services of SHARQreklama

$baseDir = "d:\Jaloliddin\hamma narsa\reklama-agency\assets\images\services"

function Create-Svg {
    param(
        [string]$Path,
        [string]$Title,
        [string]$ContentSvg,
        [string]$Type = "Hero"
    )

    $width = if ($Type -eq "Hero") { 1200 } else { 800 }
    $height = if ($Type -eq "Hero") { 600 } else { 600 }
    
    $svg = @"
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 $width $height" width="100%" height="100%">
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
  <rect width="$width" height="$height" fill="url(#grad-dark)" />
  <rect width="$width" height="$height" fill="url(#pixel-grid)" />
  
  <!-- Subtle ambient glow -->
  <circle cx="$($width/2)" cy="$($height/2)" r="$($width/3)" fill="#0099FF" fill-opacity="0.05" filter="url(#glow)" />
  
  <!-- Outer border/frame -->
  <rect x="15" y="15" width="$($width - 30)" height="$($height - 30)" rx="16" fill="none" stroke="#ffffff" stroke-opacity="0.05" stroke-width="2" />
  
  <!-- Graphic content -->
  $ContentSvg
  
  <!-- Bottom Brand Ribbon -->
  <g transform="translate(40, $($height - 50))">
    <rect width="180" height="28" rx="6" fill="#1A1AFF" fill-opacity="0.2" stroke="#0099FF" stroke-opacity="0.3" stroke-width="1" />
    <text x="90" y="18" font-family="'Montserrat', sans-serif" font-weight="800" font-size="11" fill="#0099FF" text-anchor="middle" letter-spacing="1">SHARQreklama</text>
  </g>
  <text x="$($width - 40)" y="$($height - 32)" font-family="'Inter', sans-serif" font-size="12" fill="#8888AA" text-anchor="end">$Title</text>
</svg>
"@

    [System.IO.File]::WriteAllText($Path, $svg, [System.Text.Encoding]::UTF8)
}

# Ensure folders
foreach ($folder in @("led-ekran", "tablo", "bortma-harflar", "lightbox", "stella", "roll-up-va-shtendr", "avto-reklama", "oynalarga-applikatsiya", "peshlavha-tablichka", "yol-belgilari")) {
    $p = Join-Path $baseDir $folder
    if (!(Test-Path $p)) { New-Item -ItemType Directory -Path $p -Force }
}

# ==================== 1. LED EKRAN ====================
Create-Svg -Path "$baseDir\led-ekran\hero.svg" -Title "LED Ekran — Hero" -ContentSvg @"
  <!-- Screen frame -->
  <rect x="200" y="100" width="800" height="360" rx="10" fill="#050510" stroke="#0099FF" stroke-width="6" filter="url(#glow)" />
  <!-- Display content (colorful landscape simulation) -->
  <rect x="210" y="110" width="780" height="340" rx="6" fill="#02020a" />
  <path d="M210 380 Q 400 200, 600 300 T 990 280 L 990 450 L 210 450 Z" fill="url(#grad-blue)" opacity="0.85" />
  <path d="M210 410 Q 500 250, 750 350 T 990 320 L 990 450 L 210 450 Z" fill="url(#grad-orange)" opacity="0.6" />
  <!-- Grid overlay -->
  <rect x="210" y="110" width="780" height="340" rx="6" fill="url(#pixel-grid)" opacity="0.8" />
  <text x="500" y="270" font-family="'Montserrat', sans-serif" font-weight="900" font-size="54" fill="#ffffff" filter="url(#glow)" text-anchor="middle" letter-spacing="4">SHARQ LED</text>
"@

Create-Svg -Path "$baseDir\led-ekran\gallery-1.svg" -Title "Fasad LED Ekran" -Type "Gallery" -ContentSvg @"
  <!-- Building facade outline -->
  <path d="M100 50 L 700 50 L 700 550 L 100 550 Z" fill="#0c0c20" stroke="#ffffff" stroke-opacity="0.05" />
  <rect x="150" y="120" width="500" height="280" rx="4" fill="#030310" stroke="#0099FF" stroke-width="4" filter="url(#glow-soft)" />
  <rect x="150" y="120" width="500" height="280" fill="url(#grad-orange)" opacity="0.8" />
  <rect x="150" y="120" width="500" height="280" fill="url(#pixel-grid)" />
  <text x="400" y="270" font-family="'Montserrat', sans-serif" font-weight="900" font-size="28" fill="#ffffff" text-anchor="middle">REKLAMA 24/7</text>
"@

Create-Svg -Path "$baseDir\led-ekran\gallery-2.svg" -Title "Sahnadagi LED Ekran" -Type "Gallery" -ContentSvg @"
  <!-- Stage and Lights -->
  <path d="M50 480 L 750 480 L 700 520 L 100 520 Z" fill="#15152a" />
  <rect x="120" y="100" width="560" height="320" rx="4" fill="#05050f" stroke="#FF6B35" stroke-width="4" />
  <rect x="120" y="100" width="560" height="320" fill="url(#grad-blue)" opacity="0.9" />
  <rect x="120" y="100" width="560" height="320" fill="url(#pixel-grid)" />
  <text x="400" y="270" font-family="'Montserrat', sans-serif" font-weight="800" font-size="32" fill="#ffffff" text-anchor="middle">CONFERENCE</text>
"@

Create-Svg -Path "$baseDir\led-ekran\gallery-3.svg" -Title "Yo'l Bo'yi LED Ekran" -Type "Gallery" -ContentSvg @"
  <!-- Steel Pole -->
  <rect x="385" y="350" width="30" height="200" fill="#20203c" stroke="#555" stroke-width="1" />
  <!-- Screen Box -->
  <rect x="200" y="100" width="400" height="250" rx="8" fill="#020208" stroke="#00C0FF" stroke-width="4" filter="url(#glow-soft)" />
  <rect x="208" y="108" width="384" height="234" fill="url(#grad-orange)" opacity="0.8" />
  <rect x="208" y="108" width="384" height="234" fill="url(#pixel-grid)" />
  <text x="400" y="230" font-family="'Montserrat', sans-serif" font-weight="900" font-size="28" fill="#ffffff" text-anchor="middle">BRENDING</text>
"@


# ==================== 2. TABLO ====================
Create-Svg -Path "$baseDir\tablo\hero.svg" -Title "LED Tablo — Hero" -ContentSvg @"
  <!-- Pharmacy Cross Glowing -->
  <g transform="translate(200, 130)" filter="url(#glow)">
    <path d="M 60 0 L 120 0 L 120 60 L 180 60 L 180 120 L 120 120 L 120 180 L 60 180 L 60 120 L 0 120 L 0 60 L 60 60 Z" fill="url(#grad-green)" />
    <!-- Concentric glow effect inside -->
    <path d="M 65 15 L 115 15 L 115 65 L 165 65 L 165 115 L 115 115 L 115 165 L 65 165 L 65 115 L 15 115 L 15 65 L 65 65 Z" fill="none" stroke="#ffffff" stroke-width="4" opacity="0.5" />
  </g>
  <!-- Running text board -->
  <rect x="440" y="170" width="600" height="120" rx="8" fill="#03030c" stroke="#FF6B35" stroke-width="4" filter="url(#glow)" />
  <!-- Ticker text -->
  <text x="740" y="245" font-family="monospace" font-weight="900" font-size="48" fill="#FF6B35" text-anchor="middle" letter-spacing="2">DORIXONA 24/7</text>
"@

Create-Svg -Path "$baseDir\tablo\gallery-1.svg" -Title "Do'kon Tablosi" -Type "Gallery" -ContentSvg @"
  <rect x="100" y="180" width="600" height="180" rx="8" fill="#040410" stroke="#FF3000" stroke-width="3" filter="url(#glow-soft)" />
  <text x="400" y="290" font-family="monospace" font-weight="900" font-size="64" fill="#FF3000" text-anchor="middle" letter-spacing="4">OCHIQ / OPEN</text>
"@

Create-Svg -Path "$baseDir\tablo\gallery-2.svg" -Title "Bank Valyuta Tablosi" -Type "Gallery" -ContentSvg @"
  <rect x="250" y="100" width="300" height="380" rx="10" fill="#0b0b20" stroke="#0099FF" stroke-width="4" />
  <!-- Exchange values -->
  <text x="400" y="160" font-family="'Montserrat', sans-serif" font-weight="700" font-size="28" fill="#0099FF" text-anchor="middle">USD/UZS</text>
  <text x="400" y="240" font-family="monospace" font-weight="900" font-size="42" fill="#00FF88" text-anchor="middle">12 850</text>
  <text x="400" y="320" font-family="'Montserrat', sans-serif" font-weight="700" font-size="28" fill="#0099FF" text-anchor="middle">EUR/UZS</text>
  <text x="400" y="400" font-family="monospace" font-weight="900" font-size="42" fill="#00FF88" text-anchor="middle">13 920</text>
"@

Create-Svg -Path "$baseDir\tablo\gallery-3.svg" -Title "Avtovokzal Jadvali" -Type "Gallery" -ContentSvg @"
  <rect x="120" y="120" width="560" height="340" rx="8" fill="#03030c" stroke="#00C0FF" stroke-width="3" />
  <!-- Schedule lines -->
  <text x="150" y="180" font-family="monospace" font-size="22" fill="#00FF88">QO'QON ------- 14:30 - JO'NADI</text>
  <text x="150" y="240" font-family="monospace" font-size="22" fill="#00FF88">NAMANGAN ----- 15:15 - KUTILMOQDA</text>
  <text x="150" y="300" font-family="monospace" font-size="22" fill="#00FF88">BUXORO ------- 16:00 - JO'NADI</text>
  <text x="150" y="360" font-family="monospace" font-size="22" fill="#00FF88">SAMARQAND ---- 17:45 - KUTILMOQDA</text>
"@


# ==================== 3. BO'RTMA HARFLAR ====================
Create-Svg -Path "$baseDir\bortma-harflar\hero.svg" -Title "Bo'rtma Harflar — Hero" -ContentSvg @"
  <g transform="translate(150, 150)" filter="url(#glow)">
    <!-- 3D depth paths for letters "SHARQ" -->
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
      <!-- Front neon cores -->
      <line x1="20" y1="10" x2="20" y2="150" stroke="#ffffff" stroke-width="12" stroke-linecap="round" opacity="0.9" />
      <line x1="120" y1="10" x2="120" y2="150" stroke="#ffffff" stroke-width="12" stroke-linecap="round" opacity="0.9" />
      <line x1="20" y1="80" x2="120" y2="80" stroke="#ffffff" stroke-width="12" stroke-linecap="round" opacity="0.9" />
    </g>
  </g>
  <text x="680" y="270" font-family="'Montserrat', sans-serif" font-weight="900" font-size="72" fill="#ffffff" filter="url(#glow)" letter-spacing="6">REKLAMA</text>
"@

Create-Svg -Path "$baseDir\bortma-harflar\gallery-1.svg" -Title "Restoran Fasadidagi Harflar" -Type "Gallery" -ContentSvg @"
  <!-- Wooden Wall Background -->
  <rect x="80" y="80" width="640" height="380" fill="#3a2512" rx="10" />
  <line x1="80" y1="170" x2="720" y2="170" stroke="#25160a" stroke-width="8" />
  <line x1="80" y1="270" x2="720" y2="270" stroke="#25160a" stroke-width="8" />
  <line x1="80" y1="370" x2="720" y2="370" stroke="#25160a" stroke-width="8" />
  <!-- Glowing letters -->
  <text x="400" y="290" font-family="'Montserrat', sans-serif" font-weight="900" font-size="54" fill="#FF9000" filter="url(#glow-soft)" text-anchor="middle" letter-spacing="4">OSH MARKAZI</text>
"@

Create-Svg -Path "$baseDir\bortma-harflar\gallery-2.svg" -Title "Ofis Ichki Logotipi" -Type "Gallery" -ContentSvg @"
  <!-- Reception wall -->
  <rect x="80" y="80" width="640" height="380" fill="#1c1d2e" rx="10" />
  <!-- Brand logo mark -->
  <polygon points="400,140 440,220 360,220" fill="#00C0FF" filter="url(#glow-soft)" opacity="0.8" />
  <text x="400" y="320" font-family="'Montserrat', sans-serif" font-weight="800" font-size="36" fill="#ffffff" text-anchor="middle">CREATIVE AGENCY</text>
"@

Create-Svg -Path "$baseDir\bortma-harflar\gallery-3.svg" -Title "Tomdagi Harflar" -Type "Gallery" -ContentSvg @"
  <!-- Dark building silhouette against night sky -->
  <rect x="50" y="320" width="700" height="250" fill="#050510" />
  <!-- Glowing letters on roof -->
  <text x="400" y="240" font-family="'Montserrat', sans-serif" font-weight="900" font-size="64" fill="#ffffff" filter="url(#glow)" text-anchor="middle" letter-spacing="8">HOTEL</text>
"@


# ==================== 4. LIGHTBOX ====================
Create-Svg -Path "$baseDir\lightbox\hero.svg" -Title "Lightbox — Hero" -ContentSvg @"
  <!-- Circular Lightbox projection -->
  <g transform="translate(300, 300)">
    <!-- Mounting Bracket -->
    <rect x="-240" y="-20" width="100" height="40" fill="#333" />
    <line x1="-140" y1="0" x2="0" y2="0" stroke="#222" stroke-width="12" />
    <!-- Lightbox Outer Ring -->
    <circle cx="0" cy="0" r="190" fill="#111" stroke="#333" stroke-width="10" />
    <!-- White Acrylic Sheet -->
    <circle cx="0" cy="0" r="170" fill="#ffffff" filter="url(#glow)" />
    <!-- Brand Logo in center -->
    <circle cx="0" cy="0" r="170" fill="url(#pixel-grid)" opacity="0.1" />
    <path d="M-50, -40 L50, -40 L20, 40 L-20, 40 Z" fill="#1A1AFF" />
    <text x="0" y="90" font-family="'Montserrat', sans-serif" font-weight="900" font-size="32" fill="#070718" text-anchor="middle">COFFEE</text>
  </g>
  <!-- Rectangular lightbox -->
  <rect x="620" y="160" width="460" height="280" rx="12" fill="#151515" stroke="#0099FF" stroke-width="8" filter="url(#glow)" />
  <rect x="635" y="175" width="430" height="250" rx="4" fill="#ffffff" />
  <text x="850" y="320" font-family="'Montserrat', sans-serif" font-weight="900" font-size="54" fill="#000000" text-anchor="middle">OPEN</text>
"@

Create-Svg -Path "$baseDir\lightbox\gallery-1.svg" -Title "Vitrina Lightboxi" -Type "Gallery" -ContentSvg @"
  <rect x="150" y="100" width="500" height="350" rx="6" fill="#ffffff" stroke="#FF6B35" stroke-width="6" filter="url(#glow-soft)" />
  <text x="400" y="290" font-family="'Montserrat', sans-serif" font-weight="900" font-size="48" fill="#111111" text-anchor="middle">BOUTIQUE</text>
"@

Create-Svg -Path "$baseDir\lightbox\gallery-2.svg" -Title "Kofe do'koni Lightboxi" -Type "Gallery" -ContentSvg @"
  <circle cx="400" cy="270" r="160" fill="#ffffff" stroke="#111" stroke-width="12" filter="url(#glow-soft)" />
  <text x="400" y="290" font-family="'Montserrat', sans-serif" font-weight="800" font-size="42" fill="#FF6B35" text-anchor="middle">☕ COFFEE</text>
"@

Create-Svg -Path "$baseDir\lightbox\gallery-3.svg" -Title "Menu Lightboxi" -Type "Gallery" -ContentSvg @"
  <rect x="100" y="150" width="600" height="240" rx="6" fill="#111" stroke="#00FF88" stroke-width="4" />
  <rect x="110" y="160" width="580" height="220" fill="#fff" />
  <text x="250" y="270" font-family="sans-serif" font-weight="bold" font-size="28" fill="#222">🍔 BURGER - 25k</text>
  <text x="550" y="270" font-family="sans-serif" font-weight="bold" font-size="28" fill="#222">🥤 COLA - 10k</text>
"@


# ==================== 5. STELLA ====================
Create-Svg -Path "$baseDir\stella\hero.svg" -Title "Stella — Hero" -ContentSvg @"
  <!-- Advertising Stella / Pylon structure -->
  <g transform="translate(480, 60)" filter="url(#glow)">
    <!-- Base concrete foundation -->
    <rect x="-80" y="440" width="160" height="40" rx="6" fill="#444" />
    <!-- Metal pillar main body -->
    <rect x="-60" y="0" width="120" height="440" rx="10" fill="#15152a" stroke="#00C0FF" stroke-width="4" />
    <!-- Internal glowing modules -->
    <rect x="-45" y="40" width="90" height="100" rx="6" fill="#0099FF" opacity="0.3" />
    <path d="M-20, 60 L20, 60 L0, 110 Z" fill="#ffffff" />
    
    <rect x="-45" y="160" width="90" height="100" rx="6" fill="#FF6B35" opacity="0.3" />
    <text x="0" y="220" font-family="'Montserrat', sans-serif" font-weight="900" font-size="24" fill="#ffffff" text-anchor="middle">AUTO</text>
    
    <rect x="-45" y="280" width="90" height="120" rx="6" fill="#03030c" />
    <text x="0" y="325" font-family="monospace" font-weight="bold" font-size="18" fill="#00FF88">AI-95</text>
    <text x="0" y="350" font-family="monospace" font-weight="bold" font-size="18" fill="#ffffff">12 400</text>
  </g>
"@

Create-Svg -Path "$baseDir\stella\gallery-1.svg" -Title "AZS Yonilg'i Stellasi" -Type "Gallery" -ContentSvg @"
  <rect x="320" y="50" width="160" height="460" rx="8" fill="#07071c" stroke="#FF3000" stroke-width="4" filter="url(#glow-soft)" />
  <text x="400" y="120" font-family="sans-serif" font-weight="bold" font-size="28" fill="#FF3000" text-anchor="middle">PETROL</text>
  <text x="400" y="220" font-family="monospace" font-size="24" fill="#00FF88" text-anchor="middle">95 - 12.500</text>
  <text x="400" y="280" font-family="monospace" font-size="24" fill="#00FF88" text-anchor="middle">92 - 10.800</text>
  <text x="400" y="340" font-family="monospace" font-size="24" fill="#00FF88" text-anchor="middle">DT - 13.100</text>
"@

Create-Svg -Path "$baseDir\stella\gallery-2.svg" -Title "Biznes Markazi Pyloni" -Type "Gallery" -ContentSvg @"
  <rect x="300" y="80" width="200" height="400" rx="4" fill="#202030" stroke="#0099FF" stroke-width="2" />
  <rect x="310" y="100" width="180" height="70" fill="#fff" />
  <text x="400" y="145" font-family="sans-serif" font-weight="bold" font-size="18" fill="#111" text-anchor="middle">SHARQ HOLDING</text>
  <rect x="310" y="190" width="180" height="70" fill="#fff" />
  <text x="400" y="235" font-family="sans-serif" font-weight="bold" font-size="18" fill="#111" text-anchor="middle">CREATIVE LAB</text>
"@

Create-Svg -Path "$baseDir\stella\gallery-3.svg" -Title "Avtosalon Stellasi" -Type "Gallery" -ContentSvg @"
  <rect x="340" y="50" width="120" height="450" fill="#111" stroke="#fff" stroke-opacity="0.2" stroke-width="4" />
  <!-- Logo Emblem glowing -->
  <circle cx="400" cy="150" r="40" fill="url(#grad-blue)" filter="url(#glow-soft)" />
  <text x="400" y="300" font-family="'Montserrat', sans-serif" font-weight="900" font-size="28" fill="#fff" text-anchor="middle">AUTO</text>
"@


# ==================== 6. ROLL UP VA SHTENDR ====================
Create-Svg -Path "$baseDir\roll-up-va-shtendr\hero.svg" -Title "Roll Up va Shtendr — Hero" -ContentSvg @"
  <!-- Roll Up Stand (Left) -->
  <g transform="translate(180, 80)">
    <!-- Base cassette -->
    <rect x="-10" y="400" width="220" height="20" fill="#555" rx="3" />
    <rect x="90" y="420" width="20" height="15" fill="#333" />
    <!-- Banner Sheet -->
    <rect x="0" y="20" width="200" height="380" fill="url(#grad-blue)" stroke="#ffffff" stroke-opacity="0.2" stroke-width="2" />
    <path d="M0 300 Q 100 200, 200 300 L 200 400 L 0 400 Z" fill="url(#grad-orange)" opacity="0.5" />
    <text x="100" y="120" font-family="'Montserrat', sans-serif" font-weight="900" font-size="24" fill="#ffffff" text-anchor="middle">EXPO 2026</text>
    <text x="100" y="160" font-family="'Inter', sans-serif" font-size="14" fill="#ffffff" text-anchor="middle">SHARQreklama</text>
  </g>
  <!-- Shtendr (Right) -->
  <g transform="translate(620, 140)">
    <!-- Wooden A-frame -->
    <polygon points="120,0 200,320 220,320 130,0" fill="#5c3a21" />
    <polygon points="120,0 40,320 20,320 110,0" fill="#5c3a21" />
    <!-- Blackboard insert -->
    <polygon points="112,20 185,290 65,290 108,20" fill="#1e1e1e" />
    <text x="125" y="110" font-family="'Montserrat', sans-serif" font-weight="700" font-size="18" fill="#FF9000" text-anchor="middle">MENU</text>
    <text x="125" y="160" font-family="sans-serif" font-size="14" fill="#fff" text-anchor="middle">☕ Coffee - 15k</text>
    <text x="125" y="200" font-family="sans-serif" font-size="14" fill="#fff" text-anchor="middle">🥐 Croissant - 12k</text>
  </g>
"@

Create-Svg -Path "$baseDir\roll-up-va-shtendr\gallery-1.svg" -Title "Ko'rgazmadagi Roll-up" -Type "Gallery" -ContentSvg @"
  <rect x="250" y="50" width="300" height="450" fill="url(#grad-blue)" stroke="#ccc" stroke-width="4" />
  <text x="400" y="180" font-family="'Montserrat', sans-serif" font-weight="900" font-size="36" fill="#fff" text-anchor="middle">NEW PRODUCT</text>
  <text x="400" y="240" font-family="sans-serif" font-size="20" fill="#eee" text-anchor="middle">Biznesingiz uchun</text>
"@

Create-Svg -Path "$baseDir\roll-up-va-shtendr\gallery-2.svg" -Title "Kafedagi Menyuli Shtendr" -Type "Gallery" -ContentSvg @"
  <!-- Street chalkboard -->
  <polygon points="400,50 480,450 320,450" fill="#3a2212" />
  <polygon points="400,70 460,430 340,430" fill="#1a1a1a" />
  <text x="400" y="160" font-family="cursive" font-size="28" fill="#FF9000" text-anchor="middle">KUNLIK TAOM</text>
  <text x="400" y="230" font-family="sans-serif" font-size="20" fill="#ffffff" text-anchor="middle">Lag'mon - 25 000</text>
  <text x="400" y="280" font-family="sans-serif" font-size="20" fill="#ffffff" text-anchor="middle">Somsa - 8 000</text>
"@

Create-Svg -Path "$baseDir\roll-up-va-shtendr\gallery-3.svg" -Title "Do'kondagi Reklama Shtendri" -Type "Gallery" -ContentSvg @"
  <rect x="280" y="100" width="240" height="360" rx="8" fill="#ffffff" stroke="#333" stroke-width="8" />
  <rect x="290" y="110" width="220" height="340" fill="#FF3000" />
  <text x="400" y="250" font-family="'Montserrat', sans-serif" font-weight="900" font-size="48" fill="#ffffff" text-anchor="middle">SALE</text>
  <text x="400" y="320" font-family="'Montserrat', sans-serif" font-weight="700" font-size="32" fill="#ffffff" text-anchor="middle">-50%</text>
"@


# ==================== 7. AVTO REKLAMA ====================
Create-Svg -Path "$baseDir\avto-reklama\hero.svg" -Title "Avto Reklama — Hero" -ContentSvg @"
  <!-- Delivery Van Graphic Mockup -->
  <g transform="translate(200, 150)">
    <!-- Wheels -->
    <circle cx="200" cy="240" r="50" fill="#111" stroke="#333" stroke-width="4" />
    <circle cx="200" cy="240" r="20" fill="#ccc" />
    <circle cx="600" cy="240" r="50" fill="#111" stroke="#333" stroke-width="4" />
    <circle cx="600" cy="240" r="20" fill="#ccc" />
    
    <!-- Van Body Chassis -->
    <path d="M 50 240 L 50 120 C 50 80, 100 50, 150 50 L 700 50 C 730 50, 750 80, 750 120 L 750 240 Z" fill="#f0f2f5" stroke="#bbb" stroke-width="4" />
    <!-- Cabin Window -->
    <path d="M 90 120 L 90 70 L 220 70 L 190 120 Z" fill="#222" />
    
    <!-- Advertising vinyl wrap pattern on van -->
    <path d="M 280 50 L 580 50 L 480 240 L 180 240 Z" fill="url(#grad-blue)" opacity="0.9" />
    <path d="M 400 50 L 700 50 L 600 240 L 300 240 Z" fill="url(#grad-orange)" opacity="0.6" />
    
    <!-- Branding text on van -->
    <text x="430" y="140" font-family="'Montserrat', sans-serif" font-weight="900" font-size="28" fill="#ffffff" filter="url(#glow-soft)" text-anchor="middle">TEZKOR YETKAZISH</text>
    <text x="430" y="175" font-family="'Inter', sans-serif" font-weight="bold" font-size="14" fill="#ffffff" text-anchor="middle">SHARQreklama</text>
  </g>
"@

Create-Svg -Path "$baseDir\avto-reklama\gallery-1.svg" -Title "Yetkazish Furgoni" -Type "Gallery" -ContentSvg @"
  <rect x="100" y="180" width="600" height="240" rx="12" fill="#ffffff" stroke="#ccc" stroke-width="4" />
  <!-- Wheels -->
  <circle cx="220" cy="420" r="36" fill="#111" />
  <circle cx="580" cy="420" r="36" fill="#111" />
  <!-- Wrap -->
  <rect x="250" y="180" width="350" height="240" fill="url(#grad-blue)" />
  <text x="425" y="310" font-family="sans-serif" font-weight="bold" font-size="24" fill="#ffffff" text-anchor="middle">SHARQ LOGISTICS</text>
"@

Create-Svg -Path "$baseDir\avto-reklama\gallery-2.svg" -Title "Korporativ Yengil Avto" -Type "Gallery" -ContentSvg @"
  <path d="M 150 300 L 250 200 L 550 200 L 650 300 L 700 320 L 100 320 Z" fill="#e0e0e0" />
  <!-- Circle Logo on Door -->
  <circle cx="380" cy="270" r="35" fill="url(#grad-orange)" />
  <text x="380" y="278" font-family="sans-serif" font-weight="bold" font-size="22" fill="#fff" text-anchor="middle">S</text>
"@

Create-Svg -Path "$baseDir\avto-reklama\gallery-3.svg" -Title "Avtobusdagi Reklama" -Type "Gallery" -ContentSvg @"
  <rect x="80" y="150" width="640" height="260" rx="10" fill="#0099FF" />
  <!-- Windows -->
  <rect x="120" y="170" width="100" height="80" fill="#222" />
  <rect x="240" y="170" width="100" height="80" fill="#222" />
  <rect x="360" y="170" width="100" height="80" fill="#222" />
  <rect x="480" y="170" width="100" height="80" fill="#222" />
  <!-- Billboard style wrap below windows -->
  <rect x="80" y="280" width="640" height="100" fill="#FF6B35" />
  <text x="400" y="340" font-family="sans-serif" font-weight="bold" font-size="32" fill="#fff" text-anchor="middle" letter-spacing="4">KATTA AKSION 1+1</text>
"@


# ==================== 8. OYNALARGA APPLIKATSIYA ====================
Create-Svg -Path "$baseDir\oynalarga-applikatsiya\hero.svg" -Title "Oynalarga Applikatsiya — Hero" -ContentSvg @"
  <!-- Window glass pane -->
  <rect x="150" y="80" width="900" height="420" fill="#101030" stroke="#888" stroke-width="12" />
  <!-- Window grid dividers -->
  <line x1="450" y1="80" x2="450" y2="500" stroke="#888" stroke-width="8" />
  <line x1="750" y1="80" x2="750" y2="500" stroke="#888" stroke-width="8" />
  
  <!-- Decal graphics on window -->
  <!-- Left pane SALE sticker -->
  <g transform="translate(300, 250)" filter="url(#glow)">
    <circle cx="0" cy="0" r="90" fill="#FF3000" />
    <text x="0" y="15" font-family="'Montserrat', sans-serif" font-weight="900" font-size="36" fill="#ffffff" text-anchor="middle">SALE</text>
    <text x="0" y="50" font-family="'Montserrat', sans-serif" font-weight="700" font-size="22" fill="#ffffff" text-anchor="middle">-50%</text>
  </g>
  
  <!-- Center pane abstract vinyl pattern -->
  <path d="M 458 400 L 600 200 L 742 400 Z" fill="#00C0FF" opacity="0.3" />
  <path d="M 470 420 L 600 250 L 730 420 Z" fill="#0099FF" opacity="0.6" />
  
  <!-- Right pane Opening Hours -->
  <text x="900" y="180" font-family="sans-serif" font-weight="bold" font-size="22" fill="#ffffff" text-anchor="middle">ISH VAXTI</text>
  <text x="900" y="240" font-family="sans-serif" font-size="18" fill="#00FF88" text-anchor="middle">09:00 — 20:00</text>
  <text x="900" y="300" font-family="sans-serif" font-size="18" fill="#ffffff" text-anchor="middle">Dam olishsiz</text>
"@

Create-Svg -Path "$baseDir\oynalarga-applikatsiya\gallery-1.svg" -Title "Vitrina 'SALE' stickerlari" -Type "Gallery" -ContentSvg @"
  <rect x="150" y="100" width="500" height="350" fill="#0c0e22" stroke="#555" stroke-width="6" />
  <polygon points="400,140 480,290 320,290" fill="#FF3000" filter="url(#glow-soft)" />
  <text x="400" y="245" font-family="sans-serif" font-weight="bold" font-size="28" fill="#fff" text-anchor="middle">SALE</text>
"@

Create-Svg -Path "$baseDir\oynalarga-applikatsiya\gallery-2.svg" -Title "Ofis Muzli Plyonkasi" -Type "Gallery" -ContentSvg @"
  <rect x="100" y="100" width="600" height="350" fill="#101228" />
  <!-- Frosted stripe -->
  <rect x="100" y="200" width="600" height="150" fill="#ffffff" fill-opacity="0.15" stroke="#ffffff" stroke-opacity="0.3" stroke-width="1" />
  <text x="400" y="285" font-family="sans-serif" font-weight="bold" font-size="32" fill="#ffffff" fill-opacity="0.4" text-anchor="middle">CONFERENCE ROOM</text>
"@

Create-Svg -Path "$baseDir\oynalarga-applikatsiya\gallery-3.svg" -Title "Eshikdagi Ish Tartibi" -Type "Gallery" -ContentSvg @"
  <rect x="250" y="80" width="300" height="400" fill="none" stroke="#666" stroke-width="8" />
  <text x="400" y="160" font-family="sans-serif" font-weight="bold" font-size="24" fill="#ffffff" text-anchor="middle">WELCOME</text>
  <text x="400" y="230" font-family="sans-serif" font-size="18" fill="#ffffff" text-anchor="middle">Dushanba - Shanba</text>
  <text x="400" y="270" font-family="sans-serif" font-size="20" fill="#00FF88" text-anchor="middle">8:00 - 22:00</text>
"@


# ==================== 9. PESHLAVHA (TABLICHKA) ====================
Create-Svg -Path "$baseDir\peshlavha-tablichka\hero.svg" -Title "Peshlavha — Hero" -ContentSvg @"
  <!-- Golden Brass Plate Mockup -->
  <g transform="translate(250, 150)" filter="url(#glow)">
    <!-- Drop Shadow / Bevel -->
    <rect x="-8" y="-8" width="716" height="316" rx="12" fill="#111" opacity="0.7" />
    <rect x="0" y="0" width="700" height="300" rx="12" fill="url(#grad-orange)" stroke="#ffb85a" stroke-width="4" />
    
    <!-- Metallic reflection sheen -->
    <path d="M 0 0 L 300 0 L 100 300 L 0 300 Z" fill="#ffffff" fill-opacity="0.15" />
    
    <!-- Bolted screws in 4 corners -->
    <circle cx="20" cy="20" r="8" fill="#444" stroke="#ffb85a" stroke-width="2" />
    <circle cx="680" cy="20" r="8" fill="#444" stroke="#ffb85a" stroke-width="2" />
    <circle cx="20" cy="280" r="8" fill="#444" stroke="#ffb85a" stroke-width="2" />
    <circle cx="680" cy="280" r="8" fill="#444" stroke="#ffb85a" stroke-width="2" />
    
    <!-- Engraved texts -->
    <text x="350" y="110" font-family="'Georgia', serif" font-weight="bold" font-size="42" fill="#070718" text-anchor="middle">SHARQreklama</text>
    <line x1="150" y1="145" x2="550" y2="145" stroke="#070718" stroke-width="3" />
    <text x="350" y="210" font-family="'Montserrat', sans-serif" font-weight="700" font-size="28" fill="#070718" text-anchor="middle" letter-spacing="2">DIREKTOR XONASI</text>
  </g>
"@

Create-Svg -Path "$baseDir\peshlavha-tablichka\gallery-1.svg" -Title "Ofis Kirish Tablichkasi" -Type "Gallery" -ContentSvg @"
  <rect x="150" y="150" width="500" height="260" rx="6" fill="#1b1c2a" stroke="#fff" stroke-opacity="0.1" stroke-width="4" />
  <rect x="160" y="160" width="480" height="240" fill="none" stroke="#FF6B35" stroke-width="2" />
  <text x="400" y="260" font-family="'Georgia', serif" font-size="36" fill="#ffffff" text-anchor="middle">BUXGALTERIYA</text>
  <text x="400" y="320" font-family="sans-serif" font-size="18" fill="#FF6B35" text-anchor="middle">2-QAVAT / 204-XONA</text>
"@

Create-Svg -Path "$baseDir\peshlavha-tablichka\gallery-2.svg" -Title "Akril Devor Tablichkasi" -Type "Gallery" -ContentSvg @"
  <!-- Wall standoff glass plate -->
  <rect x="200" y="120" width="400" height="260" rx="8" fill="#ffffff" fill-opacity="0.08" stroke="#ffffff" stroke-opacity="0.3" stroke-width="2" />
  <circle cx="220" cy="140" r="8" fill="#888" />
  <circle cx="580" cy="140" r="8" fill="#888" />
  <circle cx="220" cy="360" r="8" fill="#888" />
  <circle cx="580" cy="360" r="8" fill="#888" />
  <text x="400" y="260" font-family="sans-serif" font-weight="bold" font-size="36" fill="#00C0FF" text-anchor="middle">IT CENTER</text>
"@

Create-Svg -Path "$baseDir\peshlavha-tablichka\gallery-3.svg" -Title "Reception Stol Tablichkasi" -Type "Gallery" -ContentSvg @"
  <!-- Triangular L-stand base -->
  <polygon points="150,380 650,380 600,420 100,420" fill="#333" />
  <!-- Plate -->
  <rect x="160" y="180" width="480" height="200" rx="4" fill="url(#grad-orange)" />
  <text x="400" y="295" font-family="sans-serif" font-weight="bold" font-size="36" fill="#111" text-anchor="middle">RECEPTION</text>
"@


# ==================== 10. YO'L BELGILARI ====================
Create-Svg -Path "$baseDir\yol-belgilari\hero.svg" -Title "Yo'l Belgilari — Hero" -ContentSvg @"
  <!-- Road Direction Sign Mockup -->
  <g transform="translate(300, 100)" filter="url(#glow)">
    <!-- Support Steel Pole -->
    <rect x="280" y="320" width="40" height="150" fill="#444" />
    
    <!-- Sign plate (Standard Highway Blue) -->
    <rect x="0" y="0" width="600" height="320" rx="10" fill="#0040FF" stroke="#ffffff" stroke-width="8" />
    
    <!-- Text and arrow elements -->
    <text x="60" y="90" font-family="'Montserrat', sans-serif" font-weight="900" font-size="36" fill="#ffffff">TOSHKENT</text>
    <text x="450" y="90" font-family="'Montserrat', sans-serif" font-weight="900" font-size="36" fill="#00FF88">12 km</text>
    
    <line x1="40" y1="140" x2="560" y2="140" stroke="#ffffff" stroke-width="4" stroke-dasharray="8 8" />
    
    <text x="60" y="220" font-family="'Montserrat', sans-serif" font-weight="900" font-size="32" fill="#ffffff">SAVDO MARKAZI</text>
    <!-- Arrow Icon -->
    <g transform="translate(480, 180)" stroke="#ffffff" stroke-width="8" stroke-linecap="round" stroke-linejoin="round" fill="none">
      <line x1="0" y1="30" x2="50" y2="30" />
      <polyline points="30,10 50,30 30,50" />
    </g>
  </g>
"@

Create-Svg -Path "$baseDir\yol-belgilari\gallery-1.svg" -Title "Parking Ko'rsatgichi" -Type "Gallery" -ContentSvg @"
  <rect x="250" y="80" width="300" height="320" rx="12" fill="#0040FF" stroke="#fff" stroke-width="6" />
  <text x="400" y="220" font-family="sans-serif" font-weight="bold" font-size="120" fill="#ffffff" text-anchor="middle">P</text>
  <text x="400" y="320" font-family="sans-serif" font-weight="bold" font-size="28" fill="#00FF88" text-anchor="middle">MIJOZLAR UCHUN</text>
"@

Create-Svg -Path "$baseDir\yol-belgilari\gallery-2.svg" -Title "Ko'cha Navigatsiyasi" -Type "Gallery" -ContentSvg @"
  <!-- Pole -->
  <rect x="385" y="100" width="30" height="400" fill="#555" />
  <!-- Sign 1 pointing Left -->
  <path d="M 150 160 L 385 160 L 385 220 L 150 220 L 110 190 Z" fill="#00FF88" />
  <text x="250" y="200" font-family="sans-serif" font-weight="bold" font-size="18" fill="#111">◀ SHAHAR MARKAZI</text>
  <!-- Sign 2 pointing Right -->
  <path d="M 385 260 L 620 260 L 660 290 L 620 320 L 385 320 Z" fill="#ffffff" />
  <text x="510" y="300" font-family="sans-serif" font-weight="bold" font-size="18" fill="#111">AVTOVOKZAL ▶</text>
"@

Create-Svg -Path "$baseDir\yol-belgilari\gallery-3.svg" -Title "Hudud Xaritasi" -Type "Gallery" -ContentSvg @"
  <rect x="150" y="100" width="500" height="350" rx="8" fill="#1c1d35" stroke="#fff" stroke-opacity="0.2" stroke-width="4" />
  <!-- Map layout simulation -->
  <rect x="200" y="150" width="400" height="240" fill="#0b0b1c" />
  <line x1="200" y1="270" x2="600" y2="270" stroke="#00C0FF" stroke-width="12" />
  <line x1="400" y1="150" x2="400" y2="390" stroke="#FF6B35" stroke-width="12" />
  <circle cx="400" cy="270" r="16" fill="#ff3366" />
  <text x="430" y="280" font-family="sans-serif" font-size="14" fill="#ffffff">Siz shu yerdasiz</text>
"@

Write-Host "40 unique customized SVG images generated successfully!"
