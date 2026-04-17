package com.visa.visa.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class PageAccueilController {
    @GetMapping("/")
    public String afficherAccueil() {
        return "accueil";
    }
}
