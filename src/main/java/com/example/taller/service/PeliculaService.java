package com.example.taller.service;

import com.example.taller.model.Pelicula;
import com.example.taller.repository.PeliculaRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class PeliculaService {

    @Autowired
    private PeliculaRepository peliculaRepository;

    // Obtener todas las películas
    public List<Pelicula> obtenerTodas() {
        return peliculaRepository.findAll();
    }

    // Obtener una película por ID
    public Optional<Pelicula> obtenerPorId(Long id) {
        return peliculaRepository.findById(id);
    }

    // Crear nueva película
    public Pelicula crear(Pelicula pelicula) {
        return peliculaRepository.save(pelicula);
    }

    // Actualizar película existente
    public Pelicula actualizar(Long id, Pelicula peliculaActualizada) {
        Optional<Pelicula> pelicula = peliculaRepository.findById(id);
        if (pelicula.isPresent()) {
            Pelicula p = pelicula.get();
            p.setTitulo(peliculaActualizada.getTitulo());
            p.setDirector(peliculaActualizada.getDirector());
            p.setAnio(peliculaActualizada.getAnio());
            p.setGenero(peliculaActualizada.getGenero());
            return peliculaRepository.save(p);
        }
        return null;
    }

    // Eliminar película
    public boolean eliminar(Long id) {
        if (peliculaRepository.existsById(id)) {
            peliculaRepository.deleteById(id);
            return true;
        }
        return false;
    }
}
