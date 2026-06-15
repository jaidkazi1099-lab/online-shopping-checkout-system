import java.io.IOException;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/first")

public class ProductServlet extends HttpServlet 
{
 @Override
protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
 {
	String product = req.getParameter("product");
	int price =Integer.parseInt(req.getParameter("price"));
	int quantity =Integer.parseInt(req.getParameter("qty"));
	
	int total=price*quantity;
	req.setAttribute("product", product);
	req.setAttribute("price", price);
	req.setAttribute("qty", quantity);
	req.setAttribute("total", total);
	
	
	RequestDispatcher rd = req.getRequestDispatcher("/customer.jsp");
	rd.forward(req, resp);
}
}
