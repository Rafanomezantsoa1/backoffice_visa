package com.visa.visa.entities;

import jakarta.persistence.*;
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
    
    @ManyToOne
    @JoinColumn(name = "id_visa", referencedColumnName = "id")
    private Visa visa;
}
