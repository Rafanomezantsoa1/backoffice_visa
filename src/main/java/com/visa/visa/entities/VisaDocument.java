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
@Table(name = "visa_document")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class VisaDocument {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
      @ManyToOne
    @JoinColumn(name = "id_demande", referencedColumnName = "id")
    private Demande demande;
    
    @ManyToOne
    @JoinColumn(name = "id_document", referencedColumnName = "id")
    private Document document;
    
    @Column
    private Boolean fourni;
}
