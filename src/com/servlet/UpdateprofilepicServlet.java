package com.servlet;

import com.Dbconnection.Dbconnection;
import com.dao.EmployeeDao;
import com.emp.Employee;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.UUID;

@MultipartConfig(
        fileSizeThreshold = 1024 * 1024, // 1MB
        maxFileSize = 5 * 1024 * 1024,   // 5MB
        maxRequestSize = 5 * 1024 * 1024 // 5MB
)
@WebServlet("/updateProfilePic")
public class UpdateprofilepicServlet extends HttpServlet {
    private static final String UPLOAD_DIR = "uploads";
    private static final String DEFAULT_PIC = "default-avatar.jpg";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/update-profile-pic.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Employee employee = (Employee) req.getSession().getAttribute("employee");
        if (employee == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        String message = "";
        boolean success = false;

        try {
            Part filePart = req.getPart("profilePic");
            String fileName = filePart.getSubmittedFileName();
            System.out.println("Upload attempt for email: " + employee.getEmail() + ", filename: " + fileName);
            if (fileName != null && !fileName.isEmpty()) {
                String contentType = filePart.getContentType();
                if (contentType != null && (contentType.startsWith("image/jpeg") || contentType.startsWith("image/png") || contentType.startsWith("image/gif"))) {
                    String extension = fileName.substring(fileName.lastIndexOf('.'));
                    String uniqueName = UUID.randomUUID().toString() + extension;
                    String filePath = uploadPath + File.separator + uniqueName;

                    filePart.write(filePath);
                    System.out.println("File saved to: " + filePath);

                    String sql = "UPDATE employees SET profile_pic = ? WHERE email = ?";
                    try (Connection conn = Dbconnection.getconnection();
                         PreparedStatement pstmt = conn.prepareStatement(sql)) {
                        pstmt.setString(1, uniqueName);
                        pstmt.setString(2, employee.getEmail());
                        int rows = pstmt.executeUpdate();
                        System.out.println("DB Update rows affected: " + rows + " for email: " + employee.getEmail());
                        if (rows > 0) {
                            // Fixed: Reload Employee from DB to confirm persistence
                            Employee reloadedEmp = EmployeeDao.validateEmployee(employee.getEmail(), employee.getPassword());
                            if (reloadedEmp != null && reloadedEmp.getProfilePic() != null && reloadedEmp.getProfilePic().equals(uniqueName)) {
                                System.out.println("Persistence confirmed: Reloaded pic = " + reloadedEmp.getProfilePic());
                                HttpSession session = req.getSession();
                                session.setAttribute("employee", reloadedEmp);  // Update session with fresh DB data
                                success = true;
                                message = "Profile picture updated successfully!";
                                resp.sendRedirect(req.getContextPath() + "/userPanel.jsp");  // Redirect to dashboard
                                return;
                            } else {
                                message = "DB updated but reload failed (check password/DAO).";
                                System.err.println("Reload failed for " + employee.getEmail() + ", reloaded pic: " + (reloadedEmp != null ? reloadedEmp.getProfilePic() : "null"));
                            }
                        } else {
                            message = "Failed to update database (no rows matched email: " + employee.getEmail() + "). Check DB.";
                            new File(filePath).delete();
                        }
                    }
                } else {
                    message = "Invalid file type. Only JPG, PNG, GIF allowed.";
                }
            } else {
                message = "No file selected.";
            }
        } catch (Exception e) {
            message = "Upload failed: " + e.getMessage();
            e.printStackTrace();
            System.err.println("Upload error for " + employee.getEmail() + ": " + e.getMessage());
        }

        req.getSession().setAttribute("uploadMessage", message);
        req.getSession().setAttribute("uploadSuccess", success);
        resp.sendRedirect(req.getContextPath() + "/update-profile-pic.jsp");
    }
}