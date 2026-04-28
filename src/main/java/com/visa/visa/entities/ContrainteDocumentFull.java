package com.visa.visa.entities;

import com.fasterxml.jackson.annotation.JsonIgnore;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Data
public class ContrainteDocumentFull {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @ManyToOne
    @JoinColumn(name = "type_visa_id")
    private TypeVisa typeVisa;

    @ManyToOne
    @JoinColumn(name = "categorie_visa_id")
    private CategorieVisa categorieVisa;

    @ManyToOne
    @JoinColumn(name = "document_id")
    @JsonIgnore
    private Document document;

    private Boolean obligatoire;
}