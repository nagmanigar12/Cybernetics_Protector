/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package connection;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.Statement;
import java.sql.ResultSet;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Owner
 */
public class Faq extends HttpServlet {

    static Connection conn = null;
    Statement st = null;
    PreparedStatement pst = null;
    ResultSet rs = null;
    String id = null;
    String name = null;
    String tip = null;
    String duration = null;
    String seat = null;
    String collagetype = null;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(true);
        id = request.getParameter("txthidden");
        name = request.getParameter("uname");
        tip = request.getParameter("txttip");



        if (id != null) {
            try {
                conn = connection.Connect.makeCon();
                String query = "Insert into faq(id,name,tip,date)values(?,?,?,now())";
                System.out.println("cccccccc" + query);
                pst = conn.prepareStatement(query);
                pst.setString(1, id);
                pst.setString(2, name);
                pst.setString(3, tip);



                int j = 0;
                j = pst.executeUpdate();
                if (j > 0) {

              connection.Auto_Gen_ID.updateAutoID("faq", id);
                    session.setAttribute("MSG", "New Tips is Registered !!");
                    response.sendRedirect("Faq.jsp");
                } else {
                    session.setAttribute("MSG", "New Tips Is Not Registered!!");
                    response.sendRedirect("Faq.jsp");
                }

            } catch (Exception e) {
                e.printStackTrace();
            }

        }

    }
}
