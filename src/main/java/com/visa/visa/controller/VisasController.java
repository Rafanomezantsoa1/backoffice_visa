package com.visa.visa.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import com.visa.visa.entities.Demande;
import com.visa.visa.service.ListeDemandesService;

@Controller
@RequestMapping("/visas")
public class VisasController {

    @Autowired
    private ListeDemandesService service;

    @GetMapping("/liste")
    public String listeVisas(Model model) {
        List<Demande> visas = service.getDemandesDelivrees(); // Statut 3 = Délivré
        model.addAttribute("visas", visas);
        model.addAttribute("total", visas.size());
        return "liste-visas";
    }

    @GetMapping("/detail/{id}")
    public String detailVisa(@PathVariable int id, Model model) {
        Demande demande = service.getDemandeById(id);
        if (demande == null) {
            return "redirect:/visas/liste?error=notfound";
        }
        model.addAttribute("demande", demande);
        model.addAttribute("documentsFournis", service.getDocumentsFournisDetailsByDemande(id));
        return "detail-visa";
    }
}
