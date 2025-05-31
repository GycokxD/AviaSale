package kg.attractor.aviasale.service.impl;

import kg.attractor.aviasale.dto.RegisterDTO;
import kg.attractor.aviasale.model.Role;
import kg.attractor.aviasale.model.User;
import kg.attractor.aviasale.repository.RoleRepository;
import kg.attractor.aviasale.repository.UserRepository;
import kg.attractor.aviasale.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.Collections;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private RoleRepository roleRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Override
    public void registerUser(RegisterDTO dto) {
        if (userRepository.findByEmail(dto.getEmail()).isPresent()) {
            throw new IllegalArgumentException("Email already exists");
        }

        Role userRole = roleRepository.findByRole("USER")
                .orElseThrow(() -> new IllegalStateException("USER role not found"));

        User user = User.builder()
                .name(dto.getName())
                .surname(dto.getSurname())
                .email(dto.getEmail())
                .phoneNumber(dto.getPhoneNumber())
                .password(passwordEncoder.encode(dto.getPassword()))
                .enabled(true)
                .roles(Collections.singleton(userRole))
                .build();

        userRepository.save(user);
    }
}