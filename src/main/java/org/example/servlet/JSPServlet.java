package org.example.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/first")
public class JSPServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 현재 경로를 유자한채로 파일만 jsp를 불러오게 할 수 있음.

        // 문제점:
        // req객체에다가 무언가 작업을 해준다.
        // first라고 하는 경로로 들어올땐, 해당 작업이 반영되는데,
        // first.jsp (파일형태)로 들어오면 해당 작업을 무시한다.
        // 직접 접근을 허용하는 것이 보안적으로 좋지 X. <- jsp 보안적으로 처리하려고 하면 필연적으로 코드가 더러워짐.

        // -> webapp안에 있는 jsp를 불러옴.
        req.setAttribute("name", "조옐"); // 속성값 설정을 가정함.
        req.getRequestDispatcher("/first.jsp").forward(req, resp);
    }

}
