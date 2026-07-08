function editarPelicula(id) {
    const nuevaTitulo = prompt("Nuevo título:");
    if (!nuevaTitulo) return;

    const nuevoDirector = prompt("Nuevo director:");
    if (!nuevoDirector) return;

    const nuevoAnio = prompt("Nuevo año:");
    if (!nuevoAnio) return;

    const nuevoGenero = prompt("Nuevo género:");
    if (!nuevoGenero) return;

    fetch(`/peliculas/${id}`, {
        method: 'PUT',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            titulo: nuevaTitulo,
            director: nuevoDirector,
            anio: parseInt(nuevoAnio),
            genero: nuevoGenero
        })
    })
    .then(response => {
        if (response.ok) {
            alert('Película actualizada correctamente');
            location.reload();
        } else {
            alert('Error al actualizar película');
        }
    })
    .catch(error => console.error('Error:', error));
}

function eliminarPelicula(id) {
    if (!confirm('¿Estás seguro de que deseas eliminar esta película?')) return;

    fetch(`/peliculas/${id}`, {
        method: 'DELETE'
    })
    .then(response => {
        if (response.ok) {
            alert('Película eliminada correctamente');
            location.reload();
        } else {
            alert('Error al eliminar película');
        }
    })
    .catch(error => console.error('Error:', error));
}

function editarProducto(id) {
    const nuevoNombre = prompt("Nuevo nombre:");
    if (!nuevoNombre) return;

    const nuevaCategoria = prompt("Nueva categoría:");
    if (!nuevaCategoria) return;

    const nuevoPrecio = prompt("Nuevo precio:");
    if (!nuevoPrecio) return;

    const nuevoStock = prompt("Nuevo stock:");
    if (!nuevoStock) return;

    fetch(`/productos/${id}`, {
        method: 'PUT',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            nombre: nuevoNombre,
            categoria: nuevaCategoria,
            precio: parseFloat(nuevoPrecio),
            stock: parseInt(nuevoStock)
        })
    })
    .then(response => {
        if (response.ok) {
            alert('Producto actualizado correctamente');
            location.reload();
        } else {
            alert('Error al actualizar producto');
        }
    })
    .catch(error => console.error('Error:', error));
}

function eliminarProducto(id) {
    if (!confirm('¿Estás seguro de que deseas eliminar este producto?')) return;

    fetch(`/productos/${id}`, {
        method: 'DELETE'
    })
    .then(response => {
        if (response.ok) {
            alert('Producto eliminado correctamente');
            location.reload();
        } else {
            alert('Error al eliminar producto');
        }
    })
    .catch(error => console.error('Error:', error));
}
