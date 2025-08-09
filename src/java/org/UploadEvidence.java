/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package org;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.util.*;
import java.io.*;
import org.apache.commons.fileupload.*;
import org.apache.commons.fileupload.servlet.*;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletConfig;

public class UploadEvidence extends HttpServlet {

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
   
    String date = null;
    String description = null;
    //upload image variable
    String fileName = null;
    String filePath = null;
    String fullImagepath = null;
    String userid=null;
    int i = 0;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        //String size1 = request.getParameter("txtsiz");

        HttpSession session = request.getSession(true);
        PrintWriter out = response.getWriter();
         userid = (String) session.getAttribute("Agent");
        response.setContentType("text/html");
        ServletConfig config = getServletConfig();
        String context = config.getServletContext().getRealPath("/");
        String filePath = context + "UploadedImage";
        boolean status = false;
        String fullfilename = null;
        java.util.Date d = new java.util.Date();
        long timestamp = d.getTime();
        try {
            File projectDir = new File("filePath");
            if (!projectDir.exists()) {
                projectDir.mkdirs();

            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        boolean isMultipart = ServletFileUpload.isMultipartContent(new ServletRequestContext(request));
        if (isMultipart) {
            FileItemFactory factory = new DiskFileItemFactory();
            ServletFileUpload upload = new ServletFileUpload(factory);
            try {
                List/*FileItem*/ items = upload.parseRequest(request);
                Iterator iter = items.iterator();
                while (iter.hasNext()) {
                    FileItem item = (FileItem) iter.next();
                    if (item.isFormField()) {

                        
                        if (item.getFieldName().equalsIgnoreCase("txtDate")) {
                            date = item.getString();
                        }
                        if (item.getFieldName().equalsIgnoreCase("txtdescription")) {
                            description = item.getString();
                        }

                    } else {
                        fullfilename = "Evidence" + "_" + timestamp;
                        if (item.getFieldName().equalsIgnoreCase("FileUpload")) {
                            String filename = item.getName();
                            if (!filename.equalsIgnoreCase("")) {
                                fileName = filename.substring(filename.lastIndexOf("."), filename.length());
                                filePath = filePath + File.separator + fullfilename + fileName;
                                fullImagepath = fullfilename + fileName;
                                File file3 = new File(filePath);
                                try {
                                    item.write(file3);
                                    status = true;
                                } catch (Exception e1) {
                                    e1.printStackTrace();
                                    status = false;
                                }
                            } else {
                                status = true;
                            }
                        }
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
                status = false;
            }
        }

        if (status == true) {
            try {
                Connection con2 = connection.Connect.makeCon();
                PreparedStatement pst = null;
                String sqlquery = "insert into uploadevidence(agent_id,date,description,filepath) (?,?,?,?)";
                pst = con2.prepareStatement(sqlquery);
                pst.setString(1, userid);
                pst.setString(2, date);
                pst.setString(3, description);
                pst.setString(4, fullImagepath);
                i = pst.executeUpdate();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        //success or failure message
        if (i > 0) {

            session.setAttribute("MSG", "Evidence has been successfully Encrypted and saved in databased. !!");
            response.sendRedirect("AgUploadEvidence.jsp");

        } else {
            session.setAttribute("MSG", "Evidence has not been Encrypted and saved in databased.. !!");
            response.sendRedirect("AgUploadEvidence.jsp");
        }
    }
}
