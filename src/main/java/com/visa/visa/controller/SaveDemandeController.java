package com.visa.visa.controller;

import java.sql.Date;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;

import com.visa.visa.service.TraitementVisaTransfomableService;
import com.visa.visa.service.TraitementVisaTransfomableService.DemandeSaveResult;

import jakarta.servlet.http.HttpServletRequest;

@Controller
public class SaveDemandeController {

    @Autowired
    private TraitementVisaTransfomableService service;

    @PostMapping("/saveDemande")
    public String saveDemande(HttpServletRequest request, Model model) {

        // ================= RÉCUPÉRATION DES PARAMÈTRES =================
        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        String sexe = request.getParameter("sexe");
        String telephone = request.getParameter("telephone");
        String email = request.getParameter("email");
        String adresseMada = request.getParameter("adresse_mada");

        // Date naissance
        Date dateNaissance = null;
        String dateNaissanceStr = request.getParameter("date_naissance");
        if (dateNaissanceStr != null && !dateNaissanceStr.isEmpty()) {
            dateNaissance = Date.valueOf(dateNaissanceStr);
        }

        // Nationalités (multiple)
        String[] nationalitesStr = request.getParameterValues("nationalites");
        List<Integer> nationalites = new ArrayList<>();
        if (nationalitesStr != null) {
            for (String nat : nationalitesStr) {
                nationalites.add(Integer.parseInt(nat));
            }
        }        // Passeport
        String numeroPasseport = request.getParameter("numero_passeport");
        Date datePass = null;
        String datePassStr = request.getParameter("date_pass");
        if (datePassStr != null && !datePassStr.isEmpty()) {
            datePass = Date.valueOf(datePassStr);
        }

        // Situation familiale
        int situationFamiliale = Integer.parseInt(request.getParameter("situation_familiale"));

        // Type visa
        int typeVisa = Integer.parseInt(request.getParameter("id_type_visa"));

        // Catégorie visa
        int categorieVisa = Integer.parseInt(request.getParameter("categorie_visa"));

        // Date demande
        Date dateDemande = null;
        String dateDemandeStr = request.getParameter("date_demande");
        if (dateDemandeStr != null && !dateDemandeStr.isEmpty()) {
            dateDemande = Date.valueOf(dateDemandeStr);
        }

        // Documents (multiple)
        String[] documentsStr = request.getParameterValues("documents");
        List<Integer> documents = new ArrayList<>();
        if (documentsStr != null) {
            for (String doc : documentsStr) {
                documents.add(Integer.parseInt(doc));
            }
        }        // ================= APPEL SERVICE =================
        DemandeSaveResult result = service.saveDemande(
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
                typeVisa,
                categorieVisa,
                dateDemande,
                documents);

        // ================= TRAITEMENT RÉSULTAT =================
        if (result.isSuccess()) {
            model.addAttribute("successMessage", result.getSuccessMessage());
            return "redirect:/accueil?success=true";
        } else {
            model.addAttribute("errors", result.getErrors());
            model.addAttribute("documents", service.getDocumentTypesVisaTransfomable());
            model.addAttribute("nationalites", service.getNationalites());
            model.addAttribute("situationsFamiliales", service.getSituationsFamiliales());
            model.addAttribute("categories", service.getCategories());
            return "accueil";
        }
    }
}
