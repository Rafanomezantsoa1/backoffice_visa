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
@Table(name = "scan")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Scan {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @Column(name = "path_fichier")
    private String pathFichier;
      @ManyToOne
    @JoinColumn(name = "id_document", referencedColumnName = "id")
    private Document document;
    
    @Column(name = "date_scan")
    private LocalDate dateScan;
    
    @ManyToOne
    @JoinColumn(name = "id_demande", referencedColumnName = "id")
    private Demande demande;
    
    @ManyToOne
    @JoinColumn(name = "id_demande_duplicata", referencedColumnName = "id")
    private DemandeDuplicata demandeDuplicata;
}
