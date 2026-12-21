package com.zetpot.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.zetpot.entity.Quote;

public interface QuoteRepository extends JpaRepository<Quote, Long> {

    //quore methods
}
