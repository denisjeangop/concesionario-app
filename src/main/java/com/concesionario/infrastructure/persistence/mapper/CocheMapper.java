package com.concesionario.infrastructure.persistence.mapper;

import com.concesionario.domain.model.Coche;
import com.concesionario.infrastructure.persistence.entity.CocheEntity;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.stream.Collectors;

@Component
public class CocheMapper {
    
    /**
     * Convierte de CocheEntity (infrastructure) a Coche (domain)
     */
    public Coche toDomain(CocheEntity entity) {
        if (entity == null) {
            return null;
        }
        
        return new Coche(
            entity.getId(),
            entity.getMarca(),
            entity.getModelo(),
            entity.getAnioFabricacion()
        );
    }
    
    /**
     * Convierte de Coche (domain) a CocheEntity (infrastructure)
     */
    public CocheEntity toEntity(Coche coche) {
        if (coche == null) {
            return null;
        }
        
        return new CocheEntity(
            coche.getMarca(),
            coche.getModelo(),
            coche.getAnioFabricacion()
        );
    }
    
    /**
     * Convierte lista de entidades a lista de objetos de dominio
     */
    public List<Coche> toDomainList(List<CocheEntity> entities) {
        if (entities == null) {
            return null;
        }
        
        return entities.stream()
            .map(this::toDomain)
            .collect(Collectors.toList());
    }
    
    /**
     * Convierte lista de objetos de dominio a lista de entidades
     */
    public List<CocheEntity> toEntityList(List<Coche> coches) {
        if (coches == null) {
            return null;
        }
        
        return coches.stream()
            .map(this::toEntity)
            .collect(Collectors.toList());
    }
}