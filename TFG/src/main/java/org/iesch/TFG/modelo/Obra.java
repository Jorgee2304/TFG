package org.iesch.TFG.modelo;

import jakarta.persistence.*;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

@Entity
@Table(name = "obras")
public class Obra {

    /**
     * Entidad JPA que actúa como núcleo del sistema, representando una Obra de construcción.
     * Mapea la tabla 'obras' y gestiona la relación Many-to-One con el 'Usuario' (cliente)
     * y la relación Many-to-Many con la entidad 'Empresa', permitiendo la asignación
     * multientidad de subcontratas a un mismo proyecto.
     */

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String nombre;
    private String direccion;
    private String localidad;
    private Double latitud;
    private Double longitud;
    private LocalDate fechaInicio;
    private LocalDate fechaFin;
    private BigDecimal presupuesto;

    @ManyToOne
    @JoinColumn(name = "cliente_id")
    private Usuario cliente;

    // En Obra.java
    @ManyToMany(cascade = { CascadeType.PERSIST, CascadeType.MERGE }) // No pongas REMOVE aquí o borrarás las empresas también
    @JoinTable(
            name = "obras_empresas",
            joinColumns = @JoinColumn(name = "obra_id"),
            inverseJoinColumns = @JoinColumn(name = "empresa_id")
    )
    private List<Empresa> empresas;

    public Obra() {
    }

    public Obra(Long id, String nombre, String direccion, String localidad, Double latitud, Double longitud, LocalDate fechaInicio, LocalDate fechaFin, BigDecimal presupuesto, Usuario cliente, List<Empresa> empresas) {
        this.id = id;
        this.nombre = nombre;
        this.direccion = direccion;
        this.localidad = localidad;
        this.latitud = latitud;
        this.longitud = longitud;
        this.fechaInicio = fechaInicio;
        this.fechaFin = fechaFin;
        this.presupuesto = presupuesto;
        this.cliente = cliente;
        this.empresas = empresas;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getDireccion() {
        return direccion;
    }

    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }

    public String getLocalidad() {
        return localidad;
    }

    public void setLocalidad(String localidad) {
        this.localidad = localidad;
    }

    public Double getLatitud() {
        return latitud;
    }

    public void setLatitud(Double latitud) {
        this.latitud = latitud;
    }

    public Double getLongitud() {
        return longitud;
    }

    public void setLongitud(Double longitud) {
        this.longitud = longitud;
    }

    public LocalDate getFechaInicio() {
        return fechaInicio;
    }

    public void setFechaInicio(LocalDate fechaInicio) {
        this.fechaInicio = fechaInicio;
    }

    public LocalDate getFechaFin() {
        return fechaFin;
    }

    public void setFechaFin(LocalDate fechaFin) {
        this.fechaFin = fechaFin;
    }

    public BigDecimal getPresupuesto() {
        return presupuesto;
    }

    public void setPresupuesto(BigDecimal presupuesto) {
        this.presupuesto = presupuesto;
    }

    public Usuario getCliente() {
        return cliente;
    }

    public void setCliente(Usuario cliente) {
        this.cliente = cliente;
    }

    public List<Empresa> getEmpresas() {
        return empresas;
    }

    public void setEmpresas(List<Empresa> empresas) {
        this.empresas = empresas;
    }

    @Override
    public String toString() {
        return "Obra{" +
                "id=" + id +
                ", nombre='" + nombre + '\'' +
                ", direccion='" + direccion + '\'' +
                ", localidad='" + localidad + '\'' +
                ", latitud=" + latitud +
                ", longitud=" + longitud +
                ", fechaInicio=" + fechaInicio +
                ", fechaFin=" + fechaFin +
                ", presupuesto=" + presupuesto +
                ", cliente=" + cliente +
                ", empresas=" + empresas +
                '}';
    }
}
