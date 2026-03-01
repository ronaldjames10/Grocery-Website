<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Review Form</title>
    <link rel="stylesheet" href="review_form.css">
</head>
<body>

<div class="review-container">
    <h2>Product Review</h2>
    <form action="Review" method="post">
        <div class="form-group">
            <label for="name">Your Name:</label>
            <input type="text" id="name" name="name" required>
        </div>

        <div class="form-group">
            <label for="product">Product Bought:</label>
            <input type="text" id="product" name="product" required>
        </div>

        <div class="form-group">
            <label for="rating">Rating:</label>
            <select id="rating" name="rating" required>
                <option value="1">1</option>
                <option value="2">2</option>
                <option value="3">3</option>
                <option value="4">4</option>
                <option value="5">5</option>
            </select>
        </div>

        <div class="form-group">
            <label for="review">Your Review:</label>
            <textarea id="review" name="review" rows="4" required></textarea>
        </div>

        <div class="form-group">
            <button type="submit">Submit Review</button>
        </div>
    </form>
</div>

</body>
</html>
