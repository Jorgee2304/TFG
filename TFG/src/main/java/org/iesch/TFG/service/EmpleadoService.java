package org.iesch.TFG.service;

import org.iesch.TFG.modelo.Empleado;
import org.iesch.TFG.modelo.Empresa;
import org.iesch.TFG.modelo.Obra;
import org.iesch.TFG.repository.EmpresaRepository;
import org.iesch.TFG.repository.ObraRepository;
import org.iesch.TFG.repository.EmpleadoRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class EmpleadoService {

    @Autowired
    private EmpleadoRepository empleadoRepository;

    @Autowired
    private EmpresaRepository empresaRepository;

    //Listar todos los Empleados
    public List<Empleado> listarTodos() {
        return empleadoRepository.findAll();
    }

    //Metodo para asignar empresas a los empleados
    @Transactional
    public Empleado asignarEmpresa(Long empleadoId, Long empresaId) {
        Empleado empleado = empleadoRepository.findById(empleadoId)
                .orElseThrow(() -> new RuntimeException("Empleado no encontrado"));
        Empresa empresa = empresaRepository.findById(empresaId)
                .orElseThrow(() -> new RuntimeException("Empresa no encontrada"));
        empleadoRepository.incrementarContador(empresaId);
        empleado.setEmpresa(empresa);
        return empleadoRepository.save(empleado);
    }

    //Listar empleado por ID
    public Empleado listarPorId(Long id) {
        return empleadoRepository.findById(id).orElse(null);
    }

    //Guardar empleado
    public Empleado guardar(Empleado p) {
        return empleadoRepository.save(p);
    }

    //Listar empleados por empresa
    public List<Empleado> listarPorEmpresa(Long empresaId) {
        return empleadoRepository.findByEmpresaId(empresaId);
    }

    //Eliminar empleado
    public void eliminar(Long id) {
        empleadoRepository.deleteById(id);
    }
}
