package com.visa.visa.entities;

import java.time.LocalDate;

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
@Table(name = "demande_duplicata")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class DemandeDuplicata {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @ManyToOne
    @JoinColumn(name = "id_demande", referencedColumnName = "id")
    private Demande demande; // Référence à la demande de visa originale
    
    @Column
    private String cause; // Motif de la demande de duplicata
    
    @Column
    private String statut; // "En attente", "Approuvée", "Rejetée"
    
    @Column
    private LocalDate dateCreation;
    
    @Column
    private String motifRejet;
}
