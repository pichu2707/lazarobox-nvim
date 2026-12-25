# Atajos de LazaroBox.nvim

Guía ordenada por tarea. Ábrela desde cualquier sitio con `<leader>H` o `:Atajos`
(`q` la cierra, `/` busca).

- `<leader>` es `Space`.
- `<localleader>` es `\`.
- "Visual" significa: con texto seleccionado.
- La columna "Dónde" avisa de los atajos que solo existen en ciertos archivos.

## Lo esencial

| Atajo | Para qué |
| --- | --- |
| `<leader><space>` | Encontrar un archivo |
| `<leader>/` | Buscar texto en todo el proyecto |
| `<leader>e` | Explorador de archivos lateral |
| `<Tab>` | Pasar al siguiente archivo abierto |
| `gd` | Ir a la definición |
| `K` | Ver la documentación de lo que hay bajo el cursor |
| `<leader>ca` | Arreglos y acciones que propone el LSP |
| `<leader>lf` | Formatear |
| `<leader>X` | Ejecutar el archivo en una terminal flotante |
| `<C-t>` | Abrir u ocultar la terminal |
| `<leader>gs` | Estado de Git |
| `<leader>H` | Abrir esta guía |

## Cómo descubrir el resto

| Atajo | Qué muestra |
| --- | --- |
| `<leader>` | Pulsa y espera: Which-Key enseña los grupos y sus teclas |
| `<leader>?` | Todos los atajos disponibles, desde la raíz |
| `<leader>fk` | Buscador de atajos por nombre (también `:Keymaps`) |
| `<leader>H` | Esta guía (también `:Atajos`) |

Para saber qué ejecuta una tecla y dónde se define: `:verbose map <tecla>`.
Dentro de Oil, `g?` muestra su ayuda.

## Moverse y buscar

| Atajo | Acción |
| --- | --- |
| `<leader><space>` | Buscar archivos (inteligente) |
| `<leader>ff` | Buscar archivos |
| `<leader>fg` | Buscar archivos de Git |
| `<leader>fr` | Archivos recientes |
| `<leader>fc` | Archivos de la configuración de Neovim |
| `<leader>fp` | Proyectos |
| `<leader>fb` | Archivos abiertos (igual que `<leader>,`) |
| `<leader>,` | Archivos abiertos |
| `<leader>/` | Texto en el proyecto (igual que `<leader>sg`) |
| `<leader>sg` | Texto en el proyecto |
| `<leader>sw` | La palabra bajo el cursor o la selección, en el proyecto |
| `<leader>sb` | Líneas del archivo actual |
| `<leader>sB` | Texto en los archivos abiertos |
| `<leader>ss` | Símbolos del archivo (funciones, clases) |
| `<leader>sS` | Símbolos del proyecto |
| `<leader>ft` | Comentarios TODO |
| `<leader>fT` | Comentarios urgentes (FIX, BUG, URGENT) |
| `]t` | Siguiente comentario TODO |
| `[t` | Comentario TODO anterior |
| `<leader>:` | Historial de comandos |
| `<leader>n` | Historial de notificaciones |

### Explorar archivos

| Atajo | Acción |
| --- | --- |
| `<leader>e` | Explorador lateral |
| `<leader>o` | Oil: la carpeta como texto editable |
| `-` | Oil en la carpeta del archivo actual |

### Harpoon: tus archivos fijos

| Atajo | Acción |
| --- | --- |
| `<leader>ha` | Añadir el archivo actual |
| `<leader>hh` | Ver la lista |
| `<leader>1` `<leader>2` `<leader>3` `<leader>4` | Ir al archivo 1 a 4 |
| `<leader>hn` | Siguiente |
| `<leader>hp` | Anterior |

### Dentro de Oil

Edita la lista como texto (renombrar, `dd` para borrar) y guarda con `:w`.
Lo borrado va a la papelera.

| Atajo | Acción | Dónde |
| --- | --- | --- |
| `<CR>` | Abrir | Oil |
| `-` | Subir una carpeta | Oil |
| `_` | Ir al directorio de trabajo | Oil |
| `<C-v>` | Abrir en split vertical | Oil |
| `<C-x>` | Abrir en split horizontal | Oil |
| `<C-t>` | Abrir en pestaña nueva (aquí no abre la terminal) | Oil |
| `<C-p>` | Vista previa | Oil |
| `<C-r>` | Refrescar | Oil |
| `<C-c>` | Cerrar Oil | Oil |
| `gs` | Cambiar el orden | Oil |
| `gx` | Abrir con la aplicación del sistema | Oil |
| `g.` | Mostrar u ocultar archivos ocultos | Oil |
| `g?` | Ayuda con el resto de teclas | Oil |

Dentro de Oil, `Ctrl+h` abre un split y `Ctrl+l` refresca: ahí no cambian de ventana.

## Editar

| Atajo | Acción |
| --- | --- |
| `<A-j>` | Bajar la línea o la selección |
| `<A-k>` | Subir la línea o la selección |
| `gcc` | Comentar o descomentar la línea |
| `gc` | Comentar la selección (Visual) o un movimiento |
| `<M-e>` | Envolver con paréntesis o comillas (modo Insertar) |
| `<leader>cd` | Documentar la función actual |
| `<leader>cD` | Documentar la clase o tipo |
| `<leader>cf` | Documentar el archivo |
| `<leader>cs` | Capturar la selección como imagen (Visual) |

Copiar y pegar: `y` y `p` normales ya usan el portapapeles del sistema.

### Autocompletado y sugerencias (modo Insertar)

| Atajo | Acción |
| --- | --- |
| `<Tab>` | Aceptar la opción del menú o avanzar en un snippet |
| `<C-Space>` | Abrir el menú o su documentación |
| `<C-n>` | Siguiente opción |
| `<C-p>` | Opción anterior |
| `<C-e>` | Cerrar el menú |
| `<M-]>` | Siguiente sugerencia de Copilot |
| `<M-[>` | Sugerencia anterior de Copilot |
| `<C-]>` | Descartar la sugerencia de Copilot |

### Multicursor

| Atajo | Acción |
| --- | --- |
| `<C-n>` | Añadir cursor en la siguiente coincidencia (igual que `<leader>Mn`) |
| `<leader>Mn` | Siguiente coincidencia |
| `<leader>MN` | Coincidencia anterior |
| `<leader>Ms` | Saltar la siguiente |
| `<leader>MS` | Saltar la anterior |
| `<leader>Ma` | Cursor en todas las coincidencias |
| `<leader>Mj` | Añadir cursor abajo |
| `<leader>Mk` | Añadir cursor arriba |
| `<leader>Mt` | Poner o quitar cursor |
| `<C-LeftMouse>` | Poner o quitar cursor con el ratón |

Solo mientras hay varios cursores:

| Atajo | Acción |
| --- | --- |
| `<Left>` | Cursor anterior |
| `<Right>` | Cursor siguiente |
| `<leader>Mx` | Quitar el cursor actual |
| `<Esc>` | Reactivar o quitar los cursores |

## Ejecutar código

| Atajo | Acción |
| --- | --- |
| `<leader>x` | Ejecuta con `:!`; la salida aparece en la línea de comandos |
| `<leader>X` | Ejecuta en una terminal flotante que se queda abierta |
| `<leader>vd` | Ejecuta `npm run dev` en un panel, sea cual sea el proyecto |

- `<leader>x` sirve para salidas cortas. `<leader>X` para programas largos o interactivos.
- Ambos admiten Python, JavaScript, TypeScript, Lua, Bash, Java y Rust.
- Solo `<leader>x` admite además SQL (pide el fichero SQLite) y HTML (abre el navegador).
- En Rust con `Cargo.toml` usa `cargo run --bin`; si no, `rustc`.
- SnipRun no tiene atajos: usa `:SnipRun`.

### Servidor web

| Atajo | Acción |
| --- | --- |
| `<leader>Ls` | Iniciar live-server y abrir `http://localhost:5500` |
| `<leader>Lx` | Detener live-server |

