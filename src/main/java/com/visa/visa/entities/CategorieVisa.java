package com.visa.visa.entities;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.List;

@Entity
@Table(name = "categorie_visa")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class CategorieVisa {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @Column(nullable = false)
    private String nom;
    
    @OneToMany(mappedBy = "categorieVisa")
    private List<ContrainteDocument> contraintes;
}
