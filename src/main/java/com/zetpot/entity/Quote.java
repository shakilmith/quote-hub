package com.zetpot.entity;


import java.time.LocalDateTime;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.PrePersist;
import jakarta.persistence.Table;

@Entity 
@Table (name = "quotes")
public class Quote {
    @Id 
    @GeneratedValue (strategy = GenerationType.IDENTITY)
    private Long id;

    @Column (nullable = false, length = 1000)
    private String content;
    
    @Column (nullable = false)
    private String author;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private QuoteCategory category;

    private LocalDateTime createdAt;

    //Automatically added a date when the quote created
    @PrePersist
    public void onCreate(){
        createdAt = LocalDateTime.now();
    }

    public Quote() {
    }
    public Quote(String content, String author, QuoteCategory category, LocalDateTime createdAt) {
        this.content = content;
        this.author = author;
        this.category = category;
        this.createdAt = createdAt;
    }
    public Long getId() {
        return id;
    }
    public String getContent() {
        return content;
    }
    public void setContent(String content) {
        this.content = content;
    }
    public String getAuthor() {
        return author;
    }
    public void setAuthor(String author) {
        this.author = author;
    }
    public QuoteCategory getCategory() {
        return category;
    }
    public void setCategory(QuoteCategory category) {
        this.category = category;
    }
    public LocalDateTime getCreatedAt() {
        return createdAt;
    }
    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }

    

}
