package com.visa.visa.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.visa.visa.entities.ContrainteDocumentTypeVisa;
import java.util.List;

@Repository
public interface ContrainteDocumentTypeVisaRepository extends JpaRepository<ContrainteDocumentTypeVisa, Integer> {
    @Query("""
                SELECT c
                FROM ContrainteDocumentTypeVisa c
                JOIN c.document d
                WHERE c.typeVisa.id = :typeVisaId
            """)
    List<ContrainteDocumentTypeVisa> findByTypeVisa(@Param("typeVisaId") int typeVisaId);

    @Query("""
                SELECT c
                FROM ContrainteDocumentTypeVisa c
                WHERE c.typeVisa.id = :typeVisaId
            """)
    List<ContrainteDocumentTypeVisa> findWithObligation(@Param("typeVisaId") int typeVisaId);
}
