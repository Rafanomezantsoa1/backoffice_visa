package com.visa.visa.controller;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.visa.visa.entities.Demande;
import com.visa.visa.service.ListeDemandesService;
import com.visa.visa.service.ScanService;

import jakarta.servlet.http.HttpServletRequest;

@Controller
public class ScanController {
    
    @Autowired
    private ScanService scanService;
    
    @Autowired
    private ListeDemandesService listeDemandesService;
      /**
     * Affiche le formulaire de scan pour une demande
     */
    @GetMapping("/demandes/scanner/{id}")
    public String afficherFormulaireScan(@PathVariable int id, Model model) {
        Demande demande = listeDemandesService.getDemandeById(id);
        if (demande == null) {
            return "redirect:/demandes/liste?error=notfound";
        }
        
        model.addAttribute("demande", demande);
        model.addAttribute("documents", listeDemandesService.getDocumentsRequis(id));
        return "scanner-demande";
    }
      /**
     * Traite l'upload des fichiers scannés
     */
    @PostMapping("/demandes/scanner/{id}")
    public String traiterScan(
            @PathVariable int id,
            @RequestParam(value = "files", required = false) List<MultipartFile> files,
            HttpServletRequest request,
            Model model) {
        
        System.out.println("🔍 [ScanController] POST /demandes/scanner/" + id);
        System.out.println("   Fichiers reçus: " + (files != null ? files.size() : 0));
        
        // Récupérer les IDs des documents
        String[] docIdsStr = request.getParameterValues("document_ids");
        List<Integer> documentIds = new ArrayList<>();
        if (docIdsStr != null) {
            System.out.println("   Document IDs reçus: " + docIdsStr.length);
            for (String docId : docIdsStr) {
                try {
                    documentIds.add(Integer.parseInt(docId));
                } catch (Exception e) {
                    // Ignorer les erreurs de parsing
                }
            }
        }
        
        // Vérifier qu'il y a des fichiers
        if (files == null || files.isEmpty()) {
            System.out.println("❌ Aucun fichier uploadé");
            model.addAttribute("error", "❌ Veuillez sélectionner au moins un fichier");
            Demande demande = listeDemandesService.getDemandeById(id);
            model.addAttribute("demande", demande);
            model.addAttribute("documents", listeDemandesService.getDocumentsRequis(id));
            return "scanner-demande";
        }
        
        System.out.println("✓ Appel ScanService.uploadScans()");
        String result = scanService.uploadScans(id, files, documentIds);
        System.out.println("   Résultat: " + result);
        
        if ("SUCCESS".equals(result)) {
            System.out.println("✓✓ Upload réussi - Redirection");
            return "redirect:/demandes/liste?success=scanned";
        } else {
            System.out.println("❌ Erreur: " + result);
            model.addAttribute("error", "❌ Erreur: " + result);
            Demande demande = listeDemandesService.getDemandeById(id);
            model.addAttribute("demande", demande);
            model.addAttribute("documents", listeDemandesService.getDocumentsRequis(id));
            return "scanner-demande";
        }
    }
}
