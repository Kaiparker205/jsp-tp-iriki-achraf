<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String nomMagasin = "Informatique Shop";
    int prixArticle = 150;
    int quantite = 3;
    int fraisLivraison = 25;

    int totalArticles = prixArticle * quantite;
    int totalAPayer = totalArticles + fraisLivraison;
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Facture - <%= nomMagasin %></title>
</head>
<body>
    <h1><%= nomMagasin %></h1>
    <h2>Facture</h2>

    <ul>
        <li><strong>Prix d'un article :</strong> <%= prixArticle %> DH</li>
        <li><strong>Quantité achetée :</strong> <%= quantite %></li>
        <li><strong>Montant total des articles :</strong> <%= totalArticles %> DH</li>
        <li><strong>Frais de livraison :</strong> <%= fraisLivraison %> DH</li>
        <li><strong>Montant total à payer (livraison comprise) :</strong> <%= totalAPayer %> DH</li>
    </ul>
</body>
</html>
