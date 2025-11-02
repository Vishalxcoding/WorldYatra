package KSS_Tour.World_Yatra.controller;

import java.io.FileOutputStream;
import java.io.IOException;
import java.sql.ResultSet;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.commons.CommonsMultipartFile;
import org.springframework.web.servlet.ModelAndView;

import KSS_Tour.World_Yatra.modules.CodeGenerator;
import KSS_Tour.World_Yatra.modules.DBManager;
import KSS_Tour.World_Yatra.modules.EncryptionManager;
import KSS_Tour.World_Yatra.modules.Mailer;
import KSS_Tour.World_Yatra.modules.UserMaster;

@Controller
public class HomeController {

    @RequestMapping(value = "home")
    public ModelAndView open_home() {
    	String command="select *from tbl_events order by eventid desc";
    	DBManager dm=new DBManager();
    	ResultSet rs=dm.executeMySelect(command);
    	ModelAndView mv=new ModelAndView();
    	mv.setViewName("home");
    	mv.addObject("notify",rs);
        return mv;
    }

    @RequestMapping(value = "/About_US")
    public ModelAndView open_about() {
        return new ModelAndView("About_US");
    }
    @RequestMapping("/Developer")
    public ModelAndView open_developer() {
        return new ModelAndView("Developers");
    }

    @RequestMapping(value = "/Contact_US")
    public ModelAndView open_contact() {
        return new ModelAndView("Contact_US");
    }

    @RequestMapping(value = "/Packages")
    public ModelAndView open_packages() {
    	String Command = "SELECT * FROM tbl_addpkg ORDER BY add_on DESC";
        DBManager dm=new DBManager();
       ResultSet rs=dm.executeMySelect(Command);
       ModelAndView mv=new ModelAndView();
       mv.setViewName("Packages");
       mv.addObject("res",rs);

        return mv;
    }

    
    @RequestMapping(value = "/Register")
    public ModelAndView open_reg() {
        return new ModelAndView("Register");
    }

       // -------- Submit Enquiry with Registration --------
    @RequestMapping(value = "/submitEnquiry", method = RequestMethod.POST)
    public ModelAndView save_sub_enq(@ModelAttribute UserMaster um,
                                     @RequestParam("captcha") String Captchacode,
                                     HttpSession ses,
                                     @RequestParam CommonsMultipartFile userphoto,
                                     @RequestParam String Pass,
                                     @RequestParam String ConfPass) {

        String message = "";

        try {
            String c_code = ses.getAttribute("GeneratedCode").toString();

            if (c_code.equals(Captchacode)) {

                if (!Pass.equals(ConfPass)) {
                    message = "Password and confirm password must be same";
                } else {
                    long file_size = userphoto.getSize();

                    if (file_size > 0) {
                        CodeGenerator cg = new CodeGenerator();
                        String file_name = cg.generatecode() + "_" + userphoto.getOriginalFilename();
                        String ext = file_name.substring(file_name.lastIndexOf(".")).toUpperCase();

                        if (ext.equals(".JPG") || ext.equals(".PNG") || ext.equals(".JPEG")) {

                            String folder_path = ses.getServletContext().getRealPath("/resources/user_pics");
                            byte[] file_bytes = userphoto.getBytes();
                            FileOutputStream fos = new FileOutputStream(folder_path + "/" + file_name);
                            fos.write(file_bytes);
                            fos.close();

                            um.setPicFileName(file_name);

                            String CommandText = "INSERT INTO registration(name, emailid, gender, mobno, address, state, pin, frequency, location, picfilename) " +
                                    "VALUES ('" + um.getName() + "','" + um.getEmail() + "','" + um.getGender() + "','" +um.getMobno() + "','" + um.getAddress() + "','" +
                                    um.getState() + "','" + um.getPin() + "','" + um.getFrequency() + "','" + um.getLocation() + "','" + um.getPicFileName() + "')";
                            System.out.println("Insert Query: " + CommandText);

                            DBManager dm = new DBManager();
                            boolean result = dm.executeMyInsertUpdateOrDelete(CommandText);

                            if (result) {
                                EncryptionManager em = new EncryptionManager();
                                String epass = em.encryptMyData(Pass);
                                CommandText = "Insert into tbl_login values('" + um.getEmail() + "','" + epass + "','USER')";
                                result = dm.executeMyInsertUpdateOrDelete(CommandText);

                                
                                	if(result==true)
                                    {
                                		String mail_msg = "Dear " + um.getName() + ",\r\n"
                                		        + "\r\n"
                                		        + "Thank you for registering with Worldyatra.com!\r\n"
                                		        + "\r\n"
                                		        + "Your account has been created successfully, and you can now log in to explore our travel packages, manage your bookings, and enjoy a personalized experience.\r\n"
                                		        + "\r\n"
                                		        
                                		        + "We’re excited to have you on board!\r\n"
                                		        + "\r\n"
                                		        + "Warm regards,\r\n"
                                		        + "Team Worldyatra\r\n"
                                		        + "Email: support@worldyatra.com\r\n"
                                		        + "Website: www.worldyatra.com";

                                    	Mailer m=new Mailer();
                                    	m.sendEmail(um.getEmail(), "Registration Successful – Explore the World with Worldyatra.com", mail_msg);
                                    }
                                	
                                    message = "Thanks for joinning us.Your Registration is completed";
                            } else {
                                message = "Sorry ! unable to save your Data";
                            }
                        } else {
                            message = "Invalid file type. Please choose jpg,png,jpeg format";
                        }
                    } else {
                        message = "Please Choose photo";
                    }
                }
            } else {
                message = "Invalid Captcha Code. Please Write Correctly";
            }
        } catch (Exception e) {
            System.out.println("Error ! " + e.getMessage());
            message = "Due to technical issue we can't save your Data please try after some time ";
        }

        ModelAndView mv = new ModelAndView();
        mv.setViewName("Register");
        mv.addObject("msg", message);
        return mv;
    }
    

    // -------- Basic Enquiry --------
    @RequestMapping(value = "/submitEnq")
    public ModelAndView open_enq(@RequestParam String name,
                                 @RequestParam String mobno,
                                 @RequestParam String emailid,
                                 @RequestParam String query_msg) {

        String Command = "Insert into tbl_enq(name,mobno,emailid,query_msg) values('" + name + "','" + mobno + "','" + emailid + "','" + query_msg + "')";
        DBManager dm = new DBManager();
        boolean result = dm.executeMyInsertUpdateOrDelete(Command);

        String message = result ? "Thanks for your enquiry ,we will contact you soon." : "Sorry ! unable to save your enquiry";
        //send email alert
        if(result==true)
        {
        	String mail_msg="Hii "+name+",Thanks for Your enquiry .we will get back to you shortly.From:-WorldYatra.com";
        	Mailer m=new Mailer();
        	m.sendEmail(emailid, "Thanks for Enquiry", mail_msg);
        }
        //End Send email alert
        ModelAndView mv = new ModelAndView();
        mv.setViewName("home");
        mv.addObject("enquiryMsg", message);
        return mv;
    }

    // -------- Login Validation --------
    @RequestMapping(value = "/processlogin", method = RequestMethod.POST)
    public ModelAndView open_login_validation(@RequestParam String email,
                                              @RequestParam String password,
                                              @RequestParam String UserType,
                                              HttpSession session) {
        System.out.println("Login success. Redirecting userType: " + UserType);

        EncryptionManager em = new EncryptionManager();
        String epass = em.encryptMyData(password);

        String Command = "SELECT * FROM tbl_login WHERE userId='" + email + "' AND pass='" + epass + "'";
        DBManager dm = new DBManager();
        ResultSet rs = null;
        String message = "";

        try {
            rs = dm.executeMySelect(Command);

            if (rs.next()) {
                String ut = rs.getString("user_type").toUpperCase().trim();

                if (UserType.toUpperCase().trim().equals(ut)) {
                    if (ut.equals("ADMIN")) {
                        session.setAttribute("adminId", email);
                        return new ModelAndView("redirect:/Admin/Dashboard");
                    } else {
                        session.setAttribute("userId", email);
                        String nameQuery = "SELECT name FROM registration WHERE emailid='" + email + "'";
                        ResultSet rs2 = dm.executeMySelect(nameQuery);
                        if (rs2.next()) {
                            session.setAttribute("userName", rs2.getString("name"));
                        } else {
                            session.setAttribute("userName", "User");
                        }
                        return new ModelAndView("redirect:/User/welcome");
                    }
                } else {
                    message = "Invalid email or password."; // wrong user type
                }
            } else {
                message = "Invalid email or password."; // wrong credentials
            }
        
        } catch (Exception e) {
            System.out.println("Error: " + e.getMessage());
            message = "Sorry Due to some Technical Error we are unable to process your request. Please try again.";
        }

        ModelAndView mv = new ModelAndView();
        mv.setViewName("home"); // fallback to login page
        mv.addObject("loginMsg", message);
        return mv;
    }
    
    @RequestMapping("/Blogs")
    public ModelAndView viewAllBlogs() {
        String Command = "SELECT * FROM tbl_blog ORDER BY wrtten_on DESC";
        DBManager dm=new DBManager();
       ResultSet rs=dm.executeMySelect(Command);
        ModelAndView mv = new ModelAndView();
        mv.setViewName("/Blogs");
        mv.addObject("result", rs);
        return mv;
    }
    @RequestMapping("/login")
    public String showLoginModal(HttpServletRequest request) {
        request.setAttribute("loginMsg", "Please login to continue");
        return "home";  
    }

    
    @RequestMapping("/AddPkg")
    public ModelAndView addpkg() {
        String Command = "SELECT * FROM tbl_blog ORDER BY wrtten_on DESC";
        DBManager dm=new DBManager();
       ResultSet rs=dm.executeMySelect(Command);
        ModelAndView mv = new ModelAndView();
        mv.setViewName("/Blogs");
        mv.addObject("result", rs);
        return mv;
    }

}
