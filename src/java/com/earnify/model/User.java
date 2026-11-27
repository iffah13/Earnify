/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.earnify.model;

/**
 *
 * @author user
 */
public class User {
    private int userID;
    private String name, email, role, password, phone, address, skills, companyName, companyEmail;

    public User() {}

    public int getUserID() {
        return userID;
    }

    public void setUserID(int userID) {
        this.userID = userID;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }
    
    public String getPhone(){
        return phone;
    }
    
    public void setPhone(String phone){
        this.phone = phone;
    }
    
    public String getAddress() { 
        return address; }
    
    public void setAddress(String address) { 
        this.address = address; }
    
    public String getSkills() { 
        return skills; }
    
    public void setSkills(String skills) { 
        this.skills = skills; }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }
    
    public String getCompanyName() { 
        return companyName; 
    }
    
    public void setCompanyName(String companyName) { 
        this.companyName = companyName; }

    public String getCompanyEmail() { 
        return companyEmail; 
    }
    
    public void setCompanyEmail(String companyEmail) { 
        this.companyEmail = companyEmail; 
    }
}