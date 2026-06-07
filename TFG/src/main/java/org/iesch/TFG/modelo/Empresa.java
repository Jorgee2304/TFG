package org.iesch.TFG.modelo;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;

import java.util.List;

@Entity
@Table(name = "empresas")
public class Empresa {

    /**
     * Entidad JPA que representa a una empresa subcontratada.
     * Mapea la tabla 'empresas' y gestiona la relación One-to-Many con sus empleados,
     * además de la relación Many-to-Many con las obras en las que participa.
     */

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String nombre;
    private String cif;
    private String especialidad;

    @OneToMany(mappedBy = "empresa", cascade = CascadeType.ALL)
    private List<Empleado> personal;

    @Column(name = "num_trabajadores")
    private Integer numTrabajadores;

    @ManyToMany(mappedBy = "empresas")
    @JsonIgnore
    private List<Obra> obras;

    public Empresa() {
    }

    public Empresa(Long id, String nombre, String cif, String especialidad, List<Empleado> personal, Integer numTrabajadores, List<Obra> obras) {
        this.id = id;
        this.nombre = nombre;
        this.cif = cif;
        this.especialidad = especialidad;
        this.personal = personal;
        this.numTrabajadores = numTrabajadores;
        this.obras = obras;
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

    public String getCif() {
        return cif;
    }

    public void setCif(String cif) {
        this.cif = cif;
    }

    public String getEspecialidad() {
        return especialidad;
    }

    public void setEspecialidad(String especialidad) {
        this.especialidad = especialidad;
    }

    public List<Empleado> getPersonal() {
        return personal;
    }

    public void setPersonal(List<Empleado> personal) {
        this.personal = personal;
    }

    public Integer getNumTrabajadores() {
        return numTrabajadores;
    }

    public void setNumTrabajadores(Integer numTrabajadores) {
        this.numTrabajadores = numTrabajadores;
    }

    public List<Obra> getObras() {
        return obras;
    }

    public void setObras(List<Obra> obras) {
        this.obras = obras;
    }

    @Override
    public String toString() {
        return "Empresa{" +
                "id=" + id +
                ", nombre='" + nombre + '\'' +
                ", cif='" + cif + '\'' +
                ", especialidad='" + especialidad + '\'' +
                ", personal=" + personal +
                ", numTrabajadores=" + numTrabajadores +
                ", obras=" + obras +
                '}';
    }
}
