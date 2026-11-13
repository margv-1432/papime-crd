# Datos del manual

Cada archivo tiene una ubicación canónica. Las bases exclusivas se guardan en `capitulo-XX/`. Si un segundo capítulo necesita una de ellas, se mueve a `globales/` y se actualizan todos los consumidores en el mismo cambio. El archivo `uso-global.csv` identifica los capítulos que utilizan cada base compartida.

`globales/map_entidad_simp.gpkg` contiene la geometría estatal compartida. La capa `map_entidad_simp` tiene 32 entidades en EPSG:4326, con `CVE_ENT` como clave de dos dígitos y `NOMGEO` como nombre. El archivo fue aportado por el autor. El manifiesto registra su huella.

Al compilar, `scripts/preparar_cartografia.R` deriva `.quarto/estados-web.json` en el marco Lambert de las capas físicas. F01, F02 y F04 usan sus contornos y F07 usa el catálogo de nombres. Los mapas estatales de cualquier capítulo deben partir del mismo GeoPackage. Las capas temáticas y las regiones hidrológicas conservan su geometría y unidad propias.

Las fuentes directas que intervienen en un cálculo reproducible se guardan en `fuentes/`. El manifiesto conserva la procedencia y las huellas de los insumos preparados. [`procedencia-geografica.csv`](procedencia-geografica.csv) permite localizar los archivos oficiales de los que se obtuvieron las capas físicas. Los HTML contienen las porciones que necesitan para funcionar de forma autónoma; se regeneran desde estas bases y no se editan como fuentes de datos.
