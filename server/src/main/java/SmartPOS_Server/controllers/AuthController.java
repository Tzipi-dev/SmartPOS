
package SmartPOS_Server.controllers;

import SmartPOS_Server.dtos.LoginRequestDTO;
import SmartPOS_Server.dtos.LoginResponseDTO;
import SmartPOS_Server.services.AuthService;

import jakarta.validation.Valid;

import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final AuthService authService;

    public AuthController(AuthService authService) {
        this.authService = authService;
    }

    @PostMapping("/login")
    public LoginResponseDTO login(
            @Valid @RequestBody LoginRequestDTO request
    ) {
        return authService.login(request);
    }
}
