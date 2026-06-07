package org.iesch.TFG.service;

import org.iesch.TFG.modelo.Empresa;
import org.iesch.TFG.repository.EmpresaRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class EmpresaService {

    /**
     * Servicio que centraliza la lógica de negocio de las Empresas.
     * Garantiza la integridad de datos mediante transacciones.
     */

    @Autowired
    private EmpresaRepository empresaRepository;

    /**
     * Muestra todas las empresas
     */
    public List<Empresa> obtenerTodas() {
        return empresaRepository.findAll();
    }

    /**
     * Devuelve una empresa segun su identificador
     */
    public Optional<Empresa> obtenerPorId(Long id) {
        return empresaRepository.findById(id);
    }

    //Crea una nueva empresa
    public Empresa guardar(Empresa empresa) {
        return empresaRepository.save(empresa);
    }

    //Elimina una nueva empresa
    public void eliminar(Long id) {
        empresaRepository.deleteById(id);
    }

    //Actualiza los datos de una empresa
    public Empresa actualizar(Long id, Empresa nuevaEmpresa) {
        return empresaRepository.findById(id).map(empresa -> {
            empresa.setNombre(nuevaEmpresa.getNombre());
            empresa.setCif(nuevaEmpresa.getCif());
            empresa.setEspecialidad(nuevaEmpresa.getEspecialidad());
            return empresaRepository.save(empresa);
        }).orElseThrow(() -> new RuntimeException("Empresa no encontrada"));
    }
}
