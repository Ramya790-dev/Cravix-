package com.tap.model;

public class Collection {

    private int collectionId;
    private String collectionName;
    private String description;
    private String imagePath;
    private boolean isActive;

    // Default Constructor
    public Collection() {
    }

    // Parameterized Constructor
    public Collection(int collectionId, String collectionName,
                      String description, String imagePath,
                      boolean isActive) {

        this.collectionId = collectionId;
        this.collectionName = collectionName;
        this.description = description;
        this.imagePath = imagePath;
        this.isActive = isActive;
    }

    // Getters and Setters

    public int getCollectionId() {
        return collectionId;
    }

    public void setCollectionId(int collectionId) {
        this.collectionId = collectionId;
    }

    public String getCollectionName() {
        return collectionName;
    }

    public void setCollectionName(String collectionName) {
        this.collectionName = collectionName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    public boolean isActive() {
        return isActive;
    }

    public void setActive(boolean active) {
        isActive = active;
    }

    @Override
    public String toString() {
        return "Collection [collectionId=" + collectionId
                + ", collectionName=" + collectionName
                + ", description=" + description
                + ", imagePath=" + imagePath
                + ", isActive=" + isActive + "]";
    }
}