package org.iesch.TFG.service;

import jakarta.transaction.Transactional;
import org.iesch.TFG.modelo.Empresa;
import org.iesch.TFG.modelo.Fase;
import org.iesch.TFG.modelo.Obra;
import org.iesch.TFG.modelo.Usuario;
import org.iesch.TFG.modelo.dto.ResumenObraDTO;
import org.iesch.TFG.modelo.enums.Estado;
import org.iesch.TFG.repository.*;
import org.jspecify.annotations.Nullable;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@Service
public class ObraService {

    @Autowired
    private ObraRepository obraRepository;

    @Autowired
    private FaseRepository faseRepository;

    @Autowired
    private EmpresaRepository empresaRepository;

    @Autowired
    private UsuarioRepository usuarioRepository;

    @Autowired
    private IncidenciasRepository incidenciasRepository;

    @Autowired
    private EmpleadoRepository empleadoRepository;

    //Listamos todas las obras
    public List<Obra> listarTodas() {
        List<Obra> obras = obraRepository.findAll();
        return obras;
    }

    //Listamos obra por ID
    public Obra listarPorId(Long id) {
        return obraRepository.findById(id).orElse(null);
    }

    //Listar obras por Id del cliente
    public List<Obra> listarPorIdCliente(Long id) {
        List<Obra> obras = obraRepository.findByClienteId(id);
        return obras;
    }

    // Creamos una obra
    @Transactional
    public Obra crearObraConFases(Obra obra) {
        Obra guardada = obraRepository.save(obra);

        // Creamos fases por defecto automáticamente
        List<String> nombresFases = List.of("Cimentación", "Estructura", "Cerramientos", "Instalaciones");

        for (String nombre : nombresFases) {
            Fase fase = new Fase();
            fase.setNombre(nombre);
            fase.setPorcentaje(0);
            fase.setEstado(Estado.PENDIENTE);
            fase.setObra(guardada);
            faseRepository.save(fase);
        }

        return guardada;
    }

    //Eliminamos una obra
    public void borrarObra(Long id) {
        Obra obra = obraRepository.findById(id).orElse(null);
        if (obra != null){
            faseRepository.deleteByObraId(id);
            obraRepository.deleteById(id);
        }
    }

    //Asignamos una empresa a la obra
    public Obra asignarEmpresaAObra(Long obraId, Long empresaId) {
        Obra obra = obraRepository.findById(obraId)
                .orElseThrow(() -> new RuntimeException("Obra no encontrada"));
        Empresa empresa = empresaRepository.findById(empresaId)
                .orElseThrow(() -> new RuntimeException("Empresa no encontrada"));

        obra.getEmpresas().add(empresa);
        return obraRepository.save(obra);
    }

    public Obra actualizarObra(Long id, Obra obra) {
        //Buscamos la obra en la BD
        Obra obraBD = obraRepository.findById(id).orElse(null);
        //Le ponemos los nuevos datos
        obraBD.setId(obra.getId());
        obraBD.setNombre(obra.getNombre());
        obraBD.setDireccion(obra.getDireccion());
        obraBD.setLatitud(obra.getLatitud());
        obraBD.setLongitud(obra.getLongitud());
        obraBD.setFechaInicio(obra.getFechaInicio());
        obraBD.setFechaFin(obra.getFechaFin());
        obraBD.setPresupuesto(obra.getPresupuesto());
        obraBD.setCliente(obra.getCliente());
        //Guardamos la nueva obra
        obraRepository.save(obraBD);
        return obraBD;
    }

    public Double calcularProgresoGlobal(Long obraId) {
        List<Fase> fases = faseRepository.findByObraId(obraId);

        if (fases.isEmpty()) return 0.0;

        // Sumamos todos los porcentajes
        double suma = fases.stream()
                .mapToDouble(Fase::getPorcentaje)
                .sum();

        // Devolvemos la media (Suma / Número de fases)
        return suma / fases.size();
    }

    public List<Empresa> listarEmpresas(Long id) {
        return obraRepository.findById(id)
                .map(obra -> obra.getEmpresas())
                .orElse(new ArrayList<>());
    }

    public Obra vincularClienteObra(Long id, Long usuarioId) {
        // 1. Buscamos si existe la obra
        Obra obra = obraRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Obra no encontrada"));

        // 2. Buscamos el usuario (el admin que está logueado en el Oppo)
        Usuario admin = usuarioRepository.findById(usuarioId)
                .orElseThrow(() -> new RuntimeException("Usuario no encontrado"));

        // 3. ACTUALIZAMOS EL DUEÑO
        obra.setCliente(admin);

        // 4. GUARDAMOS LOS CAMBIOS
        Obra obraActualizada = obraRepository.save(obra);

        return obraActualizada;
    }

    public ResumenObraDTO obtenerResumen(Long id) {
        // 1.Calculamos el porcentaje medio de la fase de obra
        Double porcentaje = faseRepository.calcularProgesoMedio(id);
        if (porcentaje==null) porcentaje= 0.0;

        // 2.Contamos las incidencias
        int incidencias = incidenciasRepository.countByObraId(id);

        // 3.Suamamos los trabajadores de todas las empresas
        int trabajadores = empleadoRepository.contarEmpleadosRealesPorObra(id);

        ResumenObraDTO resumen = new ResumenObraDTO(porcentaje, incidencias, trabajadores);
        return resumen;

    }
}
