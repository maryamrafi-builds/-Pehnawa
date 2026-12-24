package com.pehnawa.mail;

import java.io.FileInputStream;
import java.util.Properties;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

public class EmailSender {

    public static void sendOrderConfirmation(
            String customerEmail,
            String customerName,
            String productName,
            String size,
            int quantity,
            double price,
            double total
    ) throws Exception {

        // Load Gmail credentials from a secure file outside the project
        Properties config = new Properties();

        try (FileInputStream input = new FileInputStream(
                "C:\\xampp\\tomcat\\conf\\pehnawa-mail.properties")) {
            config.load(input);
        }

        String username = config.getProperty("mail.username");
        String password = config.getProperty("mail.password");

        // Gmail SMTP settings
        Properties mailProperties = new Properties();

        mailProperties.put("mail.smtp.host", "smtp.gmail.com");
        mailProperties.put("mail.smtp.port", "587");
        mailProperties.put("mail.smtp.auth", "true");
        mailProperties.put("mail.smtp.starttls.enable", "true");
        mailProperties.put("mail.smtp.starttls.required", "true");
        mailProperties.put("mail.smtp.connectiontimeout", "10000");
        mailProperties.put("mail.smtp.timeout", "15000");
        mailProperties.put("mail.smtp.writetimeout", "15000");

        Session session = Session.getInstance(
            mailProperties,
            new Authenticator() {
                @Override
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(username, password);
                }
            }
        );

        // Create the confirmation email
        Message message = new MimeMessage(session);

        message.setFrom(new InternetAddress(username));
        message.setRecipients(
            Message.RecipientType.TO,
            InternetAddress.parse(customerEmail)
        );

        message.setSubject("Pehnawa - Order Confirmation");

        String emailText =
                "Dear " + customerName + ",\n\n"
                + "Thank you for shopping with Pehnawa!\n"
                + "Your order has been placed successfully.\n\n"
                + "ORDER DETAILS\n"
                + "----------------------------\n"
                + "Product: " + productName + "\n"
                + "Size: " + size + "\n"
                + "Quantity: " + quantity + "\n"
                + "Price: Rs. " + price + "\n"
                + "Total: Rs. " + total + "\n"
                + "----------------------------\n\n"
                + "We will contact you regarding your order.\n\n"
                + "Thank you for choosing Pehnawa!\n"
                + "Best Regards,\n"
                + "Pehnawa Team";

        message.setText(emailText);

        // Send the email
        Transport.send(message);
    }
}