<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<style>
.header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 10px 20px;
    background-color: #f2f2f2;
  }

  .header h3 {
    margin: 0;
  }

  .header a {
    text-decoration: none;
    color: #007bff; /* Link color */
  }

  .header a:hover {
    color: green;
  }

input[type=text], select {
  width: 100%;
  padding: 12px 20px;
  margin: 8px 0;
  display: inline-block;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

input[type=submit] {
  width: 100%;
  background-color: #4CAF50;
  color: white;
  padding: 14px 20px;
  margin: 8px 0;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

input[type=submit]:hover {
  background-color: #45a049;
}
input[type=reset] {
  width: 100%;
  background-color: #4CAF50;
  color: white;
  padding: 14px 20px;
  margin: 8px 0;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
input[type=reset]:hover {
  background-color: #45a049;
}
div {
  border-radius: 5px;
  background-color: #f2f2f2;
  padding: 20px;
}
</style>
<body>
<div class="header">
  <h3>Add Product</h3>
  <a href="admin_dashboard.jsp">Back to Main Panel</a>
</div>






<div>
  <form action="Product"  method="post"  >
    <label >Product Id</label>
    <input type="text"  name="prodid" placeholder="Product Id..">
    


    <label >Product Name</label>
    <input type="text"  name="prodname" placeholder="Product name..">

    <label >Category</label>
    <select  name="category">
    <option>Choose a Category....</option>
      <option value="mFnV">Fruits and Vegetables</option>
      <option value="snacks">Snacks</option>
      <option value="he">Home Essentials</option>
      <option value="dp">Diary Products</option> 
     <option value="mt">Meat</option> 
     <option value="ec">Electronics</option> 
    </select>
  <label >Quantity</label>
    <input type="text"  name="qty" placeholder="Quantity..">
  <label for="lname">Price</label>
    <input type="text"  name="price" placeholder="Price..">
    Select File:<input type="file" name="fname">
    <input type="submit" value="Submit">
    <input type="reset" value="Clear">
  </form>
</div>

</body>
</html>


