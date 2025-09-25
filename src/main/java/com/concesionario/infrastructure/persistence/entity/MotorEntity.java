package com.concesionario.infrastructure.persistence.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "motores")
public class MotorEntity {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "tipo", nullable = false, length = 30)
    private String tipo; 

    @Column(name = "potencia", nullable = false)
    private Integer potencia; 

    @Column(name = "cilindrada", nullable = false)
    private Double cilindrada;

    @Column(name = "kilometraje")
    private Integer kilometraje;
    
    @Column(name = "coche_id")
    private Long cocheId;

    // Constructores
    public MotorEntity() {}

    public MotorEntity(String tipo, Integer potencia, Double cilindrada, Integer kilometraje) {
        this.tipo = tipo;
        this.potencia = potencia;
        this.cilindrada = cilindrada;
        this.kilometraje = kilometraje;
    }

    // Getters y Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getTipo() { return tipo; }
    public void setTipo(String tipo) { this.tipo = tipo; }

    public Integer getPotencia() { return potencia; }
    public void setPotencia(Integer potencia) { this.potencia = potencia; }

    public Double getCilindrada() { return cilindrada; }
    public void setCilindrada(Double cilindrada) { this.cilindrada = cilindrada; }

    public Integer getKilometraje() { return kilometraje; }
    public void setKilometraje(Integer kilometraje) { this.kilometraje = kilometraje; }

    public Long getCocheId() { return cocheId; }
    public void setCocheId(Long cocheId) { this.cocheId = cocheId; }
}