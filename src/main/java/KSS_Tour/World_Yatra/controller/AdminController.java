package KSS_Tour.World_Yatra.controller;

import org.springframework.stereotype.Controller;

import javax.servlet.http.HttpSession;

import java.io.FileOutputStream;
import java.sql.ResultSet;


import KSS_Tour.World_Yatra.modules.DBManager;
import KSS_Tour.World_Yatra.modules.EncryptionManager;
import KSS_Tour.World_Yatra.modules.Mailer;

import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.commons.CommonsMultipartFile;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class AdminController {
	DBManager dm=new DBManager();
	String CommandText="";
	String msg="";

    // Admin Dashboard Pages
	    @RequestMapping("/Admin/Dashboard")
	    public ModelAndView open_dashboard(HttpSession ses) {
	    	if(ses.getAttribute("adminId")==null)
	        return new ModelAndView("redirect:/login");
	    	return new ModelAndView("Admin/Dashboar");
	    }

    @RequestMapping("Admin/changepass")
    public ModelAndView open_change_pass(HttpSession ses) {
    	if(ses.getAttribute("adminId")==null)
	        return new ModelAndView("redirect:/login");
    	
        return new ModelAndView("Admin/changepass");
    }
    @RequestMapping("Admin/AddPackage")
    public ModelAndView open_add_pkg(HttpSession ses) {
    	if(ses.getAttribute("adminId")==null)
	        return new ModelAndView("redirect:/login");
    	System.out.println("adminId: " + ses.getAttribute("adminId"));

        return new ModelAndView("Admin/AddPackage");
    }
    //Manage Booking By Admin
    @RequestMapping("Admin/ManageBookings")
    public ModelAndView open_manage_bookings(HttpSession ses) {
    	if(ses.getAttribute("adminId")==null)
	        return new ModelAndView("redirect:/login");
        return new ModelAndView("Admin/ManageBooking");
    }
    
    // Package Management by Admin
    @RequestMapping(value="Admin/savePackage",method=RequestMethod.POST)
	public ModelAndView save_pkg(@RequestParam String pkg_id,
			@RequestParam String pkg_loc,
			
			@RequestParam String pkg_date,
			@RequestParam String pkg_desc,
			@RequestParam String pkg_duration,
			@RequestParam CommonsMultipartFile pkg_pic,HttpSession ses)
	{
		String result="";
		try
		{
			//save file
			long fsize=pkg_pic.getSize();
			if(fsize>0)
			{
				String file_name=pkg_pic.getOriginalFilename();
				String ext=file_name.substring(file_name.lastIndexOf('.')).toUpperCase();
				if(ext.equals(".PNG") || ext.equals(".JPG") || ext.equals(".JPEG") ||ext.equals(".AVIF"))
				{
					String fpath=ses.getServletContext().getRealPath("/resources/pkg_pics");
					FileOutputStream fos=new FileOutputStream(fpath+"/"+file_name);
					byte []fbyte=pkg_pic.getBytes();
					fos.write(fbyte);
					fos.close();
					//db code 

					String Command="insert into tbl_Addpkg(pkg_id,destination,pkg_price,duration,pkg_desc,pkg_photo) values('"+pkg_id+"','"+pkg_loc+"','"+pkg_date+
							"','"+pkg_duration+"','"+pkg_desc+"','"+file_name+"')";
					DBManager dm=new DBManager();
					boolean b=dm.executeMyInsertUpdateOrDelete(Command);
					result=b==true?"Congratulation New Package Added Successfully !":
						"Sorry! unable to Add Package";
					
				}
				else
				{
					result="Invalid file type.please choose in PNG,JPG,JPEG,AVIF";
				}
			}
			else
			{
				result="please choose a picture/file";
			}
			
		}
		catch (Exception e) {
			System.out.println("Error: "+e.getMessage());
			result="Sorry! unable to Add Package.This is internal problem";
		}
		ModelAndView mv=new ModelAndView();
		mv.setViewName("Admin/AddPackage");
		mv.addObject("msg",result);
		return mv;
	}


    @RequestMapping("Admin/notification")
    public ModelAndView open_notifys(HttpSession ses) {
    	if(ses.getAttribute("adminId")==null)
	        return new ModelAndView("redirect:/login");
        return new ModelAndView("Admin/notification");
    }

    //Notification Manager
    
    @RequestMapping("Admin/saveEvent")
    public ModelAndView open_save_event(@RequestParam String event_msg)
    {
    	CommandText="insert into tbl_events(notification) values('"+event_msg+"')";
    	boolean res=dm.executeMyInsertUpdateOrDelete(CommandText);
        msg=res==true?"Notification message saved Successfully ":"Sorry !! Unable to saved notification";
    	ModelAndView mv=new ModelAndView();
    	mv.setViewName("Admin/notification");
    	mv.addObject("msg",msg);
    	return mv;
    	
    }
    
             //ChangePassword requestMapping
    @RequestMapping("Admin/updatePass")
    public ModelAndView open_update_pass(@RequestParam String cur_pass,@RequestParam String new_pass,
    		@RequestParam String conf_pass,
    		HttpSession ses) {
    	if(new_pass.equals(conf_pass)==true)
    	{
    		String aid=ses.getAttribute("adminid").toString();
    		EncryptionManager em=new EncryptionManager();
    		String e_curpass=em.encryptMyData(cur_pass);
    		CommandText="Select *from tbl_login where userId='"+aid+"' and pass='"+e_curpass+"'";
    		ResultSet rs=null;
    		try
    		{
    			//validating current pass 
    			rs=dm.executeMySelect(CommandText);
    			if(rs.next()==true)
    			{
    				//updating password
    				String e_newpass=em.encryptMyData(new_pass);
    				CommandText="Update tbl_login set pass='"+e_newpass+"' where userId='"+aid+"'";
    				boolean res=dm.executeMyInsertUpdateOrDelete(CommandText);
    				msg=res==true?"Your Password Updates Successfully":"Sorry ! unable to change password";
    			}
    			else
    			{
    				msg="Invalid current password .Please try again";
    			}
    		}
    		catch (Exception e) {
    			//Todo handle exception
    			System.out.println("Error: "+e.getMessage());
    			msg="Sorry ! due to technical error ,we are unable to update your password";
    		}
    		}
    	else
    	{
    		msg="New Password and Current Password Must be Same.";
    	}
    	ModelAndView mv=new ModelAndView();
    	mv.setViewName("Admin/changepass");
    	mv.addObject("msg",msg);
    	return mv;
    }
    
    //Manage User Enquiries...
    
    @RequestMapping("Admin/ManageEnquiry")
    public ModelAndView open_enq_pass(HttpSession ses) {
    	if(ses.getAttribute("adminId")==null)
	        return new ModelAndView("redirect:/login");
    	CommandText="Select *from tbl_enq order by enq_Id desc";
    	ResultSet rs=dm.executeMySelect(CommandText);
    	ModelAndView mv=new ModelAndView();
    	mv.setViewName("Admin/ManageEnquiry");
    	mv.addObject("result",rs);
    	return mv;
      
    }
    //Manage User Feedback
    @RequestMapping("Admin/ManageFeedback")
    public ModelAndView open_save_feed(HttpSession ses) {
    	if(ses.getAttribute("adminId")==null)
	        return new ModelAndView("redirect:/login");
        String CommandText = "SELECT f.fid, f.userid, f.title, f.f_msg, f.f_dt, r.name, r.picfilename FROM tbl_feedback f, registration r WHERE f.userid = r.emailid ORDER BY f.fid DESC";
        
        ResultSet rs = dm.executeMySelect(CommandText);


        ModelAndView mv = new ModelAndView();
        mv.setViewName("Admin/ManageFeedback");
        mv.addObject("result", rs);
        return mv;
    }
  //Manage User Complain....
    @RequestMapping("Admin/ManageComplain")
    public ModelAndView open_save_complain(HttpSession ses) {
    	if(ses.getAttribute("adminId")==null)
	        return new ModelAndView("redirect:/login");
        String CommandText = "SELECT c.c_id, c.userid, c.subject, c.comp_msg, c.c_dt, r.name, r.picfilename FROM rtbl_complain c, registration r WHERE c.userid = r.emailid ORDER BY c.c_id DESC";
        
        ResultSet rs = dm.executeMySelect(CommandText);


        ModelAndView mv = new ModelAndView();
        mv.setViewName("Admin/ManageComplain");
        mv.addObject("result", rs);
        return mv;
    }
    //Manage Costomer Profiles On Admin Dashboard
    @RequestMapping("Admin/costomerprofile")
    public ModelAndView open_save_reg(HttpSession ses) {
    	
        String CommandText = "SELECT *FROM registration ORDER BY registeredon DESC";
        
        ResultSet rs = dm.executeMySelect(CommandText);
        if(ses.getAttribute("adminId")==null)
	        return new ModelAndView("redirect:/login");


        ModelAndView mv = new ModelAndView();
        mv.setViewName("Admin/costomerprofile");
        mv.addObject("result",rs);
        return mv;
    }
    //open send mail 
    @RequestMapping("Admin/SendMail")
    public ModelAndView open_mail(HttpSession ses) {
    	if(ses.getAttribute("adminId")==null)
	        return new ModelAndView("redirect:/login");
        return new ModelAndView("Admin/SendMail");
    }
    
    @RequestMapping(value="Admin/SubmitMail",method = RequestMethod.POST)
    public ModelAndView submit_mail(
    		@RequestParam String Sendto,@RequestParam String Subject,@RequestParam String Message) {
    	Mailer m=new Mailer();
    	boolean r=m.sendEmail(Sendto, Subject, Message);
    	ModelAndView mv=new ModelAndView();
    	String msg=r==true?"Email Sent Successfully":"Unable to Sent mail";
    	mv.setViewName("Admin/SendMail");
        mv.addObject("msg",msg);
        return mv;
    }
    
    // For -Logout 
    @RequestMapping("Admin/logout")
    public ModelAndView open_logout(HttpSession ses) {
    	ses.removeAttribute("adminId");
    	ses.invalidate();
        return new ModelAndView("redirect:/login");
    }
    //Manage UserBookings
    @RequestMapping("Admin/SaveBookings")
    public ModelAndView open_save_booking(HttpSession ses) {
    	if(ses.getAttribute("adminId")==null)
	        return new ModelAndView("redirect:/login");
        String CommandText = "SELECT *FROM tbl_userbooking ORDER BY book_on DESC";
        
        ResultSet rs = dm.executeMySelect(CommandText);


        ModelAndView mv = new ModelAndView();
        mv.setViewName("Admin/SaveBookings");
        mv.addObject("result",rs);
        return mv;
    }

}
