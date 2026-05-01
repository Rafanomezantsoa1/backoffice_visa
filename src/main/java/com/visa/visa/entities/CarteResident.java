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
@Table(name = "carte_resident")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class CarteResident {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @Column(nullable = false)
    private String numero;
    
    @Column(name = "date_delivrance")
    private LocalDate dateDelivrance;
    
    @Column(name = "date_expiration")
    private LocalDate dateExpiration;
    
    @ManyToOne
    @JoinColumn(name = "id_demande", referencedColumnName = "id")
    private Demande demande;
}
