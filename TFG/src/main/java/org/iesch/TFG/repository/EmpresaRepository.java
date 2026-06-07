package org.iesch.TFG.repository;

import org.iesch.TFG.modelo.Empleado;
import org.iesch.TFG.modelo.Empresa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface EmpresaRepository extends JpaRepository<Empresa, Long> {

    /**
     * Repositorio para la persistencia de la entidad Empresa.
     * Proporciona operaciones CRUD base mediante JpaRepository.
     */

}
