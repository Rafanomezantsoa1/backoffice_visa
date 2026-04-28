package com.visa.visa.entities;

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
@Table(name = "duplicata_sans_donnee")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class DuplicataSansDonnee {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @ManyToOne
    @JoinColumn(name = "id_demande", referencedColumnName = "id")
    private Demande demande;
    
    @ManyToOne
    @JoinColumn(name = "id_duplicata", referencedColumnName = "id")
    private Duplicata duplicata;
}
