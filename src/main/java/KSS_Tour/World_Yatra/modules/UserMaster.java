package KSS_Tour.World_Yatra.modules;

public class UserMaster {
    private String name;
    private String email;
    private String gender;
    private String mobno;
    public String getMobno() {
		return mobno;
	}
	public void setMobno(String mobno) {
		this.mobno = mobno;
	}
	private String address;
    private String state;
    private String pin;
    private String frequency;
    private String location;
    private String picFileName;

    // Getters and setters
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }


    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getState() { return state; }
    public void setState(String state) { this.state = state; }

    public String getPin() { return pin; }
    public void setPin(String pin) { this.pin = pin; }

    public String getFrequency() { return frequency; }
    public void setFrequency(String frequency) { this.frequency = frequency; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public String getPicFileName() { return picFileName; }
    public void setPicFileName(String picFileName) { this.picFileName = picFileName; }
}
