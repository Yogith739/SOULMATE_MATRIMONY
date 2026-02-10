package com.soulnest.model;

public class Photo {
    private int photoId;
    private int userId;
    private String photoPath;
    private boolean isProfilePhoto;
    private String status;

    public Photo() {
    }

    public Photo(int photoId, int userId, String photoPath, boolean isProfilePhoto, String status) {
        this.photoId = photoId;
        this.userId = userId;
        this.photoPath = photoPath;
        this.isProfilePhoto = isProfilePhoto;
        this.status = status;
    }

    public int getPhotoId() {
        return photoId;
    }

    public void setPhotoId(int photoId) {
        this.photoId = photoId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getPhotoPath() {
        return photoPath;
    }

    public void setPhotoPath(String photoPath) {
        this.photoPath = photoPath;
    }

    public boolean isProfilePhoto() {
        return isProfilePhoto;
    }

    public void setProfilePhoto(boolean isProfilePhoto) {
        this.isProfilePhoto = isProfilePhoto;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
