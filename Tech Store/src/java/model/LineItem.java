package model;

/**
 * LineItem model - represents one item in the shopping cart
 * Each LineItem has a Product and a quantity
 */
public class LineItem {

    private Product product;
    private int quantity;

    public LineItem() {
    }

    public LineItem(Product product, int quantity) {
        this.product = product;
        this.quantity = quantity;
    }

    public Product getProduct() {
        return product;
    }

    public void setProduct(Product product) {
        this.product = product;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    /**
     * Calculate total price for this line item
     */
    public double getLineTotal() {
        if (product != null) {
            return product.getPrice() * quantity;
        }
        return 0;
    }
}
