<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment Method</title>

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

    .payment-card {
        width: 100%;
        max-width: 650px;
        border: none;
        border-radius: 20px;
        box-shadow: 0 12px 30px rgba(0, 0, 0, 0.2);
    }

    .summary-box {
        background: #f8f9fa;
        border-left: 5px solid #4e54c8;
        border-radius: 10px;
        padding: 15px;
        margin-bottom: 25px;
    }

    .summary-box p {
        margin-bottom: 8px;
    }

    .payment-option {
        border: 1px solid #dee2e6;
        border-radius: 10px;
        padding: 15px;
        margin-bottom: 15px;
        cursor: pointer;
        transition: 0.3s;
    }

    .payment-option:hover {
        background-color: #f5f7ff;
        border-color: #4e54c8;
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

<div class="card payment-card">

    <div class="card-body p-4">

        <h2 class="text-center mb-4">
            Select Payment Method
        </h2>

        <form action="third" method="post">

            <input type="hidden" name="product"
                   value="<%= request.getParameter("product") %>">

            <input type="hidden" name="price"
                   value="<%= request.getParameter("price") %>">

            <input type="hidden" name="qty"
                   value="<%= request.getParameter("qty") %>">

            <input type="hidden" name="total"
                   value="<%= request.getParameter("total") %>">

            <input type="hidden" name="cname"
                   value="<%= request.getParameter("cname") %>">

            <input type="hidden" name="mobile"
                   value="<%= request.getParameter("mobile") %>">

            <input type="hidden" name="add"
                   value="<%= request.getParameter("add") %>">

            <div class="summary-box">

                <p>
                    <strong>Product:</strong>
                    <%= request.getParameter("product") %>
                </p>

                <p>
                    <strong>Total Amount:</strong>
                    ₹<%= request.getParameter("total") %>
                </p>

                <p>
                    <strong>Customer:</strong>
                    <%= request.getParameter("cname") %>
                </p>

            </div>

            <label class="payment-option d-flex align-items-center">

                <input class="form-check-input me-3"
                       type="radio"
                       name="mode"
                       value="UPI"
                       required>

                <span>UPI</span>

            </label>

            <label class="payment-option d-flex align-items-center">

                <input class="form-check-input me-3"
                       type="radio"
                       name="mode"
                       value="CREDIT/DEBIT">

                <span>Credit / Debit Card</span>

            </label>

            <label class="payment-option d-flex align-items-center">

                <input class="form-check-input me-3"
                       type="radio"
                       name="mode"
                       value="COD">

                <span>Cash on Delivery</span>

            </label>

            <button type="submit"
                    class="btn btn-custom btn-lg w-100 text-white mt-3">

                Proceed to Summary

            </button>

        </form>

    </div>

</div>

</body>
</html>