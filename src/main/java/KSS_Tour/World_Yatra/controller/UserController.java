package KSS_Tour.World_Yatra.controller;

import java.io.FileOutputStream;
import java.sql.ResultSet;

import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.commons.CommonsMultipartFile;
import org.springframework.web.servlet.ModelAndView;

import KSS_Tour.World_Yatra.modules.DBManager;
import KSS_Tour.World_Yatra.modules.EncryptionManager;
import KSS_Tour.World_Yatra.modules.Mailer;

@Controller
public class UserController {

	

	@RequestMapping("/User/welcome")
	public ModelAndView open_dashboard(HttpSession ses)
	{
		if(ses.getAttribute("userId")==null)
	        return new ModelAndView("redirect:/login");
		return new ModelAndView("User/welcome");
	}
	@RequestMapping("/User/Feedback")
	public ModelAndView open_feedback(HttpSession ses)
	{
		if(ses.getAttribute("userId")==null)
	        return new ModelAndView("redirect:/login");
		return new ModelAndView("User/Feedback");
	}
	@RequestMapping("/User/ResetPassword")
	public ModelAndView open_resetpass(HttpSession ses)
	{
		if(ses.getAttribute("userId")==null)
	        return new ModelAndView("redirect:/login");
		return new ModelAndView("User/ChangeUserPass");
	}
	@RequestMapping("/User/Complain")
	public ModelAndView open_complain(HttpSession ses)
	{
		if(ses.getAttribute("userId")==null)
	        return new ModelAndView("redirect:/login");
		return new ModelAndView("User/Complain");
	}
	//Explore Packages 
	@RequestMapping("/User/ExplorePackage")
    public ModelAndView viewAllpkg(HttpSession ses) {
		
        String Command = "SELECT * FROM tbl_addpkg ORDER BY add_on DESC";
        DBManager dm=new DBManager();
       ResultSet rs=dm.executeMySelect(Command);
       if(ses.getAttribute("userId")==null)
	        return new ModelAndView("redirect:/login");
        ModelAndView mv = new ModelAndView();
        mv.setViewName("User/ExplorePackage");
        mv.addObject("result", rs);
        return mv;
    }
	@RequestMapping("/User/WriteBlog")
	public ModelAndView open_blog_write(HttpSession ses)
	{
		if(ses.getAttribute("userId")==null)
	        return new ModelAndView("redirect:/login");
		return new ModelAndView("User/WriteBlog");
	}
	@RequestMapping(value="/User/saveBlog",method=RequestMethod.POST)
	public ModelAndView save_blog(@RequestParam String location,@RequestParam String traveldate,
			@RequestParam String title,@RequestParam String content,
			@RequestParam CommonsMultipartFile travel_pic,HttpSession ses)
	{
		
		String result="";
		try
		{
			//save file
			long fsize=travel_pic.getSize();
			if(fsize>0)
			{
				String file_name=travel_pic.getOriginalFilename();
				String ext=file_name.substring(file_name.lastIndexOf('.')).toUpperCase();
				if(ext.equals(".PNG") || ext.equals(".JPG") || ext.equals(".JPEG") ||ext.equals(".AVIF"))
				{
					String fpath=ses.getServletContext().getRealPath("/resources/travel_pics");
					FileOutputStream fos=new FileOutputStream(fpath+"/"+file_name);
					byte []fbyte=travel_pic.getBytes();
					fos.write(fbyte);
					fos.close();
					//db code 
					String uid=ses.getAttribute("userId").toString();
					String Command="insert into tbl_blog(userid,location,travel_date,title,content,photo_file) values('"+uid+"','"+location+"','"+traveldate+"','"+title+
							"','"+content+"','"+file_name+"')";
					DBManager dm=new DBManager();
					boolean b=dm.executeMyInsertUpdateOrDelete(Command);
					result=b==true?"Thanks for Giving valuable time to write a Blog,your Blog Saved Successfully":
						"Sorry! unable to save Your Blog";
					
				}
				else
				{
					result="Invalid file type.please choose in PNG,JPG,JPEG";
				}
			}
			else
			{
				result="please choose a picture/file";
			}
			
		}
		catch (Exception e) {
			System.out.println("Error: "+e.getMessage());
			result="Sorry! unable to submit your blog.";
		}
		ModelAndView mv=new ModelAndView();
		mv.setViewName("User/WriteBlog");
		mv.addObject("msg",result);
		return mv;
	}
	
	//write Feedback and save to Db
	
	@RequestMapping(value="/User/saveFeed", method=RequestMethod.POST)
	public ModelAndView open_savefeed(@RequestParam String subject,
			@RequestParam String feed_msg,HttpSession ses)
	{ String msg="";
	
	try
	{
		//read uid from session
		String uid=ses.getAttribute("userId").toString();
		DBManager dm=new DBManager();
		String command="insert into tbl_feedback(userid,title,f_msg) values('"+uid+"','"+subject+"','"+feed_msg+"')";
		boolean r=dm.executeMyInsertUpdateOrDelete(command);
		msg=r==true?"Your Feedback Submitted Successfully ,Thanks !":"Sorry ! unable to Saved Feedback";
	}catch(Exception e)
	{
		System.out.println("Error: "+e.getMessage());
	}
	ModelAndView mv=new ModelAndView();
	mv.setViewName("User/Feedback");
	mv.addObject("msg",msg);
		return mv;
	}
	
