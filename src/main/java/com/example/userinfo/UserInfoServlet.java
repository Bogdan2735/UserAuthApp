package com.example.userinfo;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.io.PrintWriter;

public class UserInfoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            String username = (String) session.getAttribute("username");
            if (username == null) {
                username = (String) session.getAttribute("user");
            }
            if (username != null) {
                response.setContentType("text/html");
                PrintWriter out = response.getWriter();
                String safeUsername = escapeHtml(username);
                String contextPath = request.getContextPath();

                out.println("<!doctype html>");
                out.println("<html lang='ru'><head><meta charset='UTF-8'>");
                out.println("<meta name='viewport' content='width=device-width, initial-scale=1.0'>");
                out.println("<title>Профиль | UserAuthApp</title>");
                out.println("<style>");
                out.println(":root{--bg-1:#0b1f3a;--bg-2:#1d4f7a;--card:#ffffff;--text:#0f172a;--muted:#5b6474;--accent:#f97316;--accent-hover:#ea580c;}");
                out.println("*{box-sizing:border-box;}body{margin:0;min-height:100vh;font-family:'Segoe UI',Tahoma,sans-serif;color:var(--text);");
                out.println("background:radial-gradient(circle at 10% 10%,rgba(255,255,255,.16),transparent 35%),radial-gradient(circle at 90% 90%,rgba(255,255,255,.1),transparent 30%),linear-gradient(140deg,var(--bg-1),var(--bg-2));");
                out.println("display:grid;place-items:center;padding:20px;}");
                out.println(".card{width:min(560px,100%);background:var(--card);border-radius:18px;padding:28px;box-shadow:0 18px 45px rgba(0,0,0,.25);}");
                out.println("h1{margin:0 0 8px;font-size:30px;line-height:1.1;}p{margin:0;color:var(--muted);}strong{color:#0b1324;}");
                out.println(".actions{margin-top:22px;display:flex;gap:10px;flex-wrap:wrap;}");
                out.println(".btn{display:inline-block;text-decoration:none;padding:10px 14px;border-radius:10px;font-weight:600;}");
                out.println(".btn-primary{background:var(--accent);color:#fff;}.btn-primary:hover{background:var(--accent-hover);}");
                out.println(".btn-secondary{background:#eef2ff;color:#1e3a8a;}.btn-secondary:hover{background:#e0e7ff;}");
                out.println("</style></head><body>");
                out.println("<main class='card'>");
                out.println("<h1>Профиль пользователя</h1>");
                out.println("<p>Текущий пользователь: <strong>" + safeUsername + "</strong>.</p>");
                out.println("<div class='actions'>");
                out.println("<a class='btn btn-primary' href='" + contextPath + "/welcome'>На главную</a>");
                out.println("<a class='btn btn-secondary' href='" + contextPath + "/login'>Сменить пользователя</a>");
                out.println("</div>");
                out.println("</main></body></html>");
            } else {
                response.sendRedirect(request.getContextPath() + "/login");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/login");
        }
    }

    private String escapeHtml(String value) {
        return value
                .replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
}
