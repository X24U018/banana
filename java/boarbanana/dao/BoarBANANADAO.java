package boarbanana.dao;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

import boarbanana.dto.BoarBANANADTO;

public class BoarBANANADAO {

    private static final Map<String, BoarBANANADTO> USER_STORE = new ConcurrentHashMap<>();

    static {
        BoarBANANADTO admin = new BoarBANANADTO("admin", "admin@boarbanana.jp", "password123");
        admin.setBio("Boar-BANANAの管理者です。プロジェクトとコミュニティを支えています。");
        USER_STORE.put(normalizeEmail(admin.getEmail()), admin);
    }

    private BoarBANANADAO() {
    }

    public static BoarBANANADTO findByEmail(String email) {
        if (email == null || email.trim().isEmpty()) {
            return null;
        }
        return USER_STORE.get(normalizeEmail(email));
    }

    public static boolean existsEmail(String email) {
        return findByEmail(email) != null;
    }

    public static BoarBANANADTO saveUser(BoarBANANADTO user) {
        if (user == null || user.getEmail() == null || user.getEmail().trim().isEmpty()) {
            throw new IllegalArgumentException("メールアドレスが未入力です。");
        }
        USER_STORE.put(normalizeEmail(user.getEmail()), user);
        return user;
    }

    public static BoarBANANADTO updateUserProfile(String email, String username, String bio) {
        BoarBANANADTO user = findByEmail(email);
        if (user == null) {
            return null;
        }
        if (username != null && !username.trim().isEmpty()) {
            user.setUsername(username.trim());
        }
        if (bio != null) {
            user.setBio(bio.trim().isEmpty() ? "まだ自己紹介は未設定です。" : bio.trim());
        }
        USER_STORE.put(normalizeEmail(user.getEmail()), user);
        return user;
    }

    private static String normalizeEmail(String email) {
        return email == null ? "" : email.trim().toLowerCase();
    }
}