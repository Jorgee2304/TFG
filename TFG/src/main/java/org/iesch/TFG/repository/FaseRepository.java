package org.iesch.TFG.repository;

import org.iesch.TFG.modelo.Fase;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface FaseRepository extends JpaRepository<Fase, Long> {

    List<Fase> findByObraId(Long id);

    void deleteByObraId(Long id);

    @Query("SELECT AVG(f.porcentaje) FROM Fase f WHERE f.obra.id = :obraId")
    Double calcularProgesoMedio(@Param("obraId") Long obraId);
}