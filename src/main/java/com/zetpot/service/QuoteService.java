package com.zetpot.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.zetpot.entity.Quote;
import com.zetpot.repository.QuoteRepository;

@Service 
public class QuoteService {
    private final QuoteRepository quoteRepository;

    public QuoteService(QuoteRepository quoteRepository){
        this.quoteRepository = quoteRepository;
    }

    //method to get list of quotes
    public List<Quote> getAllQuotes(){
        return quoteRepository.findAll();
    }

    //method to get quote by id
    public Quote getQuoteById(Long id){
        return quoteRepository.findById(id)
        .orElseThrow(()-> new RuntimeException("Quote not found"));
    }

    //method to add a new quote
    public Quote addQuote(Quote quote){
        return quoteRepository.save(quote);
    }

    //method to update a quote
    public Quote updateQuote(Long id, Quote updatedQuote){
        Quote quote = getQuoteById(id); //find a specific quote by id

        //now update the quote using setter method
        quote.setContent(updatedQuote.getContent());
        quote.setAuthor(updatedQuote.getContent());
        quote.setCategory(updatedQuote.getCategory());
        quote.setCreatedAt(updatedQuote.getCreatedAt());

        return quoteRepository.save(quote);
    }

    //method to delete an existing quote
    public void deleteQuote(Long id){
        Quote quote = getQuoteById(id);
        quoteRepository.delete(quote);
    }
}
