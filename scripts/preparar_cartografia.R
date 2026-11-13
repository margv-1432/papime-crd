# Deriva el catálogo SVG de la base estatal global para los widgets del libro.
extra <- Sys.getenv("PAPIME_R_LIBRARY")
if (nzchar(extra)) .libPaths(c(strsplit(extra, .Platform$path.sep, fixed = TRUE)[[1]], .libPaths()))
if (.Platform$OS.type == "windows") invisible(suppressWarnings(Sys.setlocale("LC_CTYPE", "English_United States.utf8")))

fuente <- "datos/globales/map_entidad_simp.gpkg"
estados <- sf::st_read(fuente, layer = "map_entidad_simp", quiet = TRUE)
stopifnot(sf::st_crs(estados)$epsg == 4326L, nrow(estados) == 32L,
          !anyDuplicated(estados$CVE_ENT), setequal(estados$CVE_ENT, sprintf("%02d", 1:32)),
          all(!is.na(estados$NOMGEO) & nzchar(estados$NOMGEO)))

# El marco Lambert preserva la alineación de los rásteres y capas de F01 y F02.
crs <- "+proj=lcc +lat_0=12 +lon_0=-102 +lat_1=17.5 +lat_2=29.5 +x_0=2500000 +y_0=0 +ellps=GRS80 +units=m +no_defs"
bbox <- c(xmin = 911292.0294999969, ymin = 319149.0624999973,
          xmax = 4083063.0952999974, ymax = 2349598.5593000082)
ancho <- 1000
alto <- 640
estados <- sf::st_transform(estados[order(estados$CVE_ENT), ], crs)
stopifnot(all(sf::st_is_valid(estados)), all(!sf::st_is_empty(estados)))

anillo_svg <- function(anillo) {
  x <- (anillo[, 1] - bbox['xmin']) * ancho / (bbox['xmax'] - bbox['xmin'])
  y <- (bbox['ymax'] - anillo[, 2]) * alto / (bbox['ymax'] - bbox['ymin'])
  paste0('M', paste(paste(round(x, 1), round(y, 1), sep = ','), collapse = ' '), 'Z')
}

poligono_svg <- function(poligono) paste(vapply(poligono, anillo_svg, ''), collapse = '')
geometria_svg <- function(g) {
  if (inherits(g, 'POLYGON')) return(poligono_svg(g))
  if (inherits(g, 'MULTIPOLYGON')) return(paste(vapply(g, poligono_svg, ''), collapse = ''))
  stop('Geometría estatal no poligonal.')
}

# La simplificación de dibujo se aplica al derivado, a escala nacional.
dibujo <- sf::st_simplify(estados, dTolerance = 1000, preserveTopology = TRUE)
stopifnot(all(sf::st_is_valid(dibujo)), all(!sf::st_is_empty(dibujo)))
catalogo <- data.frame(cve_ent = estados$CVE_ENT, nombre = estados$NOMGEO,
                      d = vapply(sf::st_geometry(dibujo), geometria_svg, ''))
dir.create('.quarto', showWarnings = FALSE)
jsonlite::write_json(list(fuente = fuente, crs = crs, bbox = as.list(bbox),
                         viewBox = paste(0, 0, ancho, alto), ancho = ancho, alto = alto,
                         estados = catalogo), '.quarto/estados-web.json',
                     auto_unbox = TRUE, digits = 15, dataframe = 'rows')