	//Write Complain and save to DB
	
	@RequestMapping(value="/User/saveComplain", method=RequestMethod.POST)
	public ModelAndView open_save_comp(@RequestParam String subject,
			@RequestParam String comp_msg,HttpSession ses)
	{ String msg="";
	
	try
	{
		//read uid from session
		String uid=ses.getAttribute("userId").toString();
		DBManager dm=new DBManager();
		String command="insert into rtbl_complain(userid,subject,comp_msg) values('"+uid+"','"+subject+"','"+comp_msg+"')";
		boolean r=dm.executeMyInsertUpdateOrDelete(command);
		msg=r==true?"Your Complain Submitted Successfully ,Thanks !":"Sorry ! unable to Saved Complain";
		if(r==true)
        {
        	String mail_msg="Hii "+uid+",Thanks for Your Feedback .Always be connect with us Happy Joiurney From:-WorldYatra.com";
        	Mailer m=new Mailer();
        	m.sendEmail(uid, "Thanks for Enquiry", mail_msg);
        }
	}catch(Exception e)
	{
		System.out.println("Error: "+e.getMessage());
	}
	ModelAndView mv=new ModelAndView();
	mv.setViewName("User/Complain");
	mv.addObject("res",msg);
		return mv;
	}
	//Change Password of the User
	@RequestMapping("/User/ResetPass")
	  public ModelAndView update_userpass(@RequestParam String crr_pass,
			  @RequestParam String n_pass,
			  @RequestParam String cnf_pass,
			  HttpSession ses)
	 
	  
	  {
		if(ses.getAttribute("userId")==null)
	        return new ModelAndView("redirect:/login");
		    String msg = "";
			String CommandText="";
		  if(n_pass.equals(cnf_pass)==true)
		  {
		  String uid=ses.getAttribute("userId").toString();
		  EncryptionManager em=new EncryptionManager();
		  String e_curpass=em.encryptMyData(crr_pass);
		  DBManager dm=new DBManager();
			
		  CommandText="Select *from tbl_login where userId='"+uid+"' and pass='"+e_curpass+"'";
		  ResultSet rs=null;
		 try
		 {
			 //validation current pass
			 
			 rs=dm.executeMySelect(CommandText);
			 if(rs.next()==true)
			 {
				 //updating password
				 String e_newpass=em.encryptMyData(n_pass);
				 CommandText="Update tbl_login set pass='"+e_newpass+"' where userId='"+uid+"'";
				 boolean res=dm.executeMyInsertUpdateOrDelete(CommandText);
				 msg=res==true?"Your Password is update successfully.":
					 "Sorry! unable to update your password.";
			 }
			 else
			 {
				 msg="Invalid current password. Please try again.";
			 }
		 }
		 catch(Exception e) {
			 System.out.println("Error: "+e.getMessage());
			 msg="Sorry! Due to some technical errors, we are unable to update your password.";
			
		 }
	  }
	  else
	  {
		  msg="New password and confirm password must be same.";
		  
	  }
	 
	  ModelAndView mv=new ModelAndView();
	  mv.setViewName("/User/ChangeUserPass");
	  mv.addObject("msg",msg);
	  return mv;
	  }

	@RequestMapping("/User/Booking")
	public ModelAndView open_booking(HttpSession ses)
	{
		if(ses.getAttribute("userId")==null)
	        return new ModelAndView("redirect:/login");
		return new ModelAndView("User/Booking");
	}
	@RequestMapping(value="/User/SubmitBooking", method=RequestMethod.POST)
	public ModelAndView open_save_book(@RequestParam String pkgId,
			@RequestParam String travel_date,
			@RequestParam String remark,@RequestParam String adult,HttpSession ses)
	{ String msg="";
	
	try
	{
		//read uid from session
		String uid=ses.getAttribute("userId").toString();
		DBManager dm=new DBManager();
		String command="insert into tbl_userbooking(pkg_id,userid,start_date,adults,remark) values('"+pkgId+"','"+uid+"','"+travel_date+"','"+adult+"','"+remark+"')";
		boolean r=dm.executeMyInsertUpdateOrDelete(command);
		msg=r==true?"Congratulation ! Your Package Booked Successfully,we will contact u Soon":"Sorry ! unable to Saved Booking";
	}catch(Exception e)
	{
		System.out.println("Error: "+e.getMessage());
	}
	ModelAndView mv=new ModelAndView();
	mv.setViewName("User/Booking");
	mv.addObject("res",msg);
		return mv;
	}
	//for logout
	@RequestMapping("User/logout")
    public ModelAndView open_logout(HttpSession ses) {
    	ses.removeAttribute("userId");
    	ses.invalidate();
        return new ModelAndView("redirect:/login");
    }
	
	
	

}
