<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Success</title>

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

    .success-card {
        width: 100%;
        max-width: 550px;
        border: none;
        border-radius: 20px;
        box-shadow: 0 12px 30px rgba(0, 0, 0, 0.2);
        text-align: center;
    }

    .success-icon {
        font-size: 80px;
        color: #28a745;
        margin-bottom: 20px;
    }

    .order-id {
        background-color: #f8f9fa;
        border-radius: 10px;
        padding: 15px;
        margin: 25px 0;
        font-size: 20px;
        font-weight: bold;
        color: #4e54c8;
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

<div class="card success-card">

    <div class="card-body p-5">

        <div class="success-icon">
            ✓
        </div>

        <h1 class="mb-3">
            Order Placed Successfully!
        </h1>

        <p class="text-muted">
            Thank you for shopping with us.
        </p>

        <div class="order-id">
            Order ID: ${orderId}
        </div>

        <p class="mb-4">
            Your order has been confirmed and will be processed shortly.
        </p>

<a href="${pageContext.request.contextPath}/product.html"
   class="btn btn-custom btn-lg text-white">
    Continue Shopping
</a>
    </div>

</div>

</body>
</html>