package model;

import java.util.HashMap;
import java.util.Map;

/**
 * Cart model - represents the shopping cart stored in session
 * Uses a HashMap with productId as key and LineItem as value
 */
public class Cart {

    private Map<Long, LineItem> items;

    public Cart() {
        items = new HashMap<>();
    }

    public Map<Long, LineItem> getItems() {
        return items;
    }

    /**
     * Add a product to cart. If product already exists, increase quantity by 1.
     */
    public void addItem(Product product) {
        long id = product.getProductId();
        if (items.containsKey(id)) {
            LineItem item = items.get(id);
            item.setQuantity(item.getQuantity() + 1);
        } else {
            items.put(id, new LineItem(product, 1));
        }
    }

    /**
     * Remove a product from cart by productId
     */
    public void removeItem(long productId) {
        items.remove(productId);
    }

    /**
     * Update quantity of a product in cart
     * If quantity <= 0, remove the item
     */
    public void updateQuantity(long productId, int quantity) {
        if (quantity <= 0) {
            items.remove(productId);
        } else if (items.containsKey(productId)) {
            items.get(productId).setQuantity(quantity);
        }
    }

    /**
     * Calculate total amount of all items in cart
     */
    public double getTotalAmount() {
        double total = 0;
        for (LineItem item : items.values()) {
            total += item.getLineTotal();
        }
        return total;
    }

    /**
     * Get total number of items in cart
     */
    public int getTotalItems() {
        int count = 0;
        for (LineItem item : items.values()) {
            count += item.getQuantity();
        }
        return count;
    }

    /**
     * Check if cart is empty
     */
    public boolean isEmpty() {
        return items.isEmpty();
    }

    /**
     * Clear all items from cart
     */
    public void clear() {
        items.clear();
    }
}
