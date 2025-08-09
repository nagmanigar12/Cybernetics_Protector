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

public class Reply extends HttpServlet {

    static Connection conn = null;
    Statement st = null;
    PreparedStatement pst = null;
    ResultSet rs = null;
    String course = null;
    String sem = null;
    String branch = null;
    String center = null;
    String p1 = null;
    String p2 = null;
    String p3 = null;
    String p4 = null;
    String p5 = null;
    String d1 = null;
    String d2 = null;
    String d3 = null;
    String d4 = null;
    String d5 = null;


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(true);
        course = request.getParameter("txtid");
        sem = request.getParameter("txtcname");
        branch = request.getParameter("txtfee");



        if (course != null) {
            try {
                conn = connection.Connect.makeCon();
                String query = "Insert into reply(id,comment,by1,date)values(?,?,?,now())";
                System.out.println("cccccccc" + query);
                pst = conn.prepareStatement(query);
                pst.setString(1, course);
                pst.setString(2, sem);
                pst.setString(3, branch);







                int j = 0;
                j = pst.executeUpdate();
                if (j > 0) {
                    session.setAttribute("MSG", "New Reply is Created !!");
                    response.sendRedirect("FaqList.jsp");
                } else {
                    session.setAttribute("MSG", "New Comment is Not Created !");
                    response.sendRedirect("FaqList.jsp");
                }
            } catch (Exception e) {
                e.printStackTrace();
            }

        }

    }
}
