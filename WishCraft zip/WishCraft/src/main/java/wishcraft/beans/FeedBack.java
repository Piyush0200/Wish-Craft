package wishcraft.beans;

import java.sql.Date;

public class FeedBack {
	
	private UserDetails user;//HAS-A-Relationship
	
	public UserDetails getUser() {
		return user;
	}

	public void setUser(UserDetails user) {
		this.user = user;
	}
	
	
	

	private int id; 
	
	private String name, email, rating, remarks;
	
	private Date date;

	public FeedBack() {
		super();
		// TODO Auto-generated constructor stub
	}

	public FeedBack(String name, String email, String rating, String remarks, Date date) {
		super();
		this.name = name;
		this.email = email;
		this.rating = rating;
		this.remarks = remarks;
		this.date = date;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getRating() {
		return rating;
	}

	public void setRating(String rating) {
		this.rating = rating;
	}

	public String getRemarks() {
		return remarks;
	}

	public void setRemarks(String remarks) {
		this.remarks = remarks;
	}

	public Date getDate() {
		return date;
	}

	public void setDate(Date date) {
		this.date = date;
	}




}