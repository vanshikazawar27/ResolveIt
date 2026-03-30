package com.user;

import javax.mail.*;
import javax.mail.internet.*;
import java.util.Properties;

public class EmailService {
    
    // Developer placeholders. To send real emails, replace with your SMTP Server 
    // or Gmail App Password credentials (e.g. smtp.gmail.com, 587)
    private static final String SMTP_HOST = "smtp.ethereal.email";
    private static final String SMTP_PORT = "587";
    private static final String SMTP_USER = "your_ethereal_email@ethereal.email";
    private static final String SMTP_PASS = "your_ethereal_password";

    private static Session getSession() {
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", SMTP_HOST);
        props.put("mail.smtp.port", SMTP_PORT);

        return Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(SMTP_USER, SMTP_PASS);
            }
        });
    }

    public static void sendNewTicketConfirmation(String toEmail, String userName, String ticketSubject) {
        if (toEmail == null || toEmail.trim().isEmpty()) return;
        
        try {
            Message message = new MimeMessage(getSession());
            message.setFrom(new InternetAddress("support@resolveit.com", "ResolveIt Support"));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            message.setSubject("Ticket Received: " + ticketSubject);
            
            String htmlContent = "<div style='font-family: Arial, sans-serif; color: #333;'>"
                + "<h2>Hello " + userName + ",</h2>"
                + "<p>We have successfully received your complaint regarding <b>" + ticketSubject + "</b>.</p>"
                + "<p>Our team is reviewing it and will update the status shortly in your dashboard.</p>"
                + "<br/><p>Best Regards,<br/><b>ResolveIt Support Team</b></p>"
                + "</div>";
                
            message.setContent(htmlContent, "text/html; charset=utf-8");
            Transport.send(message);
            System.out.println("Email sent successfully to " + toEmail);
            
        } catch (Exception e) {
            // Graceful fallback to console logging if SMTP fails or credentials are placeholders
            System.err.println("SMTP Error (Mocking email instead): " + e.getMessage());
            System.out.println("\n====== MOCK EMAIL DISPATCH ======");
            System.out.println("To: " + toEmail);
            System.out.println("Subject: Ticket Received: " + ticketSubject);
            System.out.println("Body: Hello " + userName + ", we have received your ticket.");
            System.out.println("=================================\n");
        }
    }

    public static void sendStatusUpdate(String toEmail, String userName, String ticketSubject, String newStatus) {
        if (toEmail == null || toEmail.trim().isEmpty()) return;
        
        try {
            Message message = new MimeMessage(getSession());
            message.setFrom(new InternetAddress("support@resolveit.com", "ResolveIt Support"));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            message.setSubject("Ticket Update: " + ticketSubject);
            
            String htmlContent = "<div style='font-family: Arial, sans-serif; color: #333;'>"
                + "<h2>Hello " + userName + ",</h2>"
                + "<p>There is an update regarding your ticket: <b>" + ticketSubject + "</b>.</p>"
                + "<p>The status has been changed to: <strong style='color: #4f46e5;'>" + newStatus + "</strong>.</p>"
                + "<br/><p>Best Regards,<br/><b>ResolveIt Support Team</b></p>"
                + "</div>";
                
            message.setContent(htmlContent, "text/html; charset=utf-8");
            Transport.send(message);
            System.out.println("Email sent successfully to " + toEmail);
            
        } catch (Exception e) {
            // Graceful fallback to console logging
            System.err.println("SMTP Error (Mocking email instead): " + e.getMessage());
            System.out.println("\n====== MOCK EMAIL DISPATCH ======");
            System.out.println("To: " + toEmail);
            System.out.println("Subject: Ticket Update: " + ticketSubject);
            System.out.println("Body: " + userName + ", your ticket status is now: " + newStatus);
            System.out.println("=================================\n");
        }
    }
}
