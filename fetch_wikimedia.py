import urllib.request
import urllib.parse
import json
import time

def get_wikimedia_image(query):
    try:
        url = f"https://en.wikipedia.org/w/api.php?action=query&format=json&generator=search&gsrsearch={urllib.parse.quote(query)}&gsrnamespace=6&gsrlimit=1&prop=imageinfo&iiprop=url"
        req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Bot'})
        response = urllib.request.urlopen(req).read().decode('utf-8')
        data = json.loads(response)
        
        pages = data.get('query', {}).get('pages', {})
        if pages:
            page = list(pages.values())[0]
            if 'imageinfo' in page and page['imageinfo']:
                return page['imageinfo'][0]['url']
        return ""
    except Exception as e:
        print(f"Error for {query}: {e}")
        return ""

queries = [
    ("led ekran hero", "LED billboard"),
    ("led ekran 1", "digital billboard"),
    ("led ekran 2", "Jumbotron"),
    ("led ekran 3", "LED display building"),
    
    ("tablo hero", "LED sign"),
    ("tablo 1", "scrolling LED sign"),
    ("tablo 2", "pharmacy cross sign"),
    ("tablo 3", "electronic destination sign"),
    
    ("bortma hero", "channel letters sign"),
    ("bortma 1", "neon sign building"),
    ("bortma 2", "illuminated sign roof"),
    ("bortma 3", "3d letters sign"),
    
    ("lightbox hero", "lightbox sign"),
    ("lightbox 1", "illuminated storefront sign"),
    ("lightbox 2", "pub sign hanging"),
    ("lightbox 3", "illuminated menu board"),
    
    ("stella hero", "pylon sign"),
    ("stella 1", "gas station sign tall"),
    ("stella 2", "totem sign"),
    ("stella 3", "shopping center pylon sign"),
    
    ("rollup hero", "roll up banner"),
    ("rollup 1", "sandwich board sign"),
    ("rollup 2", "A-frame sign"),
    ("rollup 3", "chalkboard sign cafe"),
    
    ("avto hero", "bus wrap advertising"),
    ("avto 1", "van wrap advertising"),
    ("avto 2", "wrapped truck"),
    ("avto 3", "car wrap advertising"),
    
    ("oynalarga hero", "storefront window decal"),
    ("oynalarga 1", "frosted glass office"),
    ("oynalarga 2", "vinyl window lettering"),
    ("oynalarga 3", "shop hours sign door"),
    
    ("peshlavha hero", "office nameplate sign"),
    ("peshlavha 1", "brass plaque wall"),
    ("peshlavha 2", "acrylic sign standoffs"),
    ("peshlavha 3", "metal informational plaque"),
    
    ("yol hero", "overhead highway sign"),
    ("yol 1", "road sign blue"),
    ("yol 2", "directional signpost"),
    ("yol 3", "parking sign outdoor"),
]

result_dict = {}
for key, q in queries:
    print(f"Searching: {q}")
    url = get_wikimedia_image(q)
    result_dict[key] = url
    time.sleep(0.5)

with open("image_urls.json", "w", encoding="utf-8") as f:
    json.dump(result_dict, f, indent=2)
print("Done!")
