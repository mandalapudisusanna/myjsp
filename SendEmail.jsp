<%@ page import="jakarta.mail.*,jakarta.mail.internet.*,java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
   
    final String username = "mandalapudisusanna@gmail.com";
    final String password = "pczp jhxp rbvr hfax";
        String toEmail="susannamandalapudigmail.com";

    Properties props = new Properties();
    props.put("mail.smtp.auth", "true");
    props.put("mail.smtp.starttls.enable", "true");
    props.put("mail.smtp.host", "smtp.gmail.com");
    props.put("mail.smtp.port", "587");

   
    Session S= Session.getInstance(props, new jakarta.mail.Authenticator() {
        protected PasswordAuthentication getPasswordAuthentication() {
            return new PasswordAuthentication(username, password);
        }
    });

    try {
     
        Message message = new MimeMessage(S);
        message.setFrom(new InternetAddress(username));
        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse("receiver@gmail.com"));
        message.setSubject("Test Email from JSP");
        message.setText("Hello! This is a test email sent using JavaMail API in JSP.");

        Transport.send(message);

        out.println("<h3>Email sent successfully!</h3>");
    } catch (MessagingException e) {
        out.println("<h3>Error: " + e.getMessage() + "</h3>");
    }
%>
