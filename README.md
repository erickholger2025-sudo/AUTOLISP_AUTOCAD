# AutoLISP Tools 📐🚀

Colección maestra de rutinas e innovaciones en AutoLISP para **AutoCAD**, diseñadas para automatizar, escalar y dar ultra precisión a los flujos de dibujo y layouts.
***Desarrollado por: ERICK HOLGER PEREZ MESCCO***

---

## 📂 Estructura del Repositorio

Todo el código fuente y las herramientas están clasificadas lógicamente en la carpeta `/src`, mientras que los manuales de uso detallados los encontrarás en `/docs`.

### 🗂️ 1. Layouts y Vistas (`/src/Layouts_y_Vistas/`)
- **[AUTOLAMINAS](docs/AUTOLAMINAS.md):** Automatizador estricto de Viewports. Escanea el modelo y plotea cada cuadro a su layout respectivo dinámicamente.
- **[NUMERAR_PLANOS](docs/NUMERAR_PLANOS.md):** Busca membretes bloqueados y autocompleta el número y código de manera inteligente por orden de pestaña.
- **[LIMPIARLAY](docs/LIMPIARLAY.md):** Purgador destructivo. Borra automáticamente todos los layouts inactivos dejando solo tu espacio de trabajo enfocado.
- **[LIMPIARVP](docs/LIMPIARVP.md):** Aniquilador de viewports secundarios para aliviar el motor gráfico en una lámina pesada.
- **[ORDENARLAY](docs/ORDENARLAY.md):** Organizador de pestañas matemáticamente de A a Z de forma instantánea.
- **[ZELAY](docs/ZELAY.md):** Comando de `Zoom Extents` masivo que corrige mágicamente el encuadre en todas tus hojas de presentación.

### 📐 2. Dibujo y Geometría (`/src/Dibujo_y_Geometria/`)
- **[APILAR](docs/APILAR.md):** Rutina para grillas. Organiza componentes y apila objetos esparcidos conformando un tablero perfecto con separación paramétrica exacta.
- **[ENCAJAR_IMAGEN](docs/ENCAJAR_IMAGEN.md):** Analizador topológico que escala y centra fotografías milimétricamente masivas limitándolas a las fronteras interiores de tus láminas u obras.
- **[GRILLAS](docs/GRILLAS.md):** Generador maestro de retículas de precisión cartográfica UTM.
- **[SELPOLIGONO](docs/SELPOLIGONO.md):** Aspirador magnético. Selecciona polígonos referenciales y te engloba mágicamente 100% las entidades interiores omitiendo basura externa (Perfecto para robar parcelas cerradas vía `CTRL+C`).
- **[TRAERCUADROS](docs/TRAERCUADROS.md):** El "Portal Transdimensional". Rescata todos los membretes o leyendas atascadas en Viewports remotos y los edifica como bloque alineado en el Master Model.

### ✍️ 3. Textos y Bloques (`/src/Textos_y_Bloques/`)
- **[ENUMERAR](docs/ENUMERAR.md):** Implantador inteligente paramétrico (Top-Down). Siémbrale láminas y él les escribirá y centrará un número correlativo ordenándolos gráficamente por coordenada visual alta hacia baja.
- **[SUMTXT](docs/SUMTXT.md):** Tu arma contadora táctica. ¡Estampa bloques incrementando +1 en texto dinámicamente! Indispensable para progresivas viales, lotización de predios o postes de energía.
- **[TXTACENTRO](docs/TXTACENTRO.md):** Geomatría estricta de centro muerto en todo bloque escrito.

### 🎨 4. Utilidades de Capa (`/src/Utilidades_de_Capa/`)
- **[CLONARLAY](docs/CLONARLAY.md):** Roba y clona especímenes puros de capas ignorando herencia basura visual.
- Diversas optimizaciones de enmascaramiento unicolor para exportaciones planas, entre otros pequeños utilitarios.

---

## 🛠️ Instalación y Uso

1. **Descarga**: Clona silenciosamente este Github (`git clone`) en tu carpeta de disco o descárgalo presionando en formato ZIP.
2. Abre tu archivo maestro en **AutoCAD**.
3. Usa la consola con el comando clásico **`APPLOAD`**.
4. Dirígete a la respectiva categoría madre `/src/`.
5. Selecciona el script `.LSP` y autoriza "Cargar / Load".
6. Inmediatamente el sistema lo interpretará; invoca el nombre que indica la documentación (`/docs`) y disfruta la automatización.

> **💡 CONSEJO DE ORO:** Puedes arrastrar los recursos minificados **(`.fas`)** desde `/bin/` y soltarlos crudamente al lienzo para instalación relámpago permanente de sesión.

---

> _Lógica, Arquitectura y Matemáticas hechas Código._
