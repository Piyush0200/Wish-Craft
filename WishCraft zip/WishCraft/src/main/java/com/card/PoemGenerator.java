package com.card;

import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.json.JSONArray;
import org.json.JSONObject;

@WebServlet("/PoemGenerator")
public class PoemGenerator extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // ✅ Replace with your actual OpenRouter API key
    private static final String TOKEN = "Bearer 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";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // ✅ Step 1: Get user input
        String name = request.getParameter("name");
        String occasion = request.getParameter("occasion");
        String noOfLines=request.getParameter("lines");
        int totalLines=Integer.parseInt(noOfLines);
        String sender = request.getParameter("sender");
        if (name == null || occasion == null || name.isEmpty() || occasion.isEmpty()) {
            request.setAttribute("generatedMessage", "Name or occasion is missing.");
            request.getRequestDispatcher("/user/card_result.jsp").forward(request, response);
            return;
        }

        // ✅ Step 2: Build the prompt
       // String prompt = "Write a warm " + occasion + " greeting message for " + name;

//        String sender="Swasti";
//        String prompt = "Write a warm " + occasion + " greeting message  for " + name + ". End the message with: 'Warm regards, " + sender + "'.";
//
//        
        
   
        String prompt = "Write a warm " + occasion + " greeting message for " + name + 
                        " in exactly " + totalLines + " lines. End the message with: 'Warm regards, " + sender + "'.";
        
        // ✅ Step 3: Set up OpenRouter API request
        URL url = new URL("https://openrouter.ai/api/v1/chat/completions");
        HttpURLConnection con = (HttpURLConnection) url.openConnection();
        con.setRequestMethod("POST");
        con.setRequestProperty("Authorization", TOKEN);
        con.setRequestProperty("Content-Type", "application/json");
        con.setDoOutput(true);

        // ✅ Step 4: Prepare JSON payload
        JSONObject payload = new JSONObject();
        payload.put("model", "mistralai/mistral-7b-instruct:free");
        JSONArray messages = new JSONArray();
        messages.put(new JSONObject().put("role", "user").put("content", prompt));
        payload.put("messages", messages);

        try (OutputStream os = con.getOutputStream()) {
            os.write(payload.toString().getBytes("UTF-8"));
        }

        // ✅ Step 5: Handle response
        int status = con.getResponseCode();
        BufferedReader br;

        if (status >= 200 && status < 300) {
            br = new BufferedReader(new InputStreamReader(con.getInputStream()));
        } else {
            br = new BufferedReader(new InputStreamReader(con.getErrorStream()));
            request.setAttribute("generatedMessage", "❌ API Error: " + status);
            request.getRequestDispatcher("/jsp/card_result.jsp").forward(request, response);
            return;
        }

        StringBuilder sb = new StringBuilder();
        String line;
        while ((line = br.readLine()) != null) {
            sb.append(line);
        }
        br.close();

        // ✅ Step 6: Parse and display result
        JSONObject jsonResponse = new JSONObject(sb.toString());
        String message = jsonResponse
                .getJSONArray("choices")
                .getJSONObject(0)
                .getJSONObject("message")
                .getString("content");

        request.setAttribute("generatedMessage", message.trim());
        request.getRequestDispatcher("/jsp/card_result.jsp").forward(request, response);
    }
}
