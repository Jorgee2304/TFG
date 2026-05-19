package org.iesch.TFG.service;

import org.iesch.TFG.modelo.Incidencia;
import org.iesch.TFG.modelo.enums.EstadoIncidencia;
import org.iesch.TFG.repository.IncidenciasRepository;
import org.jspecify.annotations.Nullable;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class IncidenciaService {

    @Autowired
    private IncidenciasRepository incidenciasRepository;

    public List<Incidencia> listarTodas() {
        return incidenciasRepository.findAll();
    }

    public List<Incidencia> listarPorObra(Long id) {
        return incidenciasRepository.findByObraId(id);
    }

    public Incidencia crear(Incidencia incidencia) {
        incidencia.setFechaCreacion(LocalDateTime.now());
        incidencia.setEstado(EstadoIncidencia.PENDIENTE);
        return incidenciasRepository.save(incidencia);
    }

    public Incidencia cambiarEstado(Long id, EstadoIncidencia nuevoEstado) {
        return incidenciasRepository.findById(id).map(inc -> {
            inc.setEstado(nuevoEstado);
            return incidenciasRepository.save(inc);
        }).orElse(null);
    }
}
