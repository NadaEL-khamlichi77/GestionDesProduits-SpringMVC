package tests;

import dao.Produit;
import dao.ProduitImpl;
import org.junit.Before;
import org.junit.Test;

import java.util.List;

import static org.junit.Assert.*;

public class ProduitDAOTest {

    private ProduitImpl dao;

    @Before
    public void setUp() {
        dao = new ProduitImpl();
        dao.init();
    }

    @Test
    public void testGetAllProduits() {
        List<Produit> liste = dao.getAllProduits();
        assertNotNull("La liste ne doit pas être null", liste);
        assertEquals("7 produits attendus après init()", 7, liste.size());
    }

    @Test
    public void testAddProduit() {
        int avantAjout = dao.getAllProduits().size();
        dao.addProduit(new Produit("Laptop Test", "Description test", 1500.0));
        assertEquals("La liste doit avoir 1 produit de plus", avantAjout + 1, dao.getAllProduits().size());
    }

    @Test
    public void testGetProduitById() {
        Produit p = dao.getProduitById(1L);
        assertNotNull("Le produit avec id=1 doit exister", p);
        assertEquals("PC 1", p.getNom());
    }

    @Test
    public void testDeleteProduit() {
        int avant = dao.getAllProduits().size();
        dao.deleteProduit(1L);
        assertEquals("La liste doit avoir 1 produit en moins", avant - 1, dao.getAllProduits().size());
        assertNull("Le produit supprimé ne doit plus être trouvé", dao.getProduitById(1L));
    }

    @Test
    public void testUpdateProduit() {
        Produit updated = new Produit("PC Modifié", "Nouvelle description", 9999.0);
        updated.setIdProduit(1L);
        dao.updateProduit(updated);

        Produit result = dao.getProduitById(1L);
        assertNotNull(result);
        assertEquals("PC Modifié", result.getNom());
        assertEquals(Double.valueOf(9999.0), result.getPrix());
    }
}
