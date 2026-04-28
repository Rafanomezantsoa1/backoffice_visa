package com.visa.visa.entities;

import java.time.LocalDate;
import java.util.List;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "demandeur")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Demandeur {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @Column
    private String nom;
    
    @Column
    private String prenom;
    
    @Column
    private LocalDate dateNaissance;
    
    @Column
    private String adresseMada;
    
    @Column
    private String telephone;
    
    @Column
    private String email;
    
    @Column
    private String sexe;
    
    @OneToMany(mappedBy = "demandeur")
    private List<PasseportDemandeur> passports;
    
    @OneToMany(mappedBy = "demandeur")
    private List<NationaliteDemandeur> nationalites;
    
    @OneToMany(mappedBy = "demandeur")
    private List<SituationFamilialeDemandeur> situationsFamiliales;
}
