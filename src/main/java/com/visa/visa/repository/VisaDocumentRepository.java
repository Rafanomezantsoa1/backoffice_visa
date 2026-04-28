package com.visa.visa.repository;

import com.visa.visa.entities.VisaDocument;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface VisaDocumentRepository extends JpaRepository<VisaDocument, Integer> {
}
