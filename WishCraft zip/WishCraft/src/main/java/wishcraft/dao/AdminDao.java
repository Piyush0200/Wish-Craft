package wishcraft.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import wishcraft.beans.Contact;
import wishcraft.beans.FeedBack;
import wishcraft.beans.UserDetails;
import wish.dbutils.DBConnection;


public class AdminDao {

	//-----method one for Viewcontact-----
	// create an arraylist<contact>
	//fetch 1 row->create object->add arraylist->return arraylist

	public ArrayList<Contact> allContacts(){
		
		ArrayList<Contact>contactList=new ArrayList<Contact>();
		
		Connection con=DBConnection.openConnection();
		
		PreparedStatement ps=null;
		ResultSet rs=null;
		Contact contact=null;//class ka variable
		
		String selectQuery="select * from contact order by date desc";
		
		try {
			ps=con.prepareStatement(selectQuery);
			rs=ps.executeQuery();
			//id, name, email, phone, question, date
			while(rs.next())
			{
			String name=rs.getString("name");
			String email=rs.getString("email");
			String phone=rs.getString("phone");
			String question=rs.getString("question");
			Date date=rs.getDate("date");
			int id=rs.getInt("id");
			//create object of contact bean
			contact=new Contact(name, email, phone, question, date);
			
			contact.setId(id);
			//adding object into arraylist
			contactList.add(contact);
			
			}
			
			
		}
		catch(SQLException se) {
			se.printStackTrace();
		}
		// finally code here
		return contactList;
	}
		
		//method for viewFeedback
		public ArrayList<FeedBack> allFeedback(){
			
			ArrayList<FeedBack>feedbackList=new ArrayList<FeedBack>();
			
			Connection con=DBConnection.openConnection();
			
			PreparedStatement ps=null;
			ResultSet rs=null;
			FeedBack feedback=null;//class ka variable
			
			String selectQuery="select * from feedback order by date desc";
			
			try {
				ps=con.prepareStatement(selectQuery);
				rs=ps.executeQuery();
				//id, name, email, phone, question, date
				while(rs.next())
				{
				String name=rs.getString("name");
				String email=rs.getString("email");
				String rating=rs.getString("rating");
				String remarks=rs.getString("remarks");
				Date date=rs.getDate("date");
				int id=rs.getInt("id");
				//create object of contact bean
				feedback=new FeedBack(name, email, rating,remarks, date);
				
				feedback.setId(id);
				//adding object into arraylist
				feedbackList.add(feedback);
				
				}
				
				
			}
			catch(SQLException se) {
				se.printStackTrace();
			}
			// finally code here
			return feedbackList;
			
	}
		//method for viewFeedback
		public ArrayList<UserDetails> allUserDetails() {
		    ArrayList<UserDetails> userList = new ArrayList<UserDetails>();

		    Connection con = DBConnection.openConnection();
		    PreparedStatement ps = null;
		    ResultSet rs = null;

		    String selectQuery = "SELECT * FROM user_details";

		    try {
		        ps = con.prepareStatement(selectQuery);
		        rs = ps.executeQuery();

		        while (rs.next()) {
		            String email = rs.getString("email");
		            String password = rs.getString("password");
		            String name = rs.getString("name");
		            String phone = rs.getString("phone");
		            String city = rs.getString("city");
		            

		            
		            UserDetails user = new UserDetails(email, password, name, phone, city,null );

		            userList.add(user);
		        }
		    } catch (SQLException se) {
		        se.printStackTrace();
		    }

		    return userList;
		}
	//  method for delete
			public int deleteContact(String[] array) {
			    int status = 0;

			    Connection con = DBConnection.openConnection();
			    PreparedStatement ps = null;
			    String deleteQuery = "DELETE FROM contact WHERE id=?";

			    try {
			        ps = con.prepareStatement(deleteQuery);
			        con.setAutoCommit(false);

			        for (int i = 0; i < array.length; i++) {
			            int id = Integer.parseInt(array[i]);
			            ps.setInt(1, id);
			            ps.addBatch(); // it will add all the data into buffer
			        }

			        int[] rowsStatus = ps.executeBatch();
			        int flag = 0;

			        for (int i = 0; i < rowsStatus.length; i++) {
			            if (rowsStatus[i] < 0) {
			                flag = 1;
			                break;
			            }
			        }

			        if (flag == 0) {
			            status = 1;
			            con.setAutoCommit(true);
			        }

			    } catch (SQLException se) {
			        se.printStackTrace();
			    }

			    return status;
			}

			public int deleteFeedback(String[] array) {
				
			    int status = 0;

			    Connection con = DBConnection.openConnection();
			    PreparedStatement ps = null;
			    String deleteQuery = "DELETE FROM feedback WHERE id=?";

			    try {
			        ps = con.prepareStatement(deleteQuery);
			        con.setAutoCommit(false);

			        for (int i = 0; i < array.length; i++) {
			            int id = Integer.parseInt(array[i]);
			            ps.setInt(1, id);
			            ps.addBatch(); // it will add all the data into buffer
			        }

			        int[] rowsStatus = ps.executeBatch();
			        int flag = 0;

			        for (int i = 0; i < rowsStatus.length; i++) {
			            if (rowsStatus[i] < 0) {
			                flag = 1;
			                break;
			            }
			        }

			        if (flag == 0) {
			            status = 1;
			            con.setAutoCommit(true);
			        }

			    } catch (SQLException se) {
			        se.printStackTrace();
			    }

			    return status;
			}
}