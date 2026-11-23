
package SmartPOS_Server.dtos;

import SmartPOS_Server.models.UserRole;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

public class CreateUserRequestDTO {

    @NotBlank(message = "שם מלא הוא שדה חובה")
    private String fullName;

    @NotBlank(message = "שם משתמש הוא שדה חובה")
    @Size(min = 3, max = 30, message = "שם המשתמש חייב להכיל בין 3 ל-30 תווים")
    private String username;

    @NotBlank(message = "כתובת מייל היא שדה חובה")
    @Email(message = "כתובת המייל אינה תקינה")
    private String email;

    @NotBlank(message = "סיסמה היא שדה חובה")
    @Size(min = 8, message = "הסיסמה חייבת להכיל לפחות 8 תווים")
    private String password;

    @NotNull(message = "יש לבחור תפקיד למשתמש")
    private UserRole role;

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public UserRole getRole() {
        return role;
    }

    public void setRole(UserRole role) {
        this.role = role;
    }
}
