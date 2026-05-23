package demo.collection;

import java.util.ArrayList;

//import java.util.*;
public class ArrayListDemo {
	
public static void main(String[] args) 
{
	
	ArrayList<String>cityList=new ArrayList<>();
	
	
//	type safe ArrayList
//	<>generics
//	with the help of generics we make type safe collection
	
	cityList.add("Lucknow");
	cityList.add("Varanasi");
	cityList.add("Agra");
	
	System.out.println(cityList);
	
	System.out.println("----Individual element fetching----");
	
	int len=cityList.size();
	for(int i=0;i<len;i++)
	{
	 String cityName=	cityList.get(i);
	 System.out.println("City Name is "+ cityName);
	
	}

System.out.println("---second way to fetch data from ArrrayList---");

for(String name:cityList)
{
	
	System.out.println("city is "+ name);

}




}
}
