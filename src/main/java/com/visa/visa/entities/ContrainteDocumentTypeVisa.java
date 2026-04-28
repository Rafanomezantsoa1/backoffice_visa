package com.visa.visa.entities;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "contrainte_document_type_visa")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ContrainteDocumentTypeVisa {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @ManyToOne
    @JoinColumn(name = "id_type_visa", referencedColumnName = "id")
    private TypeVisa typeVisa;
    
    @ManyToOne
    @JoinColumn(name = "id_document", referencedColumnName = "id")
    private Document document;
    
    @Column
    private Boolean obligatoire;
}