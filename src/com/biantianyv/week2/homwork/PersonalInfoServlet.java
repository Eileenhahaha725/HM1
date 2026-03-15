package com.biantianyv.week2.homwork;

/**
 * ClassName: PersonalInfoServlet
 * Package: com.biantianyv.week2.homwork
 * Description:
 *
 * @Author Eileen
 * @Create 2026/3/14 21:14
 * @Version 1.0
 */


import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

// 继承 HttpServlet 类
public class PersonalInfoServlet extends HttpServlet {

    // 重写 doGet 方法处理 GET 请求
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. 设置响应内容类型为 HTML，编码为 UTF-8 (防止中文乱码)
        response.setContentType("text/html;charset=UTF-8");

        // 2. 获取输出流
        PrintWriter out = response.getWriter();

        // 3. 获取当前日期和时间
        Date now = new Date();
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        String currentTime = sdf.format(now);

        // 4. 编写个人信息 (请在此处修改为你的真实姓名和学号)
        String myName = "biantianyv";
        String myId = "2024061010000101";

        // 5. 向浏览器输出 HTML 内容
        out.println("<html>");
        out.println("<head><title>Personal Info</title></head>");
        out.println("<body>");
        out.println("<h2>My Personal Information</h2>");
        out.println("<p><strong>Name:</strong> " + myName + "</p>");
        out.println("<p><strong>Id:</strong> " + myId + "</p>");
        out.println("<p><strong>Date and Time:</strong> " + currentTime + "</p>");
        out.println("</body>");
        out.println("</html>");

        // 关闭流（虽然容器通常会自动处理，但显式关闭是好习惯）
        out.close();
    }

    // 如果你也想支持 POST 请求，可以重写 doPost，通常直接调用 doGet
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}