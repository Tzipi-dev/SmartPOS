
package SmartPOS_Server.services;

import SmartPOS_Server.dtos.LoginRequestDTO;
import SmartPOS_Server.dtos.LoginResponseDTO;
import SmartPOS_Server.models.UserPrincipal;

import org.springframework.http.HttpStatus;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

@Service
public class AuthService {

    private final AuthenticationManager authenticationManager;
    private final JwtService jwtService;

    public AuthService(
            AuthenticationManager authenticationManager,
            JwtService jwtService
    ) {
        this.authenticationManager = authenticationManager;
        this.jwtService = jwtService;
    }

    public LoginResponseDTO login(LoginRequestDTO request) {

        try {
            var authentication = authenticationManager.authenticate(
                    UsernamePasswordAuthenticationToken.unauthenticated(
                            request.getLogin().trim(),
                            request.getPassword()
                    )
            );

            UserPrincipal user =
                    (UserPrincipal) authentication.getPrincipal();

            String token = jwtService.generateToken(user);

            return new LoginResponseDTO(
                    token,
                    "Bearer",
                    jwtService.getExpirationInSeconds(),
                    user.getId(),
                    user.getUsername(),
                    user.getRole().name()
            );

        } catch (AuthenticationException exception) {

            throw new ResponseStatusException(
                    HttpStatus.UNAUTHORIZED,
                    "שם המשתמש או הסיסמה אינם נכונים"
            );
        }
    }
}
