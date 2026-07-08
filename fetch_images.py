import urllib.request
import urllib.parse
import json
import re
import time

def get_images(query):
    try:
        url = "https://www.google.com/search?q=" + urllib.parse.quote(query) + "&tbm=isch"
        req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'})
        html = urllib.request.urlopen(req).read().decode('utf-8')
        
        # Google raw HTML contains images in 'src="https://encrypted-tbn0.gstatic.com/images...'
        matches = re.findall(r'src="(https://encrypted-tbn0\.gstatic\.com/images[^"]+)"', html)
        return matches[:3]
    except Exception as e:
        print(f"Error for {query}: {e}")
        return []

queries = [
    ("led ekran hero", "outdoor led billboard building facade photorealistic"),
    ("led ekran 1", "large led screen on modern building photorealistic"),
    ("led ekran 2", "highway digital led billboard sign structure"),
    ("led ekran 3", "stage event huge led screen truss"),
    
    ("tablo hero", "led scrolling message sign text"),
    ("tablo 1", "red led scrolling sign storefront"),
    ("tablo 2", "green glowing led pharmacy cross sign"),
    ("tablo 3", "digital bus schedule screen led terminal"),
    
    ("bortma hero", "3d channel letters sign illuminated closeup"),
    ("bortma 1", "illuminated channel letter sign building roof night"),
    ("bortma 2", "office lobby 3d backlit brand logo sign"),
    ("bortma 3", "restaurant cafe 3d letter sign on wood facade"),
    
    ("lightbox hero", "rectangular lightbox storefront sign glowing"),
    ("lightbox 1", "outdoor double sided round lightbox sign hanging"),
    ("lightbox 2", "hanging lightbox window display retail"),
    ("lightbox 3", "fast food illuminated menu board sign"),
    
    ("stella hero", "gas station pylon sign tall"),
    ("stella 1", "tall gas station price pylon sign highway"),
    ("stella 2", "business center entrance directory pylon sign"),
    ("stella 3", "car dealership pylon totem sign outdoor"),
    
    ("rollup hero", "a frame sidewalk sign and rollup banner"),
    ("rollup 1", "aluminum roll up banner stand exhibition"),
    ("rollup 2", "metal a frame pavement sign outdoor shop"),
    ("rollup 3", "wooden chalkboard sandwich board sidewalk cafe"),
    
    ("avto hero", "commercial van vinyl wrap branding"),
    ("avto 1", "delivery truck full vinyl wrap moving"),
    ("avto 2", "branded company car sedan wrap parking"),
    ("avto 3", "city bus full advertising wrap"),
    
    ("oynalarga hero", "storefront window decals sale sign"),
    ("oynalarga 1", "large window sale decal clothing store"),
    ("oynalarga 2", "frosted glass office partition decal stripes"),
    ("oynalarga 3", "store hours vinyl decal glass door"),
    
    ("peshlavha hero", "acrylic office nameplate sign standoffs"),
    ("peshlavha 1", "metal brass office door nameplate"),
    ("peshlavha 2", "bank entrance metal informational plaque"),
    ("peshlavha 3", "acrylic desk reception sign"),
    
    ("yol hero", "blue highway overhead direction road sign"),
    ("yol 1", "metal road sign directions post outdoor"),
    ("yol 2", "reserved parking sign outdoor asphalt"),
    ("yol 3", "custom private road sign directional metal"),
]

result_dict = {}
for key, q in queries:
    print(f"Searching: {q}")
    urls = get_images(q)
    result_dict[key] = urls[0] if urls else ""
    time.sleep(1)

with open("image_urls.json", "w", encoding="utf-8") as f:
    json.dump(result_dict, f, indent=2)
print("Done!")
