const express = require('express');
const axios = require('axios');
const path = require('path');
const bodyParser = require('body-parser');

const app = express();
const PORT = process.env.PORT || 3000;

// API URL base (se conecta al contenedor Spring Boot)
const API_BASE_URL = process.env.API_URL || 'http://taller-api:8080/api';

// Middleware
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));
app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'views'));
app.use(express.static(path.join(__dirname, 'public')));

// ===================== PELÍCULAS =====================

// Página principal - Películas
app.get('/', async (req, res) => {
    try {
        const response = await axios.get(`${API_BASE_URL}/peliculas`);
        const peliculas = response.data;
        res.render('index', { peliculas });
    } catch (error) {
        console.error('Error:', error.message);
        res.render('index', { peliculas: [], error: 'Error al obtener películas' });
    }
});

// Agregar película
app.post('/peliculas/agregar', async (req, res) => {
    try {
        const { titulo, director, anio, genero } = req.body;
        await axios.post(`${API_BASE_URL}/peliculas`, {
            titulo,
            director,
            anio: parseInt(anio),
            genero
        });
        res.redirect('/');
    } catch (error) {
        console.error('Error:', error.message);
        res.status(500).json({ error: 'Error al agregar película' });
    }
});

// Editar película
app.put('/peliculas/:id', async (req, res) => {
    try {
        const { id } = req.params;
        const { titulo, director, anio, genero } = req.body;
        const response = await axios.put(`${API_BASE_URL}/peliculas/${id}`, {
            titulo,
            director,
            anio: parseInt(anio),
            genero
        });
        res.json(response.data);
    } catch (error) {
        console.error('Error:', error.message);
        res.status(500).json({ error: 'Error al actualizar película' });
    }
});

// Eliminar película
app.delete('/peliculas/:id', async (req, res) => {
    try {
        const { id } = req.params;
        await axios.delete(`${API_BASE_URL}/peliculas/${id}`);
        res.json({ success: true });
    } catch (error) {
        console.error('Error:', error.message);
        res.status(500).json({ error: 'Error al eliminar película' });
    }
});

// ===================== PRODUCTOS =====================

// Página de productos
app.get('/productos', async (req, res) => {
    try {
        const response = await axios.get(`${API_BASE_URL}/productos`);
        const productos = response.data;
        res.render('productos', { productos });
    } catch (error) {
        console.error('Error:', error.message);
        res.render('productos', { productos: [], error: 'Error al obtener productos' });
    }
});

// Agregar producto
app.post('/productos/agregar', async (req, res) => {
    try {
        const { nombre, categoria, precio, stock } = req.body;
        await axios.post(`${API_BASE_URL}/productos`, {
            nombre,
            categoria,
            precio: parseFloat(precio),
            stock: parseInt(stock)
        });
        res.redirect('/productos');
    } catch (error) {
        console.error('Error:', error.message);
        res.status(500).json({ error: 'Error al agregar producto' });
    }
});

// Editar producto
app.put('/productos/:id', async (req, res) => {
    try {
        const { id } = req.params;
        const { nombre, categoria, precio, stock } = req.body;
        const response = await axios.put(`${API_BASE_URL}/productos/${id}`, {
            nombre,
            categoria,
            precio: parseFloat(precio),
            stock: parseInt(stock)
        });
        res.json(response.data);
    } catch (error) {
        console.error('Error:', error.message);
        res.status(500).json({ error: 'Error al actualizar producto' });
    }
});

// Eliminar producto
app.delete('/productos/:id', async (req, res) => {
    try {
        const { id } = req.params;
        await axios.delete(`${API_BASE_URL}/productos/${id}`);
        res.json({ success: true });
    } catch (error) {
        console.error('Error:', error.message);
        res.status(500).json({ error: 'Error al eliminar producto' });
    }
});

// Health check
app.get('/health', (req, res) => {
    res.json({ status: 'OK', timestamp: new Date().toISOString() });
});

// Iniciar servidor
app.listen(PORT, () => {
    console.log(`Cliente Node.js corriendo en puerto ${PORT}`);
    console.log(`API Base URL: ${API_BASE_URL}`);
});
