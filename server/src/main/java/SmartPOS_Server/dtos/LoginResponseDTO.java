
package SmartPOS_Server.dtos;

public class LoginResponseDTO {

    private String token;
    private String tokenType;
    private long expiresInSeconds;
    private String userId;
    private String username;
    private String role;

    public LoginResponseDTO(
            String token,
            String tokenType,
            long expiresInSeconds,
            String userId,
            String username,
            String role
    ) {
        this.token = token;
        this.tokenType = tokenType;
        this.expiresInSeconds = expiresInSeconds;
        this.userId = userId;
        this.username = username;
        this.role = role;
    }

    public String getToken() {
        return token;
    }

    public String getTokenType() {
        return tokenType;
    }

    public long getExpiresInSeconds() {
        return expiresInSeconds;
    }

    public String getUserId() {
        return userId;
    }

    public String getUsername() {
        return username;
    }

    public String getRole() {
        return role;
    }
}
