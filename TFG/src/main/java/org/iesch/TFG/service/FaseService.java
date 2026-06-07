package org.iesch.TFG.service;

import org.iesch.TFG.modelo.Fase;
import org.iesch.TFG.modelo.enums.Estado;
import org.iesch.TFG.repository.FaseRepository;
import org.jspecify.annotations.Nullable;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class FaseService {

    /**
     * Servicio que centraliza la lógica de negocio de lsa Fases.
     * Garantiza la integridad de datos mediante transacciones.
     */

    @Autowired
    private FaseRepository faseRepository;

    /**
     * Listar fases de una obra
     */
    public List<Fase> listarPorObra(Long obraId) {
        return faseRepository.findByObraId(obraId);
    }

    /**
     * Cambia el estado de una Fase
     */
    public  Fase cambiarEstado(Long id, int porcentaje) {
        Estado estado;
        if (porcentaje==100){
            estado = Estado.COMPLETADA;
        }else if(porcentaje<100 & porcentaje>0){
            estado = Estado.EN_PROCESO;
        }else {
            estado = Estado.PENDIENTE;
        }
        return faseRepository.findById(id).map(fase -> {
            fase.setPorcentaje(porcentaje);
            fase.setEstado(estado);
            return faseRepository.save(fase);
        }).orElse(null);
    }
}
