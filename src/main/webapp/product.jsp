<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Selection</title>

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

    .product-card {
        width: 100%;
        max-width: 500px;
        border: none;
        border-radius: 20px;
        box-shadow: 0 12px 30px rgba(0, 0, 0, 0.2);
    }

    .card-header {
        background: transparent;
        border-bottom: none;
        text-align: center;
        padding-top: 30px;
    }

    .card-header h2 {
        color: #4e54c8;
        font-weight: bold;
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
    <div class="card product-card">
        <div class="card-header">
            <h2>🛒 Product Selection</h2>
            <p class="text-muted">
                Choose your product and continue
            </p>
        </div>

        <div class="card-body p-4">
            <form action="first" method="post">

                <div class="mb-3">
                    <label for="product" class="form-label">
                        Product Name
                    </label>
                    <select id="product"
                            name="product"
                            class="form-select"
                            required>
                        <option value="" selected disabled>
                            Select a Product
                        </option>
                        <option value="Laptop">Laptop</option>
                        <option value="Mobile">Mobile</option>
                        <option value="Tablet">Tablet</option>
                        <option value="Headphones">Headphones</option>
                    </select>
                </div>

                <div class="mb-3">
                    <label for="price" class="form-label">
                        Price (₹)
                    </label>
                    <input type="number"
                           id="price"
                           name="price"
                           class="form-control"
                           min="1"
                           required>
                </div>

                <div class="mb-4">
                    <label for="qty" class="form-label">
                        Quantity
                    </label>
                    <input type="number"
                           id="qty"
                           name="qty"
                           class="form-control"
                           min="1"
                           required>
                </div>
                <button type="submit"
                        class="btn btn-custom btn-lg w-100 text-white">
                    Add to Cart & Continue
                </button>
            </form>
        </div>
    </div>
</body>
</html>