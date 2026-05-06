package com.visa.visa.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import com.visa.visa.entities.Demande;
import com.visa.visa.service.ListeDemandesService;

@Controller
@RequestMapping("/public")
public class PublicController {

    @Autowired
    private ListeDemandesService service;

    @GetMapping("/status/{id}")
    public String publicStatus(@PathVariable int id, Model model) {
        Demande demande = service.getDemandeById(id);
        if (demande == null) {
            return "public-status-notfound";
        }
        model.addAttribute("demande", demande);
        return "public-status";
    }
}