## REPL

Primero abre el REPL; después envíale código.

| Atajo | Acción |
| --- | --- |
| `<leader>py` | Abrir Python |
| `<leader>js` | Abrir JavaScript (node) |
| `<leader>ts` | Abrir TypeScript (ts-node) |
| `<leader>sl` | Enviar la línea |
| `<leader>sc` | Enviar un movimiento, o la selección en Visual |
| `<leader>sp` | Enviar el párrafo |
| `<leader>su` | Enviar desde el inicio hasta el cursor |
| `<leader>sf` | Enviar el archivo completo |
| `<leader>sm` | Reenviar el último bloque enviado |
| `<leader>s<CR>` | Mandar Enter |
| `<leader>s<Space>` | Interrumpir (Ctrl+C) |
| `<leader>cl` | Limpiar la pantalla |
| `<leader>sq` | Cerrar |
| `<leader>ir` | Reiniciar |
| `<leader>ih` | Ocultar |

## Depurar

| Atajo | Acción |
| --- | --- |
| `<leader>db` | Poner o quitar punto de ruptura |
| `<leader>dB` | Punto de ruptura con condición |
| `<leader>dc` | Iniciar o continuar |
| `<leader>do` | Avanzar una línea |
| `<leader>di` | Entrar en la función |
| `<leader>dO` | Salir de la función |
| `<leader>de` | Evaluar la expresión o la selección |
| `<leader>du` | Mostrar u ocultar los paneles |
| `<leader>df` | Abrir un panel en ventana flotante |
| `<leader>dr` | Consola REPL del depurador |
| `<leader>dl` | Repetir la última sesión |
| `<leader>dt` | Terminar |

En los paneles: `<CR>` expande, `o` abre, `e` edita, `d` borra, `t` activa o desactiva, `r` envía al REPL.

## Tests

| Atajo | Acción |
| --- | --- |
| `<leader>Tt` | El test más cercano |
| `<leader>Tf` | Los tests del archivo |
| `<leader>Ta` | Todos los del proyecto |
| `<leader>Tl` | Repetir el último |
| `<leader>Td` | Depurar el más cercano |
| `<leader>Ts` | Resumen |
| `<leader>To` | Salida del test |
| `<leader>TO` | Panel de salida |
| `<leader>Tw` | Vigilar el archivo y repetir al cambiar |
| `<leader>TS` | Detener |

## Git

### Repositorio

| Atajo | Acción |
| --- | --- |
| `<leader>gs` | Estado (dentro, `g?` muestra la ayuda) |
| `<leader>ga` | Añadir el archivo actual |
| `<leader>gA` | Añadir todo |
| `<leader>gc` | Commit |
| `<leader>gca` | Corregir el último commit (amend) |
| `<leader>gp` | Push |
| `<leader>gP` | Pull |
| `<leader>gf` | Fetch |
| `<leader>gd` | Diff del archivo en split |
| `<leader>gb` | Blame del archivo |
| `<leader>gl` | Historial resumido |
| `<leader>gL` | Historial completo |
| `<leader>gB` | Listar ramas |
| `<leader>gco` | Cambiar de rama (deja el comando para completar) |
| `<leader>gm` | Fusionar (deja el comando para completar) |
| `<leader>gr` | Rebase (deja el comando para completar) |
| `<leader>gz` | Guardar en stash |
| `<leader>gZ` | Recuperar el stash |
| `<leader>go` | Abrir en GitHub (también en Visual) |

### Cambios dentro del archivo (hunks)

| Atajo | Acción | Dónde |
| --- | --- | --- |
| `]h` | Siguiente cambio | Repositorio Git |
| `[h` | Cambio anterior | Repositorio Git |
| `<leader>hP` | Previsualizar | Repositorio Git |
| `<leader>hs` | Preparar el cambio (stage), también Visual | Repositorio Git |
| `<leader>hr` | Descartar el cambio, también Visual | Repositorio Git |
| `<leader>hS` | Preparar todo el archivo | Repositorio Git |
| `<leader>hR` | Descartar todo lo del archivo | Repositorio Git |
| `<leader>hu` | Deshacer el último stage | Repositorio Git |
| `<leader>hd` | Diff contra el índice | Repositorio Git |
| `<leader>hD` | Diff contra el commit anterior | Repositorio Git |
| `<leader>hb` | Quién escribió la línea | Repositorio Git |
| `<leader>htb` | Blame en línea, activar o quitar | Repositorio Git |
| `<leader>htd` | Ver las líneas borradas, activar o quitar | Repositorio Git |

### GitHub

| Atajo | Acción |
| --- | --- |
| `<leader>Gi` | Issues abiertas |
| `<leader>Ga` | Todas las issues |
| `<leader>Gp` | Pull requests abiertas |
| `<leader>GP` | Todas las pull requests |

## LSP, formato y lint

| Atajo | Acción |
| --- | --- |
| `K` | Documentación |
| `gd` | Definición |
| `gr` | Referencias (espera un instante, por los atajos `gr…`) |
| `gri` | Implementaciones |
| `grt` | Definición del tipo |
| `gO` | Símbolos del documento |
| `<leader>rn` | Renombrar (también `grn`) |
| `grn` | Renombrar |
| `<leader>ca` | Acciones de código (también `gra`) |
| `gra` | Acciones de código |
| `<leader>ld` | Detalle del diagnóstico |
| `[d` | Diagnóstico anterior |
| `]d` | Diagnóstico siguiente |
| `<leader>lq` | Lista de diagnósticos |
| `<leader>lh` | Pistas de tipos, si el LSP las ofrece |
| `<leader>lf` | Formatear archivo o selección |
| `<leader>lF` | Ver si se formatea al guardar y con qué |
| `<leader>lb` | Formatear con Biome |
| `<leader>lp` | Formatear con Prettier |
| `<leader>ll` | Lanzar el linter |
| `<leader>li` | Linters que están corriendo en este momento |

