package com.visa.visa.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.visa.visa.entities.ContrainteDocumentFull;

@Repository
public interface ContrainteDocumentFullRepository extends JpaRepository<ContrainteDocumentFull, Integer> {

    @Query("""
        SELECT c
        FROM ContrainteDocumentFull c
        WHERE c.typeVisa.id = :typeId
        AND c.categorieVisa.id = :categorieId
    """)
    List<ContrainteDocumentFull> findByTypeAndCategorie(int typeId, int categorieId);
}