package wishcraft.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import wish.dbutils.DBConnection;
import wishcraft.beans.Contact;
import wishcraft.beans.FeedBack;
import wishcraft.beans.UserDetails;

public class CommonDao {

	//view all feedbacks method
	
	public ArrayList<FeedBack> allFeedBacks()
	
	{
		
		Connection con=DBConnection.openConnection();
		PreparedStatement ps=null;
		ResultSet rs=null;
		ArrayList<FeedBack>feedbackList=new ArrayList<>();
		
//		String selectQuery="select f.name,f.rating,f.remarks,f.date,u.profile_pic from feedback f,user_details u where f.email=u.email order by f.date desc limit 6";
		String selectQuery="select f.name,f.rating,f.remarks,f.date,u.profile_pic from feedback f,user_details u order by f.date desc limit 6";
		
		try {
			ps=con.prepareStatement(selectQuery);
			rs=ps.executeQuery();
			while (rs.next())
			{
				String name=rs.getString("name");
				String rating=rs.getString("rating");
				String remarks=rs.getString("remarks");
				String pic_name=rs.getString("profile_pic");
				
				//userdetails object to set pic
				UserDetails user=new UserDetails();
				user.setProfile_pic(pic_name);
				
				//feedback bean bject to set feedback details along with pic
				FeedBack feedback=new FeedBack();
				feedback.setName(name);
				feedback.setRating(rating);
				feedback.setRemarks(remarks);
				feedback.setUser(user);
				
				// adding  feedback object into ArrayList
				feedbackList.add(feedback);
				
			}
		}catch(SQLException se) {
			se.printStackTrace();
			
			
		}
		
		return feedbackList;
	}
	
	
	public int addContact(Contact c) {
		
		int status=0;
		
		
		
		
		//create connection with database
		Connection con=DBConnection.openConnection();
		
		String insertQuery="insert into contact(name, email, phone, question, date) values(?,?,?,?,?)";
		
		PreparedStatement ps=null; // responsible to communicate with database tables
		
		try {
			
			ps=con.prepareStatement(insertQuery);
			// it passes the query into mysql and compiler complie the query
			// and ps hold the address of complied query 
			
			//code for inserting data into the table
			ps.setString(1,c.getName());
			ps.setString(2,c.getEmail());
			ps.setString(3,c.getPhone());
			ps.setString(4,c.getQuestion());
			ps.setDate(5,c.getDate());
			
			System.out.println(ps);// for  sql testing only
			
		// method calling for executing the query 
			
			status=ps.executeUpdate();
			
			
		}
		
		catch(SQLException se) 
		{
			
		se.printStackTrace();	
			
		}
		
		return status;
	}

}