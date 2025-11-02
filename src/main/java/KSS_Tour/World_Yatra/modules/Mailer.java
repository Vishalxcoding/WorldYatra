package KSS_Tour.World_Yatra.modules;

import java.util.Properties;

import org.springframework.mail.MailSender;
import org.springframework.mail.SimpleMailMessage;

import org.springframework.mail.javamail.JavaMailSenderImpl;

public class Mailer {
	private String MyEmaiId;
	private String MyAppPassword;
	public Mailer()
	{
		MyEmaiId="vishaliitm0@gmail.com";
		MyAppPassword="pvrxahtxrhiktoxi";
	}
	public boolean sendEmail(String Sendto,String Subject,String Message)
	{
		boolean res;
		try
		{
			//step 1 Setting properties
		Properties p=new Properties();
		p.put("mail.smtp.host","smtp.gmail.com");
		p.put("mail.smtp.port", "465");
		p.put("mail.smtp.auth","true");
		
		p.put("mail.smtp.socketFactory.class","javax.net.ssl.SSLSocketFactory");
		//step 2 create object of java mail sender impl
		JavaMailSenderImpl ji=new JavaMailSenderImpl();
		ji.setUsername(MyEmaiId);
		ji.setPassword(MyAppPassword);
		ji.setJavaMailProperties(p);
		//step 3 : 
		MailSender ms=ji;
		//step 4 :Set message
		SimpleMailMessage sm=new SimpleMailMessage();
		sm.setTo(Sendto);
		sm.setSubject(Subject);
		sm.setText(Message);
		sm.setFrom(MyEmaiId);
		//step 5 : 
		ms.send(sm);
		res=true;
		
	}
		catch(Exception e)
		{ res=false;
		System.out.println("Error in Email Sending: "+e.getMessage());
			
		}
		return res;
	}
}
