package demo.collection;

import java.util.ArrayList;

public class WebPortal {
	ArrayList<User>userList;//declare golbal vriable instance variable
	
	
	public WebPortal()
	{
		
		userList=new ArrayList<>();
	}
	
	
	public void registration()
	
	{
			User u=new User("user1","1234","Anu","8967466798");
			User u1=new User("user2","1234","shiv","8967466798");
			User u2=new User("user3","1234","rishu","8967466798");
			userList.add(u);
			userList.add(u1);
			userList.add(u2);
			System.out.println("Registration done Successfully");
	}
	
	public void listUser()
	{
		System.out.println("---User details are as follows---");
		for(User usr:userList)
		{
			
			String name=usr.getName();
			System.out.println("user name is "+name);
			System.out.println("password is "+usr.getUserpass());
			System.out.println("phone Number is "+usr.getPhone());
			System.out.println("User Id is "+usr.getUserid());
		}
		
	}
	
	public void search(String uid) 
	{
		int flag=0;
		System.out.println("--search result--");
	
	for(User usr:userList)
	{
		
		String id =usr.getUserid();
		
		if(id.equalsIgnoreCase(uid))
		{
		String name=usr.getName();
		System.out.println("user name is "+name);
		System.out.println("password is "+usr.getUserpass());
		System.out.println("phone Number is "+usr.getPhone());
		System.out.println("User Id is "+usr.getUserid());
//		flag=1
		break;
		}
		if(flag==0)
			System.out.println("User Id doesnot exists");
		}
	}
//	}
	
public static void main(String[] args)
{
	WebPortal wp=new WebPortal();
	wp.registration();
	wp.listUser();
	wp.search("user1");
	
	
}
}
