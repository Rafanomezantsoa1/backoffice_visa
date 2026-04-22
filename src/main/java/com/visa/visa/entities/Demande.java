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
@Table(name = "demande")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Demande {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @ManyToOne
    @JoinColumn(name = "id_passeport", referencedColumnName = "id")
    private PasseportDemandeur passeportDemandeur;
    
    @ManyToOne
    @JoinColumn(name = "id_type_visa", referencedColumnName = "id")
    private TypeVisa typeVisa;
      @ManyToOne
    @JoinColumn(name = "id_categorie_visa", referencedColumnName = "id")
    private CategorieVisa categorieVisa;
    
    @ManyToOne
    @JoinColumn(name = "id_statut", referencedColumnName = "id")
    private Statut statut;
}
