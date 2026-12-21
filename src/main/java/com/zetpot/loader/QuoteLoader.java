package com.zetpot.loader;

import com.zetpot.entity.Quote;
import com.zetpot.entity.QuoteCategory;
import com.zetpot.repository.QuoteRepository;

import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;
import java.util.List;

@Component
public class QuoteLoader implements CommandLineRunner {

    private final QuoteRepository quoteRepository;

    public QuoteLoader(QuoteRepository quoteRepository) {
        this.quoteRepository = quoteRepository;
    }

    @Override
    public void run(String... args) {

        // Avoid inserting duplicate initial data
        if (quoteRepository.count() == 0) {

            Quote quote1 = new Quote();
            quote1.setContent(
                "Great things are done by a series of small things brought together."
            );
            quote1.setAuthor("Vincent van Gogh");
            quote1.setCategory(QuoteCategory.MOTIVATION);
            quote1.setCreatedAt(LocalDateTime.now());

            Quote quote2 = new Quote();
            quote2.setContent(
                "The journey of a thousand miles begins with a single step."
            );
            quote2.setAuthor("Lao Tzu");
            quote2.setCategory(QuoteCategory.LIFE);
            quote2.setCreatedAt(LocalDateTime.now());

            Quote quote3 = new Quote();
            quote3.setContent(
                "It is never too late to be what you might have been."
            );
            quote3.setAuthor("George Eliot");
            quote3.setCategory(QuoteCategory.LIFE);
            quote3.setCreatedAt(LocalDateTime.now());

            quoteRepository.saveAll(
                List.of(quote1, quote2, quote3)
            );

            System.out.println("Initial quotes loaded!");
        }
    }
}

