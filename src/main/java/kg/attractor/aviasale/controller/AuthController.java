package kg.attractor.aviasale.controller;

import jakarta.validation.Valid;
import kg.attractor.aviasale.dto.LoginDTO;
import kg.attractor.aviasale.dto.RegisterDTO;
import kg.attractor.aviasale.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class AuthController {

    private final UserService userService;

    @Autowired
    public AuthController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping("/login")
    public String showLoginForm(Model model) {
        model.addAttribute("login", new LoginDTO());
        return "auth/login";
    }

    @GetMapping("/register")
    public String showRegistrationForm(Model model) {
        model.addAttribute("user", new RegisterDTO());
        return "auth/register";
    }

    @PostMapping("/register")
    public String register(@Valid RegisterDTO user, BindingResult result, Model model) {
        if (result.hasErrors()) {
            model.addAttribute("result", result);
            model.addAttribute("user", user);
            return "auth/register";
        }
        try {
            userService.registerUser(user);
            return "redirect:/login?success=Registration successful! Please log in.";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            model.addAttribute("user", user);
            return "auth/register";
        } catch (Exception e) {
            model.addAttribute("error", "An unexpected error occurred. Please try again.");
            model.addAttribute("user", user);
            return "auth/register";
        }
    }
}