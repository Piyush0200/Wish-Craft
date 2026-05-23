package demo.collection;

public class User {
	
	private String userid;
	private String userpass;
	private String name;
	private String phone;
	
	
	
	
	public User(String userid, String userpass, String name, String phone) {
		super();
		this.userid = userid;
		this.userpass = userpass;
		this.name = name;
		this.phone = phone;
	}
	public User() {
	
	}
	public String getUserid() {
		return userid;
	}
	public void setUserid(String userid) {
		this.userid = userid;
	}
	public String getUserpass() {
		return userpass;
	}
	public void setUserpass(String userpass) {
		this.userpass = userpass;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getPhone() {
		return phone;
	}
	public void setPhone(String phone) {
		this.phone = phone;
	}
	
	

}
