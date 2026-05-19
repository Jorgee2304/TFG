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

    @Autowired
    private FaseRepository faseRepository;

    public List<Fase> listarPorObra(Long obraId) {
        return faseRepository.findByObraId(obraId);
    }

    public Fase actualizarProgreso(Long id, Integer nuevoPorcentaje) {
        return faseRepository.findById(id).map(fase -> {
            fase.setPorcentaje(nuevoPorcentaje);

            // Si llega al 100%, marcamos automáticamente como completada
            if (nuevoPorcentaje == 100) {
                fase.setCompletada(true);
            } else if (nuevoPorcentaje == 0) {
                fase.setCompletada(false);
            }

            sincronizarEstado(fase, nuevoPorcentaje);
            return faseRepository.save(fase);
        }).orElse(null);
    }
    // Método para cuando pulsas el Checkbox
    public Fase completarFase(Long id, boolean estado) {
        return faseRepository.findById(id).map(fase -> {
            fase.setCompletada(estado);

            // Si marcas completado, el progreso sube al 100 automáticamente
            int porcentaje = estado ? 100 : 0;
            fase.setPorcentaje(porcentaje);

            sincronizarEstado(fase, porcentaje);
            return faseRepository.save(fase);
        }).orElse(null);
    }

    // MÉTODO AUXILIAR: Evita repetir código y mantiene la coherencia
    private void sincronizarEstado(Fase fase, int porcentaje) {
        if (porcentaje <= 0) {
            fase.setEstado(Estado.PENDIENTE);
        } else if (porcentaje < 100) {
            fase.setEstado(Estado.EN_PROCESO);
        } else {
            fase.setEstado(Estado.COMPLETADA);
        }
    }
}
