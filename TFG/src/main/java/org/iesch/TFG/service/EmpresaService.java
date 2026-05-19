package org.iesch.TFG.service;

import org.iesch.TFG.modelo.Empresa;
import org.iesch.TFG.repository.EmpresaRepository;
import org.jspecify.annotations.Nullable;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class EmpresaService {

    @Autowired
    private EmpresaRepository empresaRepository;

    public List<Empresa> obtenerTodas() {
        return empresaRepository.findAll();
    }

    public Optional<Empresa> obtenerPorId(Long id) {
        return empresaRepository.findById(id);
    }

    public Empresa guardar(Empresa empresa) {
        return empresaRepository.save(empresa);
    }

    public void eliminar(Long id) {
        empresaRepository.deleteById(id);
    }

    public Empresa actualizar(Long id, Empresa nuevaEmpresa) {
        return empresaRepository.findById(id).map(empresa -> {
            empresa.setNombre(nuevaEmpresa.getNombre());
            empresa.setCif(nuevaEmpresa.getCif());
            empresa.setEspecialidad(nuevaEmpresa.getEspecialidad());
            return empresaRepository.save(empresa);
        }).orElseThrow(() -> new RuntimeException("Empresa no encontrada"));
    }
}
