<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f2f2f2;
        }
        .container {
            padding: 40px;
        }
        .card {
            margin-bottom: 20px;
            box-shadow: 0 4px 8px 0 rgba(0, 0, 0, 0.2);
        }
        .card-title {
            font-size: 18px;
        }
        .btn-primary {
            background-color: #007bff;
        }
        .header {
            background-color: white;
            padding: 20px;
            box-shadow: 0 4px 8px 0 rgba(0, 0, 0, 0.2);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .logo {
            font-size: 24px;
            font-weight: bold;
        }
        .welcome-logout {
            text-align: right;
        }
        .welcome, .logout {
            font-size: 18px;
            display: inline-block;
        }
    </style>
</head>
<body>
<div class="header">
    <span class="logo"><i class="fa fa-shopping-basket" aria-hidden="true"></i>Grofery</span>
    <div class="welcome-logout">
        <span class="welcome">Welcome: Admin</span>
        <span class="logout"><a href="LogoutAdmin.jsp">Logout</a></span>
    </div>
</div>

<div class="container mt-5">
    <div class="row">
        <div class="col-md-3">
            <div class="card">
                <img src="images/add_pd.png" class="card-img-top" alt="Add Product">
                <div class="card-body">
                    <h5 class="card-title">Add Product</h5>
                    <a href="addpro.jsp" class="btn btn-primary">Go to Add Product</a>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card">
                <img src="images/vw_inven.png" class="card-img-top" alt="View Inventory">
                <div class="card-body">
                    <h5 class="card-title">View Inventory</h5>
                    <a href="view_product.jsp" class="btn btn-primary">Go to View Inventory</a>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card">
                <img src="images/user_view.png" class="card-img-top" alt="View Users">
                <div class="card-body">
                    <h5 class="card-title">View Users</h5>
                    <a href="view_user.jsp" class="btn btn-primary">Go to View Users</a>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card">
                <img src="images/vw_orders.png" class="card-img-top" alt="View Orders">
                <div class="card-body">
                    <h5 class="card-title">View Orders</h5>
                    <a href="view_orders.jsp" class="btn btn-primary">Go to View Orders</a>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card">
                <img src="images/vw_fdbck.png" class="card-img-top" alt="View Feedback">
                <div class="card-body">
                    <h5 class="card-title">View Feedback</h5>
                    <a href="view_review.jsp" class="btn btn-primary">Go to View Feedback</a>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>
