package org.model.bean;

public class CartItem {
    private String productId;
    private String productName;
    private String price;
    private String imagePath;

    // Constructors, getters, and setters

    // Constructor
    public CartItem(String productId, String productName, String price, String imagePath) {
        this.productId = productId;
        this.productName = productName;
        this.price = price;
        this.imagePath = imagePath;
    }

    // Getters and setters for each attribute
    public String getProductId() {
        return productId;
    }

    public void setProductId(String productId) {
        this.productId = productId;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public String getPrice() {
        return price;
    }

    public void setPrice(String price) {
        this.price = price;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }
}
