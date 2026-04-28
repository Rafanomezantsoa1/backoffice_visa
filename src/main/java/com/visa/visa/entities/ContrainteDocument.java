package com.visa.visa.entities;

import com.fasterxml.jackson.annotation.JsonIgnore;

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
@Table(name = "contrainte_document")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ContrainteDocument {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @ManyToOne
    @JoinColumn(name = "id_categorie_visa", referencedColumnName = "id")
    private CategorieVisa categorieVisa;
    
    @ManyToOne
    @JoinColumn(name = "id_document", referencedColumnName = "id")
    @JsonIgnore
    private Document document;
    
    @Column
    private Boolean obligatoire;
}
