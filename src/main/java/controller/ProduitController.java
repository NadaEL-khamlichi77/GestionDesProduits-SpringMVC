package controller;

import dao.Produit;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import services.ProduitMetier;

import java.util.ArrayList;
import java.util.List;

@Controller
public class ProduitController {

    @Autowired
    private ProduitMetier services;

    @RequestMapping(value = "/index.aspx")
    public String index(Model model) {
        model.addAttribute("listeProduit", services.getAllProduits());
        return "produits";
    }

    @RequestMapping(value = "/default.aspx")
    public String pageDefault() {
        return "redirect:/index.aspx";
    }

    @RequestMapping(value = "/searchProduct.aspx")
    public String searchProduct(Model model,
                                @RequestParam(value = "idProduit") Long id) {
        List<Produit> liste = new ArrayList<>();
        Produit p = services.getProduitById(id);
        if (p != null) liste.add(p);
        model.addAttribute("listeProduit", liste);
        model.addAttribute("idProduit", id);
        return "produits";
    }

    @RequestMapping(value = "/addProduct.aspx", method = RequestMethod.POST)
    public String addProduct(Model model, Produit p) {
        if (p.getNom() != null && !p.getNom().trim().isEmpty()) {
            services.addProduit(p);
        }
        model.addAttribute("listeProduit", services.getAllProduits());
        return "produits";
    }

    @RequestMapping(value = "/deleteProduit.aspx")
    public String supprimerProduit(Model model, @RequestParam Long id) {
        services.deleteProduit(id);
        model.addAttribute("listeProduit", services.getAllProduits());
        return "produits";
    }

    @RequestMapping(value = "/editProduit.aspx", method = RequestMethod.GET)
    public String editProduit(Model model, @RequestParam Long id) {
        Produit p = services.getProduitById(id);
        model.addAttribute("produitEdit", p);
        model.addAttribute("listeProduit", services.getAllProduits());
        return "produits";
    }

    @RequestMapping(value = "/updateProduit.aspx", method = RequestMethod.POST)
    public String updateProduitPost(Model model,
                                    @RequestParam Long idProduit,
                                    @RequestParam String nom,
                                    @RequestParam String description,
                                    @RequestParam Double prix) {
        Produit p = new Produit();
        p.setIdProduit(idProduit);
        p.setNom(nom);
        p.setDescription(description);
        p.setPrix(prix);
        services.updateProduit(p);
        model.addAttribute("listeProduit", services.getAllProduits());
        return "produits";
    }
}