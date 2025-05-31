package kg.attractor.aviasale.controller;

import kg.attractor.aviasale.model.Booking;
import kg.attractor.aviasale.service.AdminService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class AdminController {

    private final AdminService adminService;

    @Autowired
    public AdminController(AdminService adminService) {
        this.adminService = adminService;
    }

    @GetMapping("/admin")
    public String showAdminDashboard(Model model,
                                     @RequestParam(defaultValue = "0") int page,
                                     @RequestParam(defaultValue = "10") int size) {
        model.addAttribute("companies", adminService.getAllCompanies(PageRequest.of(page, size)));
        return "admin/dashboard";
    }

    @PostMapping("/admin/company/create")
    public String createCompany(@RequestParam String name, @RequestParam String email,
                                @RequestParam String password, @RequestParam String phoneNumber, Model model) {
        try {
            adminService.createCompany(name, email, password, phoneNumber);
            return "redirect:/admin?success=Company created successfully";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            model.addAttribute("companies", adminService.getAllCompanies(PageRequest.of(0, 10)));
            return "admin/dashboard";
        }
    }

    @PostMapping("/admin/company/toggle")
    public String toggleCompanyStatus(@RequestParam Integer companyId, @RequestParam boolean freeze, Model model) {
        try {
            adminService.toggleCompanyStatus(companyId, freeze);
            return "redirect:/admin?success=Company status updated";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            model.addAttribute("companies", adminService.getAllCompanies(PageRequest.of(0, 10)));
            return "admin/dashboard";
        }
    }

    @GetMapping("/admin/company/flights")
    public String viewCompanyFlights(@RequestParam Integer companyId, Model model,
                                     @RequestParam(defaultValue = "0") int page,
                                     @RequestParam(defaultValue = "10") int size) {
        model.addAttribute("flights", adminService.getCompanyFlights(companyId, PageRequest.of(page, size)));
        model.addAttribute("bookingCount", adminService.getBookingCount(companyId));
        return "admin/flights";
    }

    @GetMapping("/admin/flight/bookings")
    public String viewFlightBookings(@RequestParam Integer flightId, Model model,
                                     @RequestParam(defaultValue = "0") int page,
                                     @RequestParam(defaultValue = "10") int size) {
        Page<Booking> bookings = adminService.getFlightBookings(flightId, PageRequest.of(page, size));
        model.addAttribute("bookings", bookings);
        return "admin/bookings";
    }
}