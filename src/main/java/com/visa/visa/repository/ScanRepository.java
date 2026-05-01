package com.visa.visa.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.visa.visa.entities.Scan;

@Repository
public interface ScanRepository extends JpaRepository<Scan, Integer> {
    List<Scan> findByDemandeId(Integer demandeId);
    List<Scan> findByDemandeDuplicataId(Integer demandeDuplicataId);
    Optional<Scan> findByDemandeIdAndDocumentId(Integer demandeId, Integer documentId);
}
