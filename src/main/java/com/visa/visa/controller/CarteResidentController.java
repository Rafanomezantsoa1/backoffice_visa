package com.visa.visa.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import com.visa.visa.entities.CarteResident;
import com.visa.visa.repository.CarteResidentRepository;

@Controller
@RequestMapping("/cartes-residents")
public class CarteResidentController {

    @Autowired
    private CarteResidentRepository carteResidentRepository;

    /**
     * Affiche la liste de toutes les cartes résidentes
     */
    @GetMapping("/liste")
    public String listCartes(Model model) {
        List<CarteResident> cartes = carteResidentRepository.findAll();
        model.addAttribute("cartes", cartes);
        model.addAttribute("total", cartes.size());
        return "liste-cartes-residents";
    }

    /**
     * Affiche le détail d'une carte résident
     */
    @GetMapping("/detail/{id}")
    public String detailCarte(@PathVariable int id, Model model) {
        CarteResident carte = carteResidentRepository.findById(id).orElse(null);
        if (carte == null) {
            return "redirect:/cartes-residents/liste?error=notfound";
        }
        model.addAttribute("carte", carte);
        return "detail-carte-resident";
    }

    /**
     * Affiche les cartes résidentes pour une demande spécifique
     */
    @GetMapping("/demande/{demandeId}")
    public String cartesByDemande(@PathVariable int demandeId, Model model) {
        List<CarteResident> cartes = carteResidentRepository.findByDemandeId(demandeId);
        model.addAttribute("cartes", cartes);
        model.addAttribute("demandeId", demandeId);
        model.addAttribute("total", cartes.size());
        return "liste-cartes-residents";
    }
}
