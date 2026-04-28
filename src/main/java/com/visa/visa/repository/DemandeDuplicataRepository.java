package com.visa.visa.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.visa.visa.entities.DemandeDuplicata;

@Repository
public interface DemandeDuplicataRepository extends JpaRepository<DemandeDuplicata, Integer> {
    
    List<DemandeDuplicata> findByStatut(String statut);
    
    Optional<DemandeDuplicata> findByDemandeId(Integer demandeId);
    
    List<DemandeDuplicata> findByStatutOrderByIdDesc(String statut);
}
