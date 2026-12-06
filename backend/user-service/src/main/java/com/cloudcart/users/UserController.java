
package com.cloudcart.users;

import java.util.Map;
import java.util.UUID;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import com.cloudcart.users.entity.User;
import com.cloudcart.users.repository.UserRepository;

@RestController
@RequestMapping("/users")
public class UserController {

    private final UserRepository userRepository;

    public UserController(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    @GetMapping("/{userId}")
    public User getUserById(@PathVariable String userId) {
        return userRepository.findById(userId)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, "User not found: " + userId
            ));
    }

    @PostMapping("/register")
    public Map<String, Object> register(
            @RequestBody Map<String, String> body) {

        String email = body.get("email");
        String password = body.get("password");

        if (email == null || email.isBlank()) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST, "Email is required"
            );
        }

        if (password == null || password.isBlank()) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST, "Password is required"
            );
        }

        if (userRepository.existsByEmail(email)) {
            throw new ResponseStatusException(
                HttpStatus.CONFLICT, "Email already registered"
            );
        }

        String name = body.getOrDefault(
            "name", "CloudCart Customer"
        );

        User user = new User(
            UUID.randomUUID().toString(),
            email,
            name,
            password
        );

        User savedUser = userRepository.save(user);

        return Map.of(
            "user", savedUser,
            "demoToken", "demo-" + savedUser.getId()
        );
    }

    @PostMapping("/login")
    public Map<String, Object> login(
            @RequestBody Map<String, String> body) {

        String email = body.get("email");
        String password = body.get("password");

        User user = userRepository.findByEmail(email)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, "Unknown user; register first"
            ));

        if (password == null ||
                !password.equals(user.getPassword())) {
            throw new ResponseStatusException(
                HttpStatus.UNAUTHORIZED, "Invalid password"
            );
        }

        return Map.of(
            "user", user,
            "demoToken", "demo-" + user.getId()
        );
    }
}
