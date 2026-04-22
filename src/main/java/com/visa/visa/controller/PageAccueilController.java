package com.visa.visa.controller;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.ResponseBody;

import com.visa.visa.entities.ContrainteDocumentTypeVisa;
import com.visa.visa.service.TraitementVisaTransfomableService;

@Controller
public class PageAccueilController {

    @Autowired
    private TraitementVisaTransfomableService service;    @GetMapping("/")
    public String showForm(Model model) {

        // récupérer tous les documents du type Transformable
        List<ContrainteDocumentTypeVisa> contraintes = service.getDocumentsTransformable();

        // extraire uniquement les documents du type
        List<?> documentsType = contraintes.stream()
                .map(c -> c.getDocument())
                .distinct()
                .collect(Collectors.toList());

        // envoyer à la JSP
        model.addAttribute("documentsType", documentsType);
        
        // NE PAS charger les documents par défaut - laisser le conteneur vide
        model.addAttribute("documentsCat", new ArrayList<>());
        return "accueil"; // ==> accueil.jsp
    }

    @GetMapping("/api/documents/categorie/{categorieId}")
    @ResponseBody
    public List<?> getDocumentsByCategorie(@PathVariable int categorieId) {
        return service.getDocumentsByCategorieVisa(categorieId);
    }

    @GetMapping("/api/documents/{typeId}/{categorieId}")
    @ResponseBody
    public List<?> getDocumentsByTypeAndCategorie(@PathVariable int typeId, @PathVariable int categorieId) {
        return service.getDocumentsByTypeAndCategorie(typeId, categorieId);
    }

    @GetMapping("/api/documents/type/{typeId}")
    @ResponseBody
    public List<?> getDocumentsByType(@PathVariable int typeId) {
        return service.getDocumentsByType(typeId);
    }


}