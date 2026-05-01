package com.visa.visa.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.visa.visa.entities.Duplicata;
import com.visa.visa.service.DuplicataService;

@Controller
@RequestMapping("/duplicatas")
public class DuplicataController {

    @Autowired
    private DuplicataService service;

    @GetMapping("/liste")
    public String listeDuplicatas(Model model) {
        List<Duplicata> duplicatas = service.getAllDuplicatas();
        model.addAttribute("duplicatas", duplicatas);
        model.addAttribute("total", duplicatas.size());
        return "liste-duplicatas";
    }


    @GetMapping("/creer")
    public String creerForm() {
        return "creer-duplicata";
    }    
    
    @PostMapping("/creer")
    public String creerDuplicata(String numeroPasseport, String cause, Model model) {
        if (numeroPasseport == null || numeroPasseport.trim().isEmpty()) {
            model.addAttribute("error", "Le numéro de passeport est requis");
            return "creer-duplicata";
        }

        if (cause == null || cause.trim().isEmpty()) {
            model.addAttribute("error", "La cause est requise");
            return "creer-duplicata";
        }

        String result = service.creerDuplicata(numeroPasseport, cause);

        if ("SUCCESS".equals(result)) {
            return "redirect:/duplicatas/liste?success=created";
        } else {
            String errorMessage = getErrorMessage(result);
            model.addAttribute("error", errorMessage);
            model.addAttribute("numeroPasseport", numeroPasseport);
            model.addAttribute("cause", cause);
            return "creer-duplicata";
        }
    }

    /**
     * Convertit les codes d'erreur en messages utilisateur lisibles
     */
    private String getErrorMessage(String errorCode) {
        return switch (errorCode) {
            case "PASSEPORT_NOT_FOUND" -> "❌ Le numéro de passeport n'existe pas dans le système. Veuillez vérifier le numéro.";
            case "VISA_NOT_FOUND" -> "❌ Aucun visa n'est associé à ce passeport. Veuillez d'abord créer une demande de visa.";
            case "VISA_DATE_MISSING" -> "❌ Les informations de date du visa sont manquantes. Impossible de créer le duplicata.";
            case "VISA_EXPIRATION_DATE_MISSING" -> "❌ La date d'expiration du visa est manquante. Impossible de créer le duplicata.";
            case "VISA_EXPIRED" -> "❌ Le visa a expiré. Vous ne pouvez pas créer un duplicata pour un visa expiré. Veuillez renouveler votre visa d'abord.";
            case "ERROR" -> "❌ Une erreur système s'est produite. Veuillez réessayer plus tard.";
            default -> "❌ Une erreur inconnue s'est produite lors de la création du duplicata.";
        };
    }

    @GetMapping("/detail/{id}")
    public String detailDuplicata(@PathVariable int id, Model model) {
        Duplicata duplicata = service.getDuplicataById(id);
        if (duplicata == null) {
            return "redirect:/duplicatas/liste?error=notfound";
        }
        model.addAttribute("duplicata", duplicata);
        return "detail-duplicata";
    }

    @GetMapping("/nouvelle_duplicata")
    public String Nouvelleduplicata(){
        return "nouvelle_duplicata";
    }
}
