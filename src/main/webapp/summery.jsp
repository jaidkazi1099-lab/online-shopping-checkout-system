<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Summary</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>
    body {
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        background: linear-gradient(135deg, #4e54c8, #8f94fb);
        padding: 20px;
    }

    .summary-card {
        width: 100%;
        max-width: 750px;
        border: none;
        border-radius: 20px;
        box-shadow: 0 12px 30px rgba(0, 0, 0, 0.2);
    }

    .section-box {
        background: #f8f9fa;
        border-left: 5px solid #4e54c8;
        border-radius: 10px;
        padding: 20px;
        margin-bottom: 20px;
    }

    .section-box h4 {
        color: #4e54c8;
        margin-bottom: 15px;
    }

    .section-box p {
        margin-bottom: 8px;
    }

    .btn-custom {
        background-color: #4e54c8;
        border: none;
    }

    .btn-custom:hover {
        background-color: #3d42b3;
    }
</style>

</head>

<body>

<div class="card summary-card">

    <div class="card-body p-4">

        <h2 class="text-center mb-4">
            Order Summary
        </h2>

        <form action="four" method="post">

            <div class="section-box">

                <h4>🛒 Product Details</h4>

                <p>
                    <strong>Product Name:</strong>
                    <%= request.getAttribute("product") %>
                </p>

                <p>
                    <strong>Price:</strong>
                    ₹<%= request.getAttribute("price") %>
                </p>

                <p>
                    <strong>Quantity:</strong>
                    <%= request.getAttribute("qty") %>
                </p>

                <p>
                    <strong>Total Amount:</strong>
                    ₹<%= request.getAttribute("total") %>
                </p>

            </div>

            <div class="section-box">

                <h4>👤 Customer Details</h4>

                <p>
                    <strong>Name:</strong>
                    <%= request.getAttribute("cname") %>
                </p>

                <p>
                    <strong>Mobile:</strong>
                    <%= request.getAttribute("mobile") %>
                </p>

                <p>
                    <strong>Address:</strong>
                    <%= request.getAttribute("add") %>
                </p>

            </div>

            <div class="section-box">

                <h4>💳 Payment Details</h4>

                <p>
                    <strong>Payment Mode:</strong>
                    <%= request.getAttribute("mode") %>
                </p>

            </div>

            <!-- Hidden Fields -->

            <input type="hidden" name="product"
                   value="<%= request.getAttribute("product") %>">

            <input type="hidden" name="price"
                   value="<%= request.getAttribute("price") %>">

            <input type="hidden" name="qty"
                   value="<%= request.getAttribute("qty") %>">

            <input type="hidden" name="total"
                   value="<%= request.getAttribute("total") %>">

            <input type="hidden" name="cname"
                   value="<%= request.getAttribute("cname") %>">

            <input type="hidden" name="mobile"
                   value="<%= request.getAttribute("mobile") %>">

            <input type="hidden" name="add"
                   value="<%= request.getAttribute("add") %>">

            <input type="hidden" name="mode"
                   value="<%= request.getAttribute("mode") %>">

            <button type="submit"
                    class="btn btn-custom btn-lg w-100 text-white">

                Confirm Order

            </button>

        </form>

    </div>

</div>

</body>
</html>