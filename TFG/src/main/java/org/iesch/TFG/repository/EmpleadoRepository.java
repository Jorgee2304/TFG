package org.iesch.TFG.repository;

import org.iesch.TFG.modelo.Empleado;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
public interface EmpleadoRepository extends JpaRepository<Empleado, Long> {

    /**
     * Repositorio para la persistencia de la entidad Empleado.
     * Proporciona operaciones CRUD base mediante JpaRepository.
     */

    //Lista los empleados de una empresa
    List<Empleado> findByEmpresaId(Long empresaId);

    //Cuenta los empleados de una empresa
    @Query("SELECT COUNT(e) FROM Empleado e JOIN e.empresa emp JOIN emp.obras o WHERE o.id = :obraId")
    Integer contarEmpleadosRealesPorObra(@Param("obraId") Long obraId);

    //Actualiza los empleados de una empresa
    @Modifying
    @Transactional
    @Query("UPDATE Empresa e SET e.numTrabajadores = e.numTrabajadores + 1 WHERE e.id = :empresaId")
    void incrementarContador(@Param("empresaId") Long empresaId);

}
