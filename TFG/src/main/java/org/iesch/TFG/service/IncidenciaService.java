package org.iesch.TFG.service;

import org.iesch.TFG.modelo.Incidencia;
import org.iesch.TFG.modelo.Obra;
import org.iesch.TFG.modelo.enums.Estado;
import org.iesch.TFG.modelo.enums.EstadoIncidencia;
import org.iesch.TFG.repository.IncidenciasRepository;
import org.iesch.TFG.repository.ObraRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
public class IncidenciaService {

    /**
     * Servicio que centraliza la lógica de negocio de las Incidencias.
     * Garantiza la integridad de datos mediante transacciones.
     */

    @Autowired
    private IncidenciasRepository incidenciasRepository;

    @Autowired
    private ObraRepository obraRepository;

    public List<Incidencia> listarTodas() {
        return incidenciasRepository.findAll();
    }

    /**
     * Muestra las incidencias pendientes de una obra
     */
    public List<Incidencia> listarPorObraPendiente(Long id) {
        List<Incidencia> incidencias =  incidenciasRepository.findByObraId(id);
        return incidencias.stream()
                .filter(i -> i.getEstado() == EstadoIncidencia.PENDIENTE)
                .toList();
    }

    /**
     * Muestra las incidencias resueltas de una obra
     */
    public List<Incidencia> listarPorObraResueltas(Long id) {
        List<Incidencia> incidencias =  incidenciasRepository.findByObraId(id);
        return incidencias.stream()
                .filter(i -> i.getEstado() == EstadoIncidencia.RESUELTA)
                .toList();
    }

    /**
     * Creamos una nueva incidencia para una obra
     */
    public Incidencia crear(Incidencia incidencia, Long obraId) {
        //Optional<Obra> obra = obraRepository.findById(obraId);
        return obraRepository.findById(obraId).map(obra -> {
            incidencia.setObra(obra);
            incidencia.setEstado(EstadoIncidencia.PENDIENTE);
            incidencia.setFechaCreacion(LocalDateTime.now());
            return incidenciasRepository.save(incidencia);
        }).orElse(null);
    }

    /**
     * Cambiamos el estado de una incidencia segun su Id
     */
    public Incidencia cambiarEstado(Long id) {
        return incidenciasRepository.findById(id).map(inc -> {
            inc.setEstado(EstadoIncidencia.RESUELTA);
            return incidenciasRepository.save(inc);
        }).orElse(null);
    }
}
