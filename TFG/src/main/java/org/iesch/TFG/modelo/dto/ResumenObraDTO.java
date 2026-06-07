package org.iesch.TFG.modelo.dto;

public class ResumenObraDTO {

    /**
     * Clase utilizada para pasar los datos del resumen de una obra
     */

    private double porcentajeProgreso;
    private long incidenciasAbiertas;
    private long totalTrabajadores;

    public ResumenObraDTO(double porcentaje, long incidencias, long trabajadores) {
        this.porcentajeProgreso = porcentaje;
        this.incidenciasAbiertas = incidencias;
        this.totalTrabajadores = trabajadores;
    }

    public ResumenObraDTO() {
    }

    public double getPorcentajeProgreso() {
        return porcentajeProgreso;
    }

    public void setPorcentajeProgreso(double porcentajeProgreso) {
        this.porcentajeProgreso = porcentajeProgreso;
    }

    public long getIncidenciasAbiertas() {
        return incidenciasAbiertas;
    }

    public void setIncidenciasAbiertas(long incidenciasAbiertas) {
        this.incidenciasAbiertas = incidenciasAbiertas;
    }

    public long getTotalTrabajadores() {
        return totalTrabajadores;
    }

    public void setTotalTrabajadores(long totalTrabajadores) {
        this.totalTrabajadores = totalTrabajadores;
    }

    @Override
    public String toString() {
        return "ResumenObraDTO{" +
                "porcentajeProgreso=" + porcentajeProgreso +
                ", incidenciasAbiertas=" + incidenciasAbiertas +
                ", totalTrabajadores=" + totalTrabajadores +
                '}';
    }
}
