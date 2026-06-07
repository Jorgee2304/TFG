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

    /**
     * Servicio que centraliza la lógica de negocio de las Obras.
     * Garantiza la integridad de datos mediante transacciones.
     */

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

    /**
     * Muestra todas las obras en la base de datos
     */
    public List<Obra> listarTodas() {
        List<Obra> obras = obraRepository.findAll();
        return obras;
    }

    /**
     * Obtiene los datos de una obra por du identificador
     */
    public Obra listarPorId(Long id) {
        return obraRepository.findById(id).orElse(null);
    }

    /**
     * Obtiene los datos de las obras de un usuario en concreto
     */
    public List<Obra> listarPorIdCliente(Long id) {
        List<Obra> obras = obraRepository.findByClienteId(id);
        return obras;
    }

    /**
     * Creamos una nueva obra, creando automaticamente sus fases
     * */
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

    /**
     * Elimina una obra segun su identificador
     */
    public void borrarObra(Long id) {
        Obra obra = obraRepository.findById(id).orElse(null);
        if (obra != null){
            faseRepository.deleteByObraId(id);
            obraRepository.deleteById(id);
        }
    }

    //Actualizamos los datos de una obra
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

    /**
     * Calculamos el progreso de la obra, devolviendo la suma de estos
     */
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

    /**
     * Muestra las esmpresas de una obra en concreto
     */
    public List<Empresa> listarEmpresas(Long id) {
        return obraRepository.findById(id)
                .map(obra -> obra.getEmpresas())
                .orElse(new ArrayList<>());
    }

    /**
     * Vincula un cliente con una obra
     */
    public Obra vincularClienteObra(Long id, Long usuarioId) {
        //Buscamos si existe la obra
        Obra obra = obraRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Obra no encontrada"));

        //Buscamos el usuario
        Usuario admin = usuarioRepository.findById(usuarioId)
                .orElseThrow(() -> new RuntimeException("Usuario no encontrado"));

        //ACTUALIZAMOS EL DUEÑO
        obra.setCliente(admin);

        //GUARDAMOS LOS CAMBIOS
        Obra obraActualizada = obraRepository.save(obra);

        return obraActualizada;
    }

    /**
     *  Devolvemos el resumen de una obra
     **/
    public ResumenObraDTO obtenerResumen(Long id) {
        //Calculamos el porcentaje medio de la fase de obra
        Double porcentaje = faseRepository.calcularProgesoMedio(id);
        if (porcentaje==null) porcentaje= 0.0;

        //Contamos las incidencias
        int incidencias = incidenciasRepository.countByObraId(id);


        //Suamamos los trabajadores de todas las empresas
        int trabajadores = empleadoRepository.contarEmpleadosRealesPorObra(id);

        ResumenObraDTO resumen = new ResumenObraDTO(porcentaje, incidencias, trabajadores);
        return resumen;

    }
}
