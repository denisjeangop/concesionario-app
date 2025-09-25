package com.concesionario.infrastructure.persistence.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "ruedas")
public class RuedaEntity {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "marca", nullable = false, length = 50)
    private String marca;

    @Column(name = "modelo", nullable = false, length = 50)
    private String modelo;

    @Column(name = "diametro", nullable = false)
    private Integer diametro;
    
    @Column(name = "coche_id")
    private Long cocheId;

    // Constructores
    public RuedaEntity() {}

    public RuedaEntity(String marca, String modelo, Integer diametro) {
        this.marca = marca;
        this.modelo = modelo;
        this.diametro = diametro;
    }

    // Getters y Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getMarca() { return marca; }
    public void setMarca(String marca) { this.marca = marca; }

    public String getModelo() { return modelo; }
    public void setModelo(String modelo) { this.modelo = modelo; }

    public Integer getDiametro() { return diametro; }
    public void setDiametro(Integer diametro) { this.diametro = diametro; }

    public Long getCocheId() { return cocheId; }
    public void setCocheId(Long cocheId) { this.cocheId = cocheId; }
}