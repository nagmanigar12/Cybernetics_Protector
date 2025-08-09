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
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import javax.servlet.ServletConfig;

public class ZipFile extends HttpServlet {

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    String fname = null;
    String description = null;
    //upload image variable
    String fileName = null;
    String filePath = null;
    String fullImagepath = null;
    int i = 0;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        //String size1 = request.getParameter("txtsiz");

        HttpSession session = request.getSession(true);
        PrintWriter out = response.getWriter();
        // String userid = (String) session.getAttribute("Agent");
        response.setContentType("text/html");
        ServletConfig config = getServletConfig();
        String context = config.getServletContext().getRealPath("/");
        filePath = context + "ZippedFile";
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


                        if (item.getFieldName().equalsIgnoreCase("txtfname")) {
                            fname = item.getString();
                        }
                        if (item.getFieldName().equalsIgnoreCase("txtdescription")) {
                            description = item.getString();
                        }

                    } else {
                        fullfilename = fname + "_" + timestamp;
                        if (item.getFieldName().equalsIgnoreCase("txtfile")) {
                            String filename = item.getName();
                            if (!filename.equalsIgnoreCase("")) {
                                fileName = filename.substring(filename.lastIndexOf("."), filename.length());
                                filePath = filePath + File.separator + fullfilename + fileName;
                                fullImagepath = fullfilename + fileName;
                                File file3 = new File(filePath);
                                try {
                                    item.write(file3);
                                    // status = true;

                                    try {
                                        String inputFileName = fileName;
                                        System.out.println("inputFileName : " + inputFileName);
                                        // String outputfile = fullfilename;
                                        String zipFileName = fullfilename + ".zip";

                                        //Create input and output streams
                                        FileInputStream inStream = new FileInputStream(inputFileName);
                                        ZipOutputStream outStream = new ZipOutputStream(new FileOutputStream(zipFileName));

                                        // Add a zip entry to the output stream
                                        outStream.putNextEntry(new ZipEntry(inputFileName));

                                        byte[] buffer = new byte[1024];
                                        int bytesRead;

                                        //Each chunk of data read from the input stream
                                        //is written to the output stream
                                        while ((bytesRead = inStream.read(buffer)) > 0) {
                                            outStream.write(buffer, 0, bytesRead);
                                        }

                                        //Close zip entry and file streams
                                        outStream.closeEntry();
                                        outStream.close();
                                        inStream.close();
                                        status = true;


                                    } catch (IOException ex) {
                                        ex.printStackTrace();
                                        status = false;
                                    }

                                } catch (Exception e1) {
                                    e1.printStackTrace();
                                    status = false;
                                }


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
                String sqlquery = "insert into store_archive(filename,description,filepath,date) values(?,?,?,now())";
                pst = con2.prepareStatement(sqlquery);
                pst.setString(1, fname);
                pst.setString(2, description);
                pst.setString(3, fullImagepath);
                i = pst.executeUpdate();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        //success or failure message
        if (i > 0) {

            session.setAttribute("MSG", "Your File has been successfully zipped. !!");
            response.sendRedirect("ChFileZiped.jsp");

        } else {
            session.setAttribute("MSG", "Your file has not been zipped.. !!");
            response.sendRedirect("ChFileZiped.jsp");
        }
    }
}













///*
// * To change this template, choose Tools | Templates
// * and open the template in the editor.
// */
//package org;
//
//import java.io.IOException;
//import java.io.PrintWriter;
//import javax.servlet.ServletException;
//import javax.servlet.http.HttpServlet;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.http.HttpServletResponse;
//import javax.servlet.http.HttpSession;
//import java.util.*;
//import java.io.*;
//import org.apache.commons.fileupload.*;
//import org.apache.commons.fileupload.servlet.*;
//import org.apache.commons.fileupload.disk.DiskFileItemFactory;
//import java.sql.Connection;
//import java.sql.PreparedStatement;
//import java.sql.ResultSet;
//import java.util.zip.ZipEntry;
//import java.util.zip.ZipOutputStream;
//import javax.servlet.ServletConfig;
//
//public class ZipFile extends HttpServlet {
//
//    Connection con = null;
//    PreparedStatement ps = null;
//    ResultSet rs = null;
//    String fname = null;
//    String description = null;
//    //upload image variable
//    String fileName = null;
//    String filePath = null;
//    String fullImagepath = null;
//    int i = 0;
//
//    @Override
//    protected void doPost(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//        //String size1 = request.getParameter("txtsiz");
//
//        HttpSession session = request.getSession(true);
//        PrintWriter out = response.getWriter();
//        // String userid = (String) session.getAttribute("Agent");
//        response.setContentType("text/html");
//        ServletConfig config = getServletConfig();
//        String context = config.getServletContext().getRealPath("/");
//        filePath = context + "ZippedFile";
//        boolean status = false;
//        String fullfilename = null;
//        java.util.Date d = new java.util.Date();
//        long timestamp = d.getTime();
//
//        String currentdir = System.getProperty("user.dir");
//        String projectPath = currentdir + "\\web\\ZippedFile\\";
//        System.out.println("projectPath : "+projectPath);
//
//        fname = request.getParameter("txtfname");
//        description = request.getParameter("txtfname");
//        fileName = request.getParameter("txtfile");
//
//        try {
//            String inputFileName = fileName;
//            System.out.println("inputFileName : " + inputFileName);
//            // String outputfile = fullfilename;
//            String zipFileName = projectPath + fname + timestamp + ".zip";
//
//            //Create input and output streams
//            FileInputStream inStream = new FileInputStream(inputFileName);
//            ZipOutputStream outStream = new ZipOutputStream(new FileOutputStream(zipFileName));
//
//            // Add a zip entry to the output stream
//            outStream.putNextEntry(new ZipEntry(inputFileName));
//
//            byte[] buffer = new byte[1024];
//            int bytesRead;
//
//            //Each chunk of data read from the input stream
//            //is written to the output stream
//            while ((bytesRead = inStream.read(buffer)) > 0) {
//                outStream.write(buffer, 0, bytesRead);
//            }
//
//            //Close zip entry and file streams
//            outStream.closeEntry();
//            outStream.close();
//            inStream.close();
//            status = true;
//
//
//        } catch (IOException ex) {
//            ex.printStackTrace();
//            status = false;
//        }
//        if (status == true) {
//            try {
//                Connection con2 = connection.Connect.makeCon();
//                PreparedStatement pst = null;
//                String sqlquery = "insert into store_archive(filename,description,filepath,date) values(?,?,?,now())";
//                pst = con2.prepareStatement(sqlquery);
//                pst.setString(1, fname);
//                pst.setString(2, description);
//                pst.setString(3, fullImagepath);
//                i = pst.executeUpdate();
//            } catch (Exception e) {
//                e.printStackTrace();
//            }
//        }
//
//        //success or failure message
//        if (i > 0) {
//
//            session.setAttribute("MSG", "Your File has been successfully zipped. !!");
//            response.sendRedirect("ChFileZiped.jsp");
//
//        } else {
//            session.setAttribute("MSG", "Your file has not been zipped.. !!");
//            response.sendRedirect("ChFileZiped.jsp");
//        }
//
//
//    }
//}
