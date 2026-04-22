package com.visa.visa.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.visa.visa.entities.ContrainteDocument;

@Repository
public interface ContrainteDocumentRepository extends JpaRepository<ContrainteDocument, Integer> {
    
    @Query("""
            SELECT c
            FROM ContrainteDocument c
            WHERE c.categorieVisa.id = :categorieVisaId
            """)
    List<ContrainteDocument> findByCategorie(@Param("categorieVisaId") int categorieVisaId);
    
    @Query("""
            SELECT c
            FROM ContrainteDocument c
            WHERE c.categorieVisa.id = :categorieVisaId AND c.obligatoire = true
            """)
    List<ContrainteDocument> findObligatoiresByCategorie(@Param("categorieVisaId") int categorieVisaId);
}
