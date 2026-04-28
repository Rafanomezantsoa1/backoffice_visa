package com.visa.visa.controller;

import java.sql.Date;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.visa.visa.service.TraitementDuplicataService;
import com.visa.visa.service.TraitementDuplicataService.DemandeSaveResult;

import jakarta.servlet.http.HttpServletRequest;

@Controller
public class SaveDemandeDuplicataController {

    @Autowired
    private TraitementDuplicataService service;

    @GetMapping("/demande-duplicata")
    public String formDemandeDuplicata(Model model) {
        model.addAttribute("nationalites", service.getNationalites());
        model.addAttribute("situationsFamiliales", service.getSituationsFamiliales());
        model.addAttribute("documents", service.getDocuments());
        return "formulaire-demande-duplicata";
    }

    @PostMapping("/saveDemandeDuplicata")
    public String saveDemandeDuplicata(HttpServletRequest request, Model model) {

        // ...existing parameter extraction...
        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        String sexe = request.getParameter("sexe");
        String telephone = request.getParameter("telephone");
        String email = request.getParameter("email");
        String adresseMada = request.getParameter("adresse_mada");

        Date dateNaissance = null;
        String dateNaissanceStr = request.getParameter("date_naissance");
        if (dateNaissanceStr != null && !dateNaissanceStr.isEmpty()) {
            dateNaissance = Date.valueOf(dateNaissanceStr);
        }

        String[] nationalitesStr = request.getParameterValues("nationalites");
        List<Integer> nationalites = new ArrayList<>();
        if (nationalitesStr != null) {
            for (String nat : nationalitesStr) {
                nationalites.add(Integer.parseInt(nat));
            }
        }

        String numeroPasseport = request.getParameter("numero_passeport");
        Date datePass = null;
        String datePassStr = request.getParameter("date_pass");
        if (datePassStr != null && !datePassStr.isEmpty()) {
            datePass = Date.valueOf(datePassStr);
        }

        int situationFamiliale = Integer.parseInt(request.getParameter("situation_familiale"));

        Date dateDemande = null;
        String dateDemandeStr = request.getParameter("date_demande");
        if (dateDemandeStr != null && !dateDemandeStr.isEmpty()) {
            dateDemande = Date.valueOf(dateDemandeStr);
        }

        String[] documentsStr = request.getParameterValues("documents");
        List<Integer> documents = new ArrayList<>();
        if (documentsStr != null) {
            for (String doc : documentsStr) {
                documents.add(Integer.parseInt(doc));
            }
        }

        // Cause du duplicata
        String causeDuplicata = request.getParameter("cause_duplicata");

        // ...existing service call...
        DemandeSaveResult result = service.saveDemandeDuplicata(
                nom,
                prenom,
                dateNaissance,
                sexe,
                telephone,
                email,
                adresseMada,
                nationalites,
                numeroPasseport,
                datePass,
                situationFamiliale,
                dateDemande,
                documents,
                causeDuplicata);

        if (result.isSuccess()) {
            model.addAttribute("successMessage", result.getSuccessMessage());
            return "redirect:/demandes/liste?success=true";
        } else {
            model.addAttribute("errors", result.getErrors());
            model.addAttribute("nationalites", service.getNationalites());
            model.addAttribute("situationsFamiliales", service.getSituationsFamiliales());
            model.addAttribute("documents", service.getDocuments());
            return "formulaire-demande-duplicata";
        }
    }
}
