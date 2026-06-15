import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/third")
public class PaymentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,HttpServletResponse resp)
            throws ServletException, IOException {

        String product = req.getParameter("product");
        String price = req.getParameter("price");
        String qty = req.getParameter("qty");
        String total = req.getParameter("total");

        String cname = req.getParameter("cname");
        String mobile = req.getParameter("mobile");
        String add = req.getParameter("add");

        String payment = req.getParameter("mode");

        req.setAttribute("product", product);
        req.setAttribute("price", price);
        req.setAttribute("qty", qty);
        req.setAttribute("total", total);

        req.setAttribute("cname", cname);
        req.setAttribute("mobile", mobile);
        req.setAttribute("add", add);

        req.setAttribute("mode", payment);

        RequestDispatcher rd =
                req.getRequestDispatcher("/summary.jsp");

        rd.forward(req, resp);
    }
}
