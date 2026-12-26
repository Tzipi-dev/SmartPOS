
package SmartPOS_Server.config;

import SmartPOS_Server.models.User;
import SmartPOS_Server.models.UserRole;
import SmartPOS_Server.repositories.UserRepository;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.crypto.password.PasswordEncoder;

@Configuration
public class AdminInitializer {

    @Bean
    CommandLineRunner initializeAdmin(
            UserRepository userRepository,
            PasswordEncoder passwordEncoder,
            @Value("${app.admin.username:}") String username,
            @Value("${app.admin.email:}") String email,
            @Value("${app.admin.password:}") String password,
            @Value("${app.admin.full-name:מנהל מערכת}") String fullName
    ) {
        return args -> {

            if (userRepository.count() > 0) {
                return;
            }

            if (username.isBlank() || email.isBlank() || password.isBlank()) {
                throw new IllegalStateException(
                        "יש להגדיר פרטי ADMIN ראשוני לפני הפעלת המערכת"
                );
            }

            User admin = new User();
            admin.setFullName(fullName);
            admin.setUsername(username.trim().toLowerCase());
            admin.setEmail(email.trim().toLowerCase());
            admin.setPasswordHash(passwordEncoder.encode(password));
            admin.setRole(UserRole.ADMIN);
            admin.setActive(true);

            userRepository.save(admin);

            System.out.println("Initial ADMIN user created successfully.");
        };
    }
}