### Según el lenguaje

| Atajo | Acción | Dónde |
| --- | --- | --- |
| `<leader>ci` | Añadir imports que faltan | TypeScript y JavaScript |
| `<leader>cu` | Quitar lo que no se usa | TypeScript y JavaScript |
| `<leader>cO` | Ordenar imports | TypeScript, Python, Java |
| `<leader>cx` | Corregir todo con ruff | Python |
| `<leader>cv` | Extraer a variable | Java |
| `<leader>cm` | Extraer a método (Visual) | Java |
| `<leader>bf` | Formatear con Biome | Proyectos con `biome.json` |
| `<leader>bo` | Ordenar imports con Biome | Proyectos con `biome.json` |
| `<leader>bx` | Corregir todo con Biome | Proyectos con `biome.json` |

`:BiomeInit` crea un `biome.json` básico.

### Rust

| Atajo | Acción | Dónde |
| --- | --- | --- |
| `<leader>ca` | Acciones de código de rust-analyzer | Rust |
| `<leader>Rr` | Elegir qué ejecutar | Rust |
| `<leader>RR` | Repetir la última ejecución | Rust |
| `<leader>Rt` | Elegir qué test ejecutar | Rust |
| `<leader>RT` | Repetir el último test | Rust |
| `<leader>Rg` | Elegir qué depurar | Rust |
| `<leader>RG` | Repetir la última depuración | Rust |
| `<leader>Rb` | `cargo build` | Rust |
| `<leader>Rx` | `cargo run` | Rust |
| `<leader>Rs` | `cargo test` | Rust |
| `<leader>RC` | `cargo clippy` | Rust |
| `<leader>Rc` | Comprobar con clippy sin salir del editor | Rust |
| `<leader>Rd` | Ver diagnóstico | Rust |
| `<leader>Rj` | Diagnóstico siguiente | Rust |
| `<leader>Rk` | Diagnóstico anterior | Rust |
| `<leader>Rq` | Lista de diagnósticos | Rust |

## LaTeX

