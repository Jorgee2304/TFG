package org.iesch.TFG.repository;

import org.iesch.TFG.modelo.Incidencia;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface IncidenciasRepository extends JpaRepository<Incidencia, Long> {

    List<Incidencia> findByObraId(Long obraId);

    @Query("SELECT COUNT(i) FROM Incidencia i WHERE i.obra.id = :obraId AND i.estado != 'CERRADA'")
    Integer countByObraId(@Param("obraId") Long obraId);
}
