package com.visa.visa.entities;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.List;

@Entity
@Table(name = "visa")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Visa {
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
    
    @OneToMany(mappedBy = "visa")
    private List<DateVisa> dateVisas;
    
    @OneToMany(mappedBy = "visa")
    private List<CarteResident> cartesResident;
    
    @OneToMany(mappedBy = "visa")
    private List<VisaDocument> visaDocuments;
}
