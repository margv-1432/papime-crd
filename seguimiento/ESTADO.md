# Estado del proyecto PAPIME

Edición web migrada a Quarto. B01 y B02 web conservados; B03 sigue pendiente. El capítulo I completo y el fragmento de II.2 utilizan sus fuentes `.qmd` y siete exploradores HTML. Las actividades finales de B02 permanecen retiradas.

La fuente de trabajo está en `C:/Users/marce/Downloads/PAPIME/papime-crd`. Toda publicación y colaboración se realiza en el fork [margv-1432/papime-crd](https://github.com/margv-1432/papime-crd), conforme a D22. El original es de consulta.

La rama predeterminada del fork es `b02-capitulo-i`. Esa rama es la base de Quarto para el próximo bloque. La rama `main` del fork se eliminó el 13 de noviembre de 2026.

La cartografía estatal se centraliza en `datos/globales/map_entidad_simp.gpkg`. La compilación `python scripts/compilar.py` deriva el catálogo para F01, F02, F04 y F07, genera los widgets y deja el libro en `web/index.html`. `python scripts/verificar.py` comprueba enlaces, recursos y unicidad de las bases.

Se compiló una copia independiente de la estructura nueva, sin insumos ni scripts del árbol anterior. Se comprobaron cuatro páginas, siete figuras, 213 enlaces locales y 22 bases únicas. En Chrome se probaron selecciones de las siete figuras, descarga de datos, ecuaciones, bibliografía y ajuste de altura, además del toque en la vista móvil. La edición de capítulos y los cálculos conservan sus fuentes.

Para continuar B03 en un chat nuevo, lee el plan, la guía editorial y las decisiones D23–D34. Parte de la rama predeterminada y usa `capitulos/02-estructura-productiva.qmd`, `bibliografia/matriz.csv`, el manifiesto de datos y el registro de figuras. Reutiliza el GeoPackage global en los mapas estatales y registra sus consumidores nuevos. Conserva los criterios de especialización, la prioridad narrativa y la entrega exclusivamente web.

El [estado previo a la migración](https://github.com/margv-1432/papime-crd/tree/15707f3ac0062222d196ac890c7b9b73fdaa2b2f) conserva la edición B02, sus comprobaciones y los antecedentes retirados del árbol activo.
