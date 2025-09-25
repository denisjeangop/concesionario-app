package com.concesionario.infrastructure.persistence.repository;

import com.concesionario.infrastructure.persistence.entity.CocheEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface SpringDataCocheRepository extends JpaRepository<CocheEntity, Long> {
}
