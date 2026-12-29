package servlets;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ttc")
public class CalculTTCServlet extends HttpServlet {

    @Override
    protected void doPost(
        HttpServletRequest request,
        HttpServletResponse response
    ) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String nom = request.getParameter("nom");
        double prixHT = Double.parseDouble(request.getParameter("prixHT"));
        double tva = Double.parseDouble(request.getParameter("tva"));

        double prixTTC = prixHT * (1 + tva / 100);

        PrintWriter out = response.getWriter();

        out.println("<h1>Résultat du calcul</h1>");
        out.println("<p>Produit : " + nom + "</p>");
        out.println("<p>Prix HT : " + prixHT + " DH</p>");
        out.println("<p>TVA : " + tva + " %</p>");
        out.println("<p><strong>Prix TTC : " + prixTTC + " DH</strong></p>");
        out.println("<a href='produit.html'>Retour</a>");
    }
}
