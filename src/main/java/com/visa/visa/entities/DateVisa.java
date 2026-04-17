package com.visa.visa.entities;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDate;

@Entity
@Table(name = "date_visa")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class DateVisa {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @Column
    private LocalDate dateDelivrance;
    
    @Column
    private LocalDate dateExpiration;
    
    @ManyToOne
    @JoinColumn(name = "id_visa", referencedColumnName = "id")
    private Visa visa;
}
