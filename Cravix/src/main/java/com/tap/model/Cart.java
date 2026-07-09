package com.tap.model;

import java.time.LocalDateTime;

public class Cart {
	
	private int cartId;
	private int userId;
	private int menuId;
	private int quantity;
	private LocalDateTime addedAt;
	
    // Default Constructor

	public Cart() {	
	}

    // Parameterized Constructor

	public Cart(int cartId, int userId, int menuId, int quantity, LocalDateTime addedAt) {
		super();
		this.cartId = cartId;
		this.userId = userId;
		this.menuId = menuId;
		this.quantity = quantity;
		this.addedAt = addedAt;
	}

	 // Constructor without cartId
	
    public Cart(int userId, int menuId, int quantity, LocalDateTime addedAt) {
        this.userId = userId;
        this.menuId = menuId;
        this.quantity = quantity;
        this.addedAt = addedAt;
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

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public LocalDateTime getAddedAt() {
		return addedAt;
	}

	public void setAddedAt(LocalDateTime addedAt) {
		this.addedAt = addedAt;
	}

	@Override
	public String toString() {
        return "Cart [cartId=" + cartId +
                ", userId=" + userId +
                ", menuId=" + menuId +
                ", quantity=" + quantity +
                ", addedAt=" + addedAt + "]";

	}
    
}
