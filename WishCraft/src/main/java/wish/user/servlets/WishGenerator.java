package wish.user.servlets;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.json.JSONArray;
import org.json.JSONObject;

import wishcraft.beans.Contact;
import wishcraft.dao.CommonDao;

/**
 * Servlet implementation class WishGeneratr
 */
@WebServlet("/WishGenerator")
public class WishGenerator extends HttpServlet {
    private static final long serialVersionUID = 1L;

    /**
     * @see HttpServlet#HttpServlet()
     */
    public WishGenerator() {
        super();
        // TODO Auto-generated constructor stub
    }

    /**
     * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
     */
    
    
  
       private static final String TOKEN="Bearer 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";

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }

    /**
     * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    	
        String userName = request.getParameter("reciver");
        String useroccasion = request.getParameter("occasion"); // Corrected from "ocassion"
        String sender = request.getParameter("sender");
        String userlines = request.getParameter("No of lines"); // Corrected from "lines"

        String userPhone = request.getParameter("phone"); 
        
        String prompt = "Write a warm " + useroccasion + " greeting message for " + userName + 
                " in exactly " + userlines + " lines. End the message with: 'Warm regards, " + sender + "'.";


URL url = new URL("https://openrouter.ai/api/v1/chat/completions");
HttpURLConnection con = (HttpURLConnection) url.openConnection();

        

           
        
     con.setRequestMethod("POST");
        con.setRequestProperty("Authorization", TOKEN);
       con.setRequestProperty("Referer", "http://localhost");
        con.setRequestProperty("X-Title", "WishCraft App");
        con.setRequestProperty("Content-Type", "application/json");
        con.setDoOutput(true);

        JSONObject payload = new JSONObject();
        payload.put("model", "mistralai/mistral-nemo:latest");

        JSONArray messages = new JSONArray();
        messages.put(new JSONObject().put("role", "user").put("content", prompt));
        payload.put("messages", messages);

        try (OutputStream os = con.getOutputStream()) {
            os.write(payload.toString().getBytes("UTF-8"));
        }

        int status = con.getResponseCode();
        BufferedReader br;

        if (status >= 200 && status < 300) {
            br = new BufferedReader(new InputStreamReader(con.getInputStream()));
        } else {
            br = new BufferedReader(new InputStreamReader(con.getErrorStream()));
        }

        StringBuilder sb = new StringBuilder();
        String line;
        while ((line = br.readLine()) != null) sb.append(line);
        br.close();

        System.out.println("API Status: " + status);
        System.out.println("API Response: " + sb.toString());

        if (status >= 300) {
            request.setAttribute("generatedMessage", "API Error: " + sb.toString());
            request.getRequestDispatcher("/user/card_result1.jsp").forward(request, response);
            return;
        }

        
        JSONObject jsonResponse = new JSONObject(sb.toString());

        String message = jsonResponse
                .getJSONArray("choices")
                .getJSONObject(0)
                .getJSONObject("message")
                .getString("content")
                .trim();


        request.setAttribute("userPhone", userPhone);
     
        request.setAttribute("generatedMessage", message.trim());
        request.getRequestDispatcher("/user/card_result1.jsp").forward(request, response);
    }
}
