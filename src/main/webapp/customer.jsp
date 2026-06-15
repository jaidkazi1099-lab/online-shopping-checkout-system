<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Details</title>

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

    .customer-card {
        width: 100%;
        max-width: 600px;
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

<div class="card customer-card">

    <div class="card-body p-4">

        <h2 class="text-center mb-4">
            Customer Details
        </h2>

        <form action="second" method="post">

            <input type="hidden" name="product"
                   value="<%= request.getParameter("product") %>">

            <input type="hidden" name="price"
                   value="<%= request.getParameter("price") %>">

            <input type="hidden" name="qty"
                   value="<%= request.getParameter("qty") %>">

            <input type="hidden" name="total"
                   value="<%= request.getAttribute("total") %>">

            <div class="summary-box">

                <p>
                    <strong>Selected Product:</strong>
                    <%= request.getParameter("product") %>
                </p>

                <p>
                    <strong>Total Amount:</strong>
                    ₹<%= request.getAttribute("total") %>
                </p>

            </div>

            <div class="mb-3">
                <label class="form-label">
                    Customer Name
                </label>

                <input type="text"
                       name="cname"
                       class="form-control"
                       required
                       minlength="3">
            </div>

            <div class="mb-3">
                <label class="form-label">
                    Mobile Number
                </label>

                <input type="tel"
                       name="mobile"
                       class="form-control"
                       pattern="[0-9]{10}"
                       maxlength="10"
                       placeholder="Enter 10-digit mobile number"
                       required>
            </div>

            <div class="mb-4">
                <label class="form-label">
                    Address
                </label>

                <textarea name="add"
                          class="form-control"
                          rows="3"
                          required></textarea>
            </div>

            <button type="submit"
                    class="btn btn-custom btn-lg w-100 text-white">

                Save & Continue

            </button>

        </form>

    </div>

</div>

</body>
</html>