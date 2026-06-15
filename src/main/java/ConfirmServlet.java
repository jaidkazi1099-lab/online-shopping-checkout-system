import java.io.IOException;
import java.util.UUID;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/four")
public class ConfirmServlet extends HttpServlet
{
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse resp) throws ServletException, IOException {
		
		String orderId ="ORD-" +UUID.randomUUID()
		            .toString()
		            .substring(0, 8)
		            .toUpperCase();
	
	request.setAttribute("orderId", orderId);
	String product = request.getParameter("product");
	String price = request.getParameter("price");
	String qty = request.getParameter("qty");
	String total = request.getParameter("total");

	String cname = request.getParameter("cname");
	String mobile = request.getParameter("mobile");
	String address = request.getParameter("add");

	String mode = request.getParameter("mode");
	
	request.setAttribute("orderId", orderId);
	
	RequestDispatcher rd = request.getRequestDispatcher("/success.jsp");
	rd.forward(request, resp);
	}
}
