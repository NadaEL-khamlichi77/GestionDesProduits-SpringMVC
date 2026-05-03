<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Produits | Spring MVC</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f0f2f5;
            color: #333;
            padding: 20px;
        }

        h1 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
            font-size: 1.8em;
            border-bottom: 3px solid #3498db;
            padding-bottom: 10px;
        }

        .container {
            max-width: 950px;
            margin: 0 auto;
        }

        .card {
            background: white;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }

        .card h3 {
            color: #3498db;
            margin-bottom: 14px;
            font-size: 1em;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .form-row {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
        }

        .form-row label {
            font-weight: 600;
            font-size: 0.9em;
            color: #555;
        }

        .form-row input[type="text"],
        .form-row input[type="number"] {
            padding: 8px 12px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 0.9em;
            flex: 1;
            min-width: 120px;
        }

        .form-row input:focus {
            outline: none;
            border-color: #3498db;
            box-shadow: 0 0 0 2px rgba(52,152,219,0.2);
        }

        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 0.9em;
            font-weight: 600;
            transition: background 0.2s;
        }

        .btn-primary   { background: #3498db; color: white; }
        .btn-primary:hover { background: #2980b9; }

        .btn-success   { background: #27ae60; color: white; }
        .btn-success:hover { background: #219a52; }

        .btn-warning   { background: #f39c12; color: white; }
        .btn-warning:hover { background: #e67e22; }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }

        thead tr { background: #2c3e50; color: white; }

        th, td {
            padding: 12px 16px;
            text-align: left;
            font-size: 0.9em;
        }

        tbody tr:nth-child(even) { background: #f8f9fa; }
        tbody tr:hover { background: #eaf4fb; }

        .link-delete { color: #e74c3c; text-decoration: none; font-weight: 600; }
        .link-delete:hover { text-decoration: underline; }

        .link-edit { color: #3498db; text-decoration: none; font-weight: 600; }
        .link-edit:hover { text-decoration: underline; }

        .badge-id {
            background: #ecf0f1;
            border-radius: 4px;
            padding: 2px 8px;
            font-size: 0.85em;
            color: #7f8c8d;
        }

        .prix { font-weight: 700; color: #27ae60; }

        .edit-mode { border: 2px solid #f39c12 !important; }
    </style>
</head>
<body>
<div class="container">

    <h1> Gestion des Produits | Spring MVC</h1>
    <div class="card">
        <h3> Recherche par ID</h3>
        <form action="searchProduct.aspx" method="post">
            <div class="form-row">
                <label>ID :</label>
                <input type="text" name="idProduit" value="${idProduit}" placeholder="Ex : 1" style="max-width:120px"/>
                <button type="submit" class="btn btn-primary">Afficher</button>
                <a href="index.aspx" class="btn btn-primary" style="text-decoration:none">Tous les produits</a>
            </div>
        </form>
    </div>

    <div class="card ${produitEdit != null ? 'edit-mode' : ''}">
        <h3>${produitEdit != null ? ' Modifier le produit' : ' Ajouter un produit'}</h3>
        <form action="${produitEdit != null ? 'updateProduit' : 'addProduct'}.aspx" method="post">

            <c:if test="${produitEdit != null}">
                <input type="hidden" name="idProduit" value="${produitEdit.idProduit}"/>
            </c:if>

            <div class="form-row">
                <label>Nom :</label>
                <input type="text" name="nom"
                       value="${produitEdit != null ? produitEdit.nom : ''}"
                       placeholder="Nom du produit" required/>

                <label>Description :</label>
                <input type="text" name="description"
                       value="${produitEdit != null ? produitEdit.description : ''}"
                       placeholder="Description"/>

                <label>Prix :</label>
                <input type="text" name="prix"
                       value="${produitEdit != null ? produitEdit.prix : ''}"
                       placeholder="Ex : 5000.0" style="max-width:120px"/>

                <button type="submit" class="btn ${produitEdit != null ? 'btn-warning' : 'btn-success'}">
                    ${produitEdit != null ? 'Mettre à jour' : 'Ajouter'}
                </button>

                <c:if test="${produitEdit != null}">
                    <a href="index.aspx" class="btn btn-primary" style="text-decoration:none">Annuler</a>
                </c:if>
            </div>
        </form>
    </div>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>NOM</th>
                <th>DESCRIPTION</th>
                <th>PRIX (DH)</th>
                <th colspan="2">Options</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${listeProduit}" var="o">
                <tr>
                    <td><span class="badge-id">${o.idProduit}</span></td>
                    <td>${o.nom}</td>
                    <td>${o.description}</td>
                    <td class="prix">${o.prix}</td>
                    <td>
                        <a class="link-delete"
                           href="deleteProduit.aspx?id=${o.idProduit}"
                           onclick="return confirm('Supprimer ce produit ?')">
                             Supprimer
                        </a>
                    </td>
                    <td>
                        <a class="link-edit" href="editProduit.aspx?id=${o.idProduit}">
                            ️ Modifier
                        </a>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty listeProduit}">
                <tr>
                    <td colspan="6" style="text-align:center; color:#999; padding:30px;">
                        Aucun produit trouvé.
                    </td>
                </tr>
            </c:if>
        </tbody>
    </table>

</div>
</body>
</html>
