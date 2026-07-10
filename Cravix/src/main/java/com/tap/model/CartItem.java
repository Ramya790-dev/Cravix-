package com.tap.model;

public class CartItem {
    
    private int cartId;
    private int userId;
    private int menuId;
    private String itemName;
    private String imagePath;
    private double price;
    private int quantity;
    private double subTotal;
    private int restaurantId;

    public CartItem() {
    }

    public CartItem(int cartId, int userId, int menuId, String itemName, String imagePath, double price, int quantity) {
        this.cartId = cartId;
        this.userId = userId;
        this.menuId = menuId;
        this.itemName = itemName;
        this.imagePath = imagePath;
        this.price = price;
        this.quantity = quantity;
        this.subTotal = price * quantity;
    }

    public int getCartId() {
        return cartId;
    }

    public void setCartId(int cartId) {
        this.cartId = cartId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getMenuId() {
        return menuId;
    }

    public void setMenuId(int menuId) {
        this.menuId = menuId;
    }

    public String getItemName() {
        return itemName;
    }

    public void setItemName(String itemName) {
        this.itemName = itemName;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
        this.subTotal = this.price * this.quantity;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
        this.subTotal = this.price * this.quantity;
    }

    public double getSubTotal() {
        return subTotal;
    }

    public void setSubTotal(double subTotal) {
        this.subTotal = subTotal;
    }

    @Override
    public String toString() {
        return "CartItem [cartId=" + cartId + ", userId=" + userId + ", menuId=" + menuId + 
               ", itemName=" + itemName + ", imagePath=" + imagePath + ", price=" + price + 
               ", quantity=" + quantity + ", subTotal=" + subTotal + "]";
    }

	public int getRestaurantId() {
		// TODO Auto-generated method stub
		return restaurantId;
	}

	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}

	public String getRestaurantName() {
		// TODO Auto-generated method stub
		return null;
	}
}
