import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/second")
public class CustomerServlet extends HttpServlet 
{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String product = req.getParameter("product");
		String total = req.getParameter("total");

		String name = req.getParameter("customerName");
		String mobile = req.getParameter("mobile");
		String address = req.getParameter("address");
		
		req.setAttribute("product", product);
		req.setAttribute("total", total);

		req.setAttribute("name", name);
		req.setAttribute("mobile", mobile);
		req.setAttribute("address", address);
		
		
		RequestDispatcher rd = req.getRequestDispatcher("/payment.jsp");
		rd.forward(req, resp);
	}
}
