package model;

/**
 * Product model - represents a product in the store
 */
public class Product {

    private long productId;
    private String productName;
    private String description;
    private String productType;
    private double price;
    private String imageUrl;

    public Product() {
    }

    public Product(long productId, String productName, String description,
                   String productType, double price, String imageUrl) {
        this.productId = productId;
        this.productName = productName;
        this.description = description;
        this.productType = productType;
        this.price = price;
        this.imageUrl = imageUrl;
    }

    public long getProductId() {
        return productId;
    }

    public void setProductId(long productId) {
        this.productId = productId;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getProductType() {
        return productType;
    }

    public void setProductType(String productType) {
        this.productType = productType;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }
}
