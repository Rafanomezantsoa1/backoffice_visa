package com.visa.visa.controller;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.visa.visa.entities.Demande;
import com.visa.visa.service.ListeDemandesService;
import com.visa.visa.service.QrService;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;

@Controller
@RequestMapping("/demandes")
public class ListeDemandesController {

    @Autowired
    private ListeDemandesService service;

    @Autowired
    private QrService qrService;
    
    @GetMapping("/liste")
    public String listeDemandes(@RequestParam(value = "filtre", required = false) String filtre, Model model) {
        List<Demande> demandes;
        
        if (filtre != null && !filtre.isEmpty()) {
            try {
                int statutId = Integer.parseInt(filtre);
                demandes = service.getDemandesParStatut(statutId);
            } catch (NumberFormatException e) {
                demandes = service.getAllDemandes();
            }
        } else {
            // Pas de filtre: afficher TOUS les demandes avec statut 1 ou 2
            List<Demande> toutes = service.getAllDemandes();
            demandes = new ArrayList<>();
            for (Demande d : toutes) {
                if (d.getStatut() != null && (d.getStatut().getId() == 1 || d.getStatut().getId() == 2)) {
                    demandes.add(d);
                }
            }
        }
        
        model.addAttribute("demandes", demandes);
        model.addAttribute("total", demandes.size());
        return "liste-demandes";
    }@GetMapping("/detail/{id}") 
    public String detailDemande(@PathVariable int id, Model model) {
        Demande demande = service.getDemandeById(id);
        if (demande == null) {
            return "redirect:/demandes/liste?error=notfound";
        }
        model.addAttribute("demande", demande);
        model.addAttribute("documentsFournis", service.getDocumentsFournisDetailsByDemande(id));
        return "detail-demande";
    }

    @GetMapping("/modifier/{id}")
    public String modifierForm(@PathVariable int id, Model model) {
        Demande demande = service.getDemandeById(id);
        if (demande == null) {
            return "redirect:/demandes/liste?error=notfound";
        }
        model.addAttribute("demande", demande);
        model.addAttribute("documents", service.getDocumentsByTypeVisa(demande.getTypeVisa().getId()));
        model.addAttribute("documentsFournis", service.getDocumentsFournisByDemande(id));
        model.addAttribute("nationalites", service.getNationalites());
        model.addAttribute("situationsFamiliales", service.getSituationsFamiliales());
        model.addAttribute("categories", service.getCategories());
        return "modifier-demande";
    }    @GetMapping("/valider/{id}")
    public String validerForm(@PathVariable int id, Model model) {
        Demande demande = service.getDemandeById(id);
        if (demande == null) {
            return "redirect:/demandes/liste?error=notfound";
        }
        model.addAttribute("demande", demande);
        return "valider-demande";
    }

    @PostMapping("/valider/{id}")
    public String validerDemande(@PathVariable int id, 
            String dateDelivrance, 
            String dateExpiration,
            Model model) {
        if (dateDelivrance == null || dateDelivrance.isEmpty() || 
            dateExpiration == null || dateExpiration.isEmpty()) {
            model.addAttribute("error", "Les deux dates sont obligatoires!");
            Demande demande = service.getDemandeById(id);
            model.addAttribute("demande", demande);
            return "valider-demande";
        }

        String result = service.validerDemande(id, dateDelivrance, dateExpiration);
        
        if ("SUCCESS".equals(result)) {
            return "redirect:/demandes/liste?success=validated";
        } else {
            model.addAttribute("error", "❌ Erreur: " + result);
            Demande demande = service.getDemandeById(id);
            model.addAttribute("demande", demande);
            return "valider-demande";
        }
    }

    @PostMapping("/modifier/{id}")
    public String modifierDemande(@PathVariable int id, 
            String nom, 
            String prenom,
            String telephone,
            String email,
            String adresseMada,
            jakarta.servlet.http.HttpServletRequest request,
            Model model) {
          // Récupérer les documents sélectionnés
        String[] documentsStr = request.getParameterValues("documents");
        List<Integer> documents = new ArrayList<>();
        if (documentsStr != null) {
            for (String doc : documentsStr) {
                documents.add(Integer.valueOf(doc));
            }
        }
        
        boolean success = service.modifierDemande(id, nom, prenom, telephone, email, adresseMada, documents);
        
        if (success) {
            return "redirect:/demandes/liste?success=modified";
        } else {
            model.addAttribute("error", "Erreur lors de la modification");
            Demande demande = service.getDemandeById(id);
            model.addAttribute("demande", demande);
            model.addAttribute("documents", service.getAllDocuments());
            model.addAttribute("documentsFournis", service.getDocumentsFournisByDemande(id));
            return "modifier-demande";
        }
    }

    @GetMapping("/qr/{id}")
    public ResponseEntity<byte[]> getQr(@PathVariable int id, HttpServletRequest request) {
        Demande demande = service.getDemandeById(id);
        if (demande == null) {
            return ResponseEntity.notFound().build();
        }

        String scheme = request.getScheme();
        String host = request.getServerName();
        int port = request.getServerPort();
        String base = scheme + "://" + host + ( (port==80||port==443) ? "" : ":"+port );
        String link = base + "/demandes/detail/" + demande.getId();

        try {
            byte[] png = qrService.generateQrPng(link, 300);
            return ResponseEntity.ok()
                    .header(HttpHeaders.CONTENT_DISPOSITION, "inline; filename=demande-" + id + "-qr.png")
                    .contentType(MediaType.IMAGE_PNG)
                    .body(png);
        } catch (Exception e) {
            return ResponseEntity.status(500).build();
        }
    }
}
