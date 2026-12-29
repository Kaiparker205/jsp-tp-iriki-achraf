<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%!
    public String getResultat(int note) {
        return (note >= 10) ? "Admis" : "Non admis";
    }

    public int compterAdmis(int[] notes) {
        int nbAdmis = 0;
        for (int note : notes) {
            if (note >= 10) {
                nbAdmis++;
            }
        }
        return nbAdmis;
    }
%>
<%
    int[] notes = {15, 8, 12, 18, 6};
    int nbAdmis = compterAdmis(notes);
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Notes des étudiants</title>
</head>
<body>
    <h1>Notes des étudiants</h1>

    <ul>
        <% for (int note : notes) { %>
            <li>Note : <%= note %> — <%= getResultat(note) %></li>
        <% } %>
    </ul>

    <p><strong>Nombre total d'étudiants admis :</strong> <%= nbAdmis %></p>
</body>
</html>
