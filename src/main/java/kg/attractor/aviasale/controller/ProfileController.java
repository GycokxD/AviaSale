package kg.attractor.aviasale.controller;

import jakarta.validation.Valid;
import kg.attractor.aviasale.dto.ProfileDTO;
import kg.attractor.aviasale.service.ProfileService;
import lombok.AllArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.security.Principal;

@Controller
@AllArgsConstructor(onConstructor_ = {@Autowired})
public class ProfileController {

    private final ProfileService profileService;

    @GetMapping("/profile")
    public String showProfile(Model model, Principal principal,
                              @RequestParam(defaultValue = "0") int page,
                              @RequestParam(defaultValue = "10") int size) {
        String email = principal.getName();
        ProfileDTO profile = profileService.getProfile(email);
        model.addAttribute("profile", profile);
        model.addAttribute("bookings", profileService.getUserBookings(email, PageRequest.of(page, size)));
        return "profile";
    }

    @PostMapping("/profile/update")
    public String updateProfile(@Valid ProfileDTO profile, BindingResult result, Model model, Principal principal) {
        if (result.hasErrors()) {
            model.addAttribute("profile", profile);
            model.addAttribute("bookings", profileService.getUserBookings(principal.getName(), PageRequest.of(0, 10)));
            model.addAttribute("result", result);
            return "profile";
        }
        try {
            profileService.updateProfile(principal.getName(), profile);
            return "redirect:/profile?success=Profile updated successfully";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            model.addAttribute("profile", profile);
            model.addAttribute("bookings", profileService.getUserBookings(principal.getName(), PageRequest.of(0, 10)));
            return "profile";
        }
    }
}