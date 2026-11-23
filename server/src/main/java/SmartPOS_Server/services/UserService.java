
package SmartPOS_Server.services;

import SmartPOS_Server.dtos.CreateUserRequestDTO;
import SmartPOS_Server.dtos.UserResponseDTO;
import SmartPOS_Server.models.User;
import SmartPOS_Server.repositories.UserRepository;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import java.util.Locale;

@Service
public class UserService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    public UserService(
            UserRepository userRepository,
            PasswordEncoder passwordEncoder
    ) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
    }

    // יצירת משתמש חדש
    public UserResponseDTO createUser(CreateUserRequestDTO request) {

        String username = request.getUsername()
                .trim()
                .toLowerCase(Locale.ROOT);

        String email = request.getEmail()
                .trim()
                .toLowerCase(Locale.ROOT);

        // בדיקת שם משתמש כפול
        if (userRepository.existsByUsernameIgnoreCase(username)) {
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT,
                    "שם המשתמש כבר קיים במערכת"
            );
        }

        // בדיקת כתובת מייל כפולה
        if (userRepository.existsByEmailIgnoreCase(email)) {
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT,
                    "כתובת המייל כבר קיימת במערכת"
            );
        }

        User user = new User();

        user.setFullName(request.getFullName().trim());
        user.setUsername(username);
        user.setEmail(email);

        // גיבוב הסיסמה לפני השמירה
        user.setPasswordHash(
                passwordEncoder.encode(request.getPassword())
        );

        user.setRole(request.getRole());
        user.setActive(true);

        User savedUser = userRepository.save(user);

        return toResponseDTO(savedUser);
    }

    // המרת User ל-DTO בטוח להחזרה
    private UserResponseDTO toResponseDTO(User user) {

        return new UserResponseDTO(
                user.getId(),
                user.getFullName(),
                user.getUsername(),
                user.getEmail(),
                user.getRole(),
                user.isActive(),
                user.getCreatedAt()
        );
    }
}
