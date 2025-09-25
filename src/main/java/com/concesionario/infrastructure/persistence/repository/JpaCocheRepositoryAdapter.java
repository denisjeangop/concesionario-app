package com.concesionario.infrastructure.persistence.repository;

import com.concesionario.application.port.out.CarRepositoryPort;
import com.concesionario.domain.model.Coche;
import com.concesionario.infrastructure.persistence.entity.CocheEntity;
import com.concesionario.infrastructure.persistence.mapper.CocheMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class JpaCocheRepositoryAdapter implements CarRepositoryPort {
    
    @Autowired
    SpringDataCocheRepository springDataCocheRepository;
    
    @Autowired
    CocheMapper cocheMapper;


    @Override
    public Coche getById(Long id) {
        Optional<CocheEntity> cocheEntity = springDataCocheRepository.findById(id);
        return cocheEntity.map(cocheMapper::toDomain).orElse(null);
    }

    @Override
    public List<Coche> getAll() {
        List<CocheEntity> entities = springDataCocheRepository.findAll();
        return cocheMapper.toDomainList(entities);
    }
}
