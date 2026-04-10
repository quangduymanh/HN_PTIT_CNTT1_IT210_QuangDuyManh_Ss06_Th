package org.example.ss06_thuchanh.controller;

import org.example.ss06_thuchanh.modal.Book;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/books")
public class BookController {

    private List<Book> getBooks() {
        List<Book> list = new ArrayList<>();
        list.add(new Book(1, "Java Core", "Nguyen Van A", 250000));
        list.add(new Book(2, "Spring MVC", "Tran Van B", 350000));
        list.add(new Book(3, "JSP & JSTL", "Le Van C", 200000));
        list.add(new Book(4, "Servlet", "Pham Van D", 450000));
        return list;
    }

    @GetMapping
    public String listBooks(Model model) {
        model.addAttribute("title", "Danh sach sach");
        model.addAttribute("books", getBooks());
        return "list";
    }

    @GetMapping("/{id}")
    public String detail(@PathVariable("id") int id, Model model) {
        for (Book book : getBooks()) {
            if (book.getId() == id) {
                model.addAttribute("title", "Chi tiet sach");
                model.addAttribute("book", book);
                return "detail";
            }
        }
        return "detail";
    }
}