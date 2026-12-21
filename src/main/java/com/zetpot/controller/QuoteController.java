package com.zetpot.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.zetpot.entity.Quote;
import com.zetpot.entity.QuoteCategory;
import com.zetpot.service.QuoteService;

@Controller 
@RequestMapping ("/quotes")
public class QuoteController {
    private final QuoteService quoteService;

    public QuoteController(QuoteService quoteService){
        this.quoteService = quoteService;
    }

    @GetMapping
    public String getAllQuotes(Model model){
        
        List<Quote> quotes = quoteService.getAllQuotes();
        model.addAttribute("quotes", quotes);

        return "quotes";
    }

    //adding a new quote
    //i need 2 mappings for displaying the form, and adding new quote
    @GetMapping ("/new")
    public String showQuoteForm(Model model){

        model.addAttribute("quote", new Quote());

        model.addAttribute("categories", QuoteCategory.values());
        return "quote-form";
    }

    @PostMapping("/save")
    public String addNewQuote(
        @ModelAttribute Quote quote
    ){
        quoteService.addQuote(quote);
        return "redirect:/quotes";
    }

    //mapping to get quote by id
    @GetMapping ("/{id}")
    public String getQuoteById(@PathVariable Long id, Model model){

        model.addAttribute("quote", quoteService.getQuoteById(id));

        return "quote-details";
    }

    //edit quote form
    @GetMapping("/edit/{id}")
    public String showEditForm(
            @PathVariable Long id, Model model) {

        Quote quote = quoteService.getQuoteById(id);

        model.addAttribute("quote", quote);
        model.addAttribute("categories", QuoteCategory.values());

        return "update-quote";
    }

    // Update quote
    @PostMapping("/update/{id}")
    public String updateQuote(
            @PathVariable Long id,
            @ModelAttribute Quote quote) {

        quoteService.updateQuote(id, quote);

        return "redirect:/quotes";
    }

    //delete a quote
    @PostMapping("/delete/{id}")
public String deleteQuote(@PathVariable Long id) {

    quoteService.deleteQuote(id);

    return "redirect:/quotes";
}

}
