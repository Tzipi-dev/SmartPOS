
package SmartPOS_Server.repositories;

import SmartPOS_Server.models.User;
import org.springframework.data.mongodb.repository.MongoRepository;

import java.util.Optional;

public interface UserRepository extends MongoRepository<User, String> {

    // חיפוש משתמש לפי שם משתמש או כתובת מייל
    Optional<User> findByUsernameIgnoreCaseOrEmailIgnoreCase(
            String username,
            String email
    );

    // בדיקה אם שם המשתמש כבר קיים
    boolean existsByUsernameIgnoreCase(String username);

    // בדיקה אם כתובת המייל כבר קיימת
    boolean existsByEmailIgnoreCase(String email);
}
