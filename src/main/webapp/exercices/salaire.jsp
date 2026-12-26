<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String nomEmploye = "Ahmed";
    int salaireBase = 5000;
    int prime = 800;
    int retenue = 300;

    int salaireBrut = salaireBase + prime;
    int salaireNet = salaireBrut - retenue;
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Fiche de salaire - <%= nomEmploye %></title>
</head>
<body>
    <h1>Fiche de salaire</h1>

    <ul>
        <li><strong>Nom de l'employé :</strong> <%= nomEmploye %></li>
        <li><strong>Salaire de base :</strong> <%= salaireBase %> DH</li>
        <li><strong>Prime :</strong> <%= prime %> DH</li>
        <li><strong>Retenue :</strong> <%= retenue %> DH</li>
        <li><strong>Salaire brut :</strong> <%= salaireBrut %> DH</li>
        <li><strong>Salaire net :</strong> <%= salaireNet %> DH</li>
    </ul>
</body>
</html>
