package KSS_Tour.World_Yatra.modules;

import java.awt.Color;
import java.awt.Font;
import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.IOException;
import java.io.OutputStream;

import javax.imageio.ImageIO;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class CaptchaGenerator
 */
public class CaptchaGenerator extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public CaptchaGenerator() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		
		//Step-1 get random charcter
		CodeGenerator cg=new CodeGenerator();
		String code=cg.generatecode();
		//step-2 store code in session to check later on 
		HttpSession ses=request.getSession();
		ses.setAttribute("GeneratedCode",code);
		//step-3 create a new blank image
		BufferedImage bi=new BufferedImage(140,35,BufferedImage.TYPE_INT_RGB);
		//step- 4 get pixels of that image in graphic form to perfrom updation 
		Graphics2D gr=bi.createGraphics();
		//step-5 setting a color to write something on image
		gr.setColor(Color.LIGHT_GRAY);
		//step-6 filling the bgc 
		gr.fillRect(0, 0, 140, 35);
		//step-7 Drawing border in image
		gr.setColor(Color.ORANGE);
		gr.drawRect(2, 1, 134,33);
		Font ft=new Font("cursive",Font.ITALIC, 20);
		gr.setFont(ft);
		gr.setColor(Color.BLACK);
		//step-8 setting color and writing captcha code in image
		gr.drawString(code, 28, 23);
		gr.dispose();
	
	
		//step-9 getting object of output stream 
		OutputStream ops = response.getOutputStream();
		ImageIO.write(bi, "jpg", ops);
		ops.close();
		
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
