# Calculadora de Álgebra Lineal

Una aplicación web interactiva desarrollada con Django para realizar operaciones de álgebra lineal.

## Características

### Operaciones con Matrices
- **Suma de matrices**: A + B (requiere dimensiones iguales)
- **Multiplicación de matrices**: A × B (columnas de A = filas de B)
- Soporte para fracciones en la entrada (ej: 1/2)

### Sistemas de Ecuaciones Lineales
- **Método de Cramer**: Resuelve sistemas usando determinantes
- **Método de Matriz Inversa**: Resuelve sistemas con x = A⁻¹B
- Soporta sistemas 2×2 y 3×3
- Validación del determinante

### Operaciones con Vectores (en 2D)
- **Suma de vectores**: A + B con resultados en forma polar
- **Producto Punto**: Calcula el producto escalar y ángulo entre vectores
- **Producto Cruz**: Calcula el área del paralelogramo formado
- Conversiones automáticas entre formas polar y rectangular

---

## Requisitos Previos

- Python 3.8 o superior
- pip (gestor de paquetes de Python)
- Git (opcional, para clonar el repositorio)

---

## Instalación

### Paso 1: Clonar o descargar el proyecto

**Opción A: Con Git**
```bash
git clone <URL_DEL_REPOSITORIO>
cd "PROYECTO ALGEBRA LINEAL"
```

**Opción B: Descargando el ZIP**
1. Descomprime el archivo ZIP
2. Abre una terminal en la carpeta del proyecto

### Paso 2: Crear un entorno virtual

```bash
# En Windows
python -m venv venv

# En macOS/Linux
python3 -m venv venv
```

### Paso 3: Activar el entorno virtual

```bash
# En Windows
venv\Scripts\activate

# En macOS/Linux
source venv/bin/activate
```

### Paso 4: Instalar las dependencias

```bash
pip install -r requirements.txt
```

### Paso 5: Realizar migraciones de base de datos

```bash
python manage.py migrate
```

### Paso 6: Crear un superusuario (opcional, para admin)

```bash
python manage.py createsuperuser
```

Sigue las instrucciones para crear tu usuario y contraseña.

### Paso 7: Ejecutar el servidor

```bash
python manage.py runserver
```

El servidor estará disponible en: **http://127.0.0.1:8000/**

---

## Uso

### Acceso a la aplicación

1. Abre tu navegador en `http://127.0.0.1:8000/`
2. Verás la página de inicio con tres opciones principales

### Flujo de Operaciones con Matrices

1. Selecciona "Ir a Matrices"
2. Ingresa las dimensiones (filas y columnas) de ambas matrices
3. Ingresa los valores (números o fracciones como 1/2)
4. Selecciona la operación (Suma o Multiplicación)
5. Haz clic en "Calcular operación"
6. Visualiza los resultados

### Flujo de Sistemas de Ecuaciones

1. Selecciona "Ir a Ecuaciones"
2. Especifica la dimensión del sistema (2 o 3)
3. Ingresa los coeficientes (matriz A) y términos independientes (vector B)
4. Elige el método (Cramer o Inversa)
5. Haz clic en "Resolver"
6. Visualiza las soluciones

### Flujo de Operaciones con Vectores

1. Selecciona "Ir a Vectores"
2. Elige la operación (Suma, Producto Punto o Producto Cruz)
3. Ingresa magnitud (en metros) y ángulo (en grados) para cada vector
4. Haz clic en "Calcular"
5. Visualiza los resultados con interpretación

---

## Estructura del Proyecto

```
PROYECTO ALGEBRA LINEAL/
├── algebra_lineal/              # Configuración principal de Django
│   ├── __init__.py
│   ├── settings.py              # Configuración de la aplicación
│   ├── urls.py                  # Rutas principales
│   ├── asgi.py
│   └── wsgi.py
├── calculadora/                 # Aplicación principal
│   ├── migrations/              # Migraciones de base de datos
│   ├── templates/               # Templates HTML
│   │   ├── base.html           # Template base
│   │   ├── home.html           # Página de inicio
│   │   ├── matrix_operation.html
│   │   ├── matrix_inputs.html
│   │   ├── create_equation.html
│   │   ├── equation_inputs.html
│   │   ├── equation_result.html
│   │   ├── create_vectors.html
│   │   ├── vectors_form.html
│   │   ├── sumar_vectores.html
│   │   ├── producto_punto.html
│   │   └── producto_cruz.html
│   ├── admin.py                 # Configuración del admin
│   ├── apps.py
│   ├── forms.py                 # Formularios Django (documentados)
│   ├── models.py
│   ├── tests.py
│   ├── urls.py                  # Rutas de la aplicación
│   └── views.py                 # Vistas/controladores (documentados)
├── db.sqlite3                   # Base de datos SQLite
├── manage.py                    # Script de gestión de Django
├── requirements.txt             # Dependencias del proyecto
└── README.md                    # Este archivo
```

---

## Dependencias

El proyecto utiliza las siguientes librerías:

- **Django 5.2.8**: Framework web
- **NumPy**: Operaciones numéricas y matriciales
- **Bootstrap 5.3**: Framework CSS para estilos

Todas están listadas en `requirements.txt`

---

## Características del Código

### Documentación Completa
- Todos los módulos, funciones y clases tienen docstrings
- Comentarios explicativos en los templates
- Código limpio y legible

### Validaciones
- Verificación de dimensiones de matrices
- Validación de determinantes (no puede ser cero)
- Manejo de errores en cálculos
- Tolerancia numérica para comparaciones con cero

### Conversiones Automáticas
- Fracciones a números flotantes (ej: "1/2" → 0.5)
- Coordenadas polares a rectangulares y viceversa
- Arrays de NumPy a listas de Python para templates

---

## Solución de Problemas

### Error: "No module named 'django'"
**Solución**: Asegúrate de haber activado el entorno virtual y ejecutado `pip install -r requirements.txt`

### Error: "ModuleNotFoundError: No module named 'numpy'"
**Solución**: Instala NumPy ejecutando `pip install numpy`

### Puerto 8000 ya está en uso
**Solución**: Usa un puerto diferente:
```bash
python manage.py runserver 8001
```

### Problemas con la base de datos
**Solución**: Ejecuta las migraciones nuevamente:
```bash
python manage.py migrate
```

---

## Desarrolladores

Este proyecto fue desarrollado como una calculadora educativa de álgebra lineal.

---

## Licencia

Este proyecto es de código abierto y puede ser utilizado libremente con fines educativos.

---

## Contacto

Para reportar problemas o sugerencias, por favor contacta a los desarrolladores.

---

## Historial de Versiones

### v1.0.0 (Noviembre 2025)
- Implementación inicial de operaciones con matrices
- Resolución de sistemas de ecuaciones (Cramer e Inversa)
- Operaciones con vectores en 2D
- Documentación completa del código
- Interfaz web con Bootstrap 5

---

## Próximas Mejoras

- [ ] Soporte para matrices más grandes (4×4 y superiores)
- [ ] Gráficas de vectores
- [ ] Operaciones adicionales (determinante, traza, etc.)
- [ ] Exportar resultados a PDF
- [ ] Historial de cálculos
- [ ] Modo oscuro
