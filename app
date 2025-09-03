import streamlit as st
from PIL import Image

# Simulación de productos subidos por empresas
productos = {
    "Pijama Clásica": {
        "imagen": "pijama.png",  # imagen de ejemplo
        "precio": 80_000,
        "opciones": {
            "Color": ["Azul", "Rosado", "Blanco"],
            "Talla": ["S", "M", "L", "XL"],
            "Iniciales": ""
        }
    }
}

# Título de la plataforma
st.title("Plataforma de Personalización de Productos")
st.write("Ofrecemos a las empresas una página web para que sus clientes personalicen productos fácilmente.")

# Tabs: Empresas vs Clientes
tab1, tab2 = st.tabs(["👔 Empresa", "🛍️ Cliente"])

with tab1:
    st.header("Subir Producto")
    nombre = st.text_input("Nombre del producto")
    precio = st.number_input("Precio", min_value=0, step=1000)
    imagen = st.file_uploader("Subir imagen del producto", type=["png", "jpg", "jpeg"])
    color = st.text_input("Opciones de color (separadas por coma)")
    talla = st.text_input("Opciones de talla (separadas por coma)")
    
    if st.button("Guardar producto"):
        st.success(f"Producto '{nombre}' guardado con éxito (simulado).")

with tab2:
    st.header("Personaliza tu Producto")
    producto = st.selectbox("Selecciona un producto", list(productos.keys()))
    
    if producto:
        info = productos[producto]
        st.image(info["imagen"], caption=producto)
        color = st.selectbox("Elige el color", info["opciones"]["Color"])
        talla = st.selectbox("Selecciona la talla", info["opciones"]["Talla"])
        iniciales = st.text_input("Agrega tus iniciales")
        
        if st.button("Ver vista previa"):
            st.success(f"Has personalizado tu {producto} en color {color}, talla {talla}, iniciales: {iniciales}.")
