
package SmartPOS_Server.services;

import SmartPOS_Server.models.User;
import SmartPOS_Server.models.UserPrincipal;
import SmartPOS_Server.repositories.UserRepository;

import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.Locale;

@Service
public class CustomUserDetailsService implements UserDetailsService {

    private final UserRepository userRepository;

    public CustomUserDetailsService(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    @Override
    public UserDetails loadUserByUsername(String login)
            throws UsernameNotFoundException {

        String normalizedLogin = login.trim().toLowerCase(Locale.ROOT);

        User user = userRepository
                .findByUsernameIgnoreCaseOrEmailIgnoreCase(
                        normalizedLogin,
                        normalizedLogin
                )
                .orElseThrow(() ->
                        new UsernameNotFoundException(
                                "פרטי ההתחברות אינם נכונים"
                        )
                );

        return new UserPrincipal(user);
    }
}
