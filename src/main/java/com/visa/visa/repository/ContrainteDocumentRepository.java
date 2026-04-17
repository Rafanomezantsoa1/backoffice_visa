package com.visa.visa.repository;

import com.visa.visa.entities.ContrainteDocument;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ContrainteDocumentRepository extends JpaRepository<ContrainteDocument, Integer> {
}