Solo en archivos `.tex`. El prefijo es `\`.

| Atajo | Acción | Dónde |
| --- | --- | --- |
| `\ll` | Compilar (repetir mientras compila lo detiene) | `.tex` |
| `\lL` | Compilar la selección (Visual) | `.tex` |
| `\lv` | Ver el PDF (el salto a la línea actual solo está garantizado con Okular) | `.tex` |
| `\le` | Ver errores de compilación | `.tex` |
| `\lw` | Activar o quitar compilar al guardar (apagado por defecto) | `.tex` |
| `\lc` | Limpiar archivos auxiliares | `.tex` |
| `\lt` | Índice del documento | `.tex` |
| `cse` | Cambiar el entorno que rodea | `.tex` |
| `dse` | Borrar el entorno que rodea | `.tex` |
| `tss` | Poner o quitar el asterisco del entorno | `.tex` |
| `tse` | Alternar entre tipos de entorno (p. ej. listas) | `.tex` |
| `]]` | Siguiente sección | `.tex` |
| `[[` | Sección anterior | `.tex` |

- Objetos de texto: `ie` / `ae` (entorno), `i$` / `a$` (fórmula), `ic` / `ac` (comando).
- Compila con `tectonic`. La primera compilación descarga paquetes y necesita red.
- El autocompletado y la navegación los da `texlab`.
- Búsqueda inversa (del PDF al editor) en Okular: `Settings > Configure Okular > Editor >
  Custom Text Editor`, con `nvim --headless -c "VimtexInverseSearch %l '%f'"`.
  Luego `Shift + click` en modo navegación.

## Mermaid, Markdown e imágenes

| Atajo | Acción | Dónde |
| --- | --- | --- |
| `<leader>mr` | Alternar modo lectura | Markdown |
| `K` | Ver el diagrama del bloque mermaid en una pestaña | Markdown |
| `K` | Vista previa del diagrama en un split (`q` la cierra) | `.mmd` y `.mermaid` |
| `<leader>ip` | Ver la imagen cuya ruta está bajo el cursor (`q` cierra) | Cualquiera |
| `<leader>zi` | Optimizar la imagen o carpeta | Imagen u Oil |
| `<leader>zI` | Optimizar eligiendo formato, calidad y ancho | Imagen u Oil |
| `<leader>za` | Insertar arte ASCII a partir de una imagen | Cualquiera |

- En Markdown, los bloques `mermaid` y las fórmulas `$...$` / `$$...$$` se dibujan en el
  propio texto (Kitty o Ghostty; en WezTerm, al poner el cursor encima).
- Donde no se pueden dibujar imágenes en el texto (por ejemplo, dentro de `lazarobox-shell`),
  las fórmulas se muestran como texto con `latex2text` (`pipx install pylatexenc`).
  Los diagramas no tienen versión en texto.
- Si el terminal no dibuja imágenes, `<leader>ip` abre el visor del sistema.
- `<leader>zi`, `<leader>zI` y `<leader>za` necesitan las herramientas de LazaroBox.

### PDF y vídeo

| Atajo | Acción |
| --- | --- |
| `<leader>mp` | Abrir el PDF actual en un visor externo |
| `<leader>mv` | Abrir el vídeo actual en un reproductor externo |

Al abrir un PDF o un vídeo en Neovim, se lanza solo en la aplicación externa.

## Bases de datos

| Atajo | Acción |
| --- | --- |
| `<leader>Du` | Mostrar u ocultar el panel |
| `<leader>Da` | Añadir una conexión |
| `<leader>Df` | Localizar el archivo actual en el panel |

## IA

| Atajo | Acción |
| --- | --- |
| `<leader>ac` | Abrir o cerrar Claude |
| `<leader>as` | Enviar la selección a Claude (Visual) |
| `<leader>cot` | Chat de CodeCompanion |
| `<leader>coc` | Chat de CodeCompanion con Claude |
| `<leader>coa` | Menú de acciones de CodeCompanion |
| `<leader>coi` | Pedir un cambio en línea |

### OpenCode

`<leader>Og` carga el plugin; a partir de ahí aparecen el resto (sus descripciones
vienen en inglés). Pulsa `<leader>O` y espera para verlos todos.

| Atajo | Acción |
| --- | --- |
| `<leader>Og` | Abrir o cerrar |
| `<leader>Oi` | Escribir una petición |
| `<leader>Os` | Elegir sesión |
| `<leader>Od` | Ver los cambios (diff) |
| `<leader>Oc` | Cerrar el diff |
| `<leader>Oq` | Cerrar la ventana |

## Terminal

| Atajo | Acción |
| --- | --- |
| `<C-t>` | Abrir u ocultar |
| `<leader>tt` | Abrir u ocultar |
| `<leader>tq` | Lo mismo que `<leader>tt`: alterna, no destruye la terminal |

Dentro de la terminal:

| Atajo | Acción |
| --- | --- |
| `<Esc>` | Salir al modo normal |
| `<C-t>` | Ocultar |
| `<C-q>` | Ocultar |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>` | Ir a otra ventana |

## Ventanas y archivos abiertos

| Atajo | Acción |
| --- | --- |
| `<leader>wv` | Dividir en vertical |
| `<leader>wh` | Dividir en horizontal |
| `<leader>wq` | Cerrar la ventana |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>` | Ir a la ventana izquierda, abajo, arriba, derecha |
| `<C-Up>` | Aumentar la altura |
| `<C-Down>` | Reducir la altura |
| `<Tab>` | Siguiente archivo abierto (también `gb`) |
| `<S-Tab>` | Archivo anterior (también `gB`) |
| `gb` | Siguiente archivo abierto |
| `gB` | Archivo anterior |
| `<leader>b1` `<leader>b2` `<leader>b3` `<leader>b4` `<leader>b5` | Ir al archivo 1 a 5 |
| `<leader>bc` | Cerrar el archivo actual |

## Comandos útiles

- `:Atajos`, `:Keymaps`
- `:Lazy` (plugins), `:Mason` (LSP y herramientas)
- `:checkhealth lazarobox`
- `:OpenPDF`, `:OpenVideo`

## Política para nuevos atajos

1. Todo atajo nuevo lleva `desc` en español, con el formato "Área: acción".
2. No reutilices un prefijo que ya pertenece a otra área.
3. Antes de crear uno, búscalo con `<leader>fk` para evitar choques.
4. Actualiza esta guía.
