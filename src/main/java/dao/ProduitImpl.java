package dao;

import java.util.ArrayList;
import java.util.List;


public class ProduitImpl implements ProduitDAO {

    private final List<Produit> produits = new ArrayList<>();

    public void init() {
        System.out.println(">>> Spring IoC fonctionne correctement — init() appelé !");
        addProduit(new Produit("PC 1", "Dell", 7000.0));
        addProduit(new Produit("PC 2", "Hp", 6000.0));
        addProduit(new Produit("PC 3", "ThinkPad", 4000.0));
    }

    @Override
    public void addProduit(Produit p) {
        p.setIdProduit((long) (produits.size() + 1));
        produits.add(p);
    }

    @Override
    public void deleteProduit(Long id) {
        Produit cible = getProduitById(id);
        if (cible != null) {
            produits.remove(cible);
        }
    }

    @Override
    public Produit getProduitById(Long id) {
        for (Produit p : produits) {
            if (p.getIdProduit().equals(id)) {
                return p;
            }
        }
        return null;
    }

    @Override
    public List<Produit> getAllProduits() {
        return produits;
    }

    @Override
    public void updateProduit(Produit updated) {
        for (Produit p : produits) {
            if (p.getIdProduit().equals(updated.getIdProduit())) {
                p.setNom(updated.getNom());
                p.setDescription(updated.getDescription());
                p.setPrix(updated.getPrix());
                break;
            }
        }
    }
}
