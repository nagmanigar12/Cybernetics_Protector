/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package org;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Iterator;
import java.util.Vector;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author Kamal Kant
 */
public class ZipServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and
    <code>POST</code> methods.
     * @param request servlet request
     * @param response servlet response
     */
    protected void processRequest(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/zip");
        response.setHeader("Content-disposition", "attachment; filename=selectedCases.zip");

        try {

            ZipOutputStream zipOutputStream = new ZipOutputStream(response.getOutputStream());
            Vector<String> cases = findCases(request);
            String testpath = findPath(request);

            for (Iterator it = cases.iterator(); it.hasNext();) {
                File tcase = new File(testpath + it.next());

                addFilesToZip(tcase, File.separator, zipOutputStream);

            }
            zipOutputStream.flush();
            zipOutputStream.close();
        } catch (Exception e) {
        } finally {
        }
    }

    protected Vector<String> findCases(HttpServletRequest request)
            throws IOException {

        Vector<String> cases = (Vector<String>) request.getAttribute("tcases");

        return cases;
    }

    protected String findPath(HttpServletRequest request)
            throws IOException {

        String path = request.getParameter("path");

        return path;
    }

    private void addFilesToZip(File path, String pathInZip, ZipOutputStream zipOutputStream) {

        if (path.exists()) {
            File[] files = path.listFiles();
            for (int i = 0; i < files.length; i++) {
                if (files[i].isDirectory()) {
                    addFilesToZip(files[i], pathInZip + files[i].getName()
                            + File.separator, zipOutputStream);
                } else {
                    try {
                        FileInputStream in = new FileInputStream(files[i]);


                        zipOutputStream.putNextEntry(new ZipEntry(pathInZip
                                + files[i].getName()));

                        byte buf[] = new byte[2048];
                        int len;
                        while ((len = in.read(buf)) > 0) {
                            zipOutputStream.write(buf, 0, len);
                        }
                        zipOutputStream.closeEntry();
                        in.close();

                    } catch (IOException e) {
                    }
                }
            }
        }
    }

    /**
     * Handles the HTTP <code>GET</code> method.
     * @param request servlet request
     * @param response servlet response
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     * @param request servlet request
     * @param response servlet response
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     */
    public String getServletInfo() {
        return "Short description";
    }
}
