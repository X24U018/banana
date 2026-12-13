package boarbanana.dto;

import java.io.Serializable;
import java.time.LocalDateTime;

public class BoarBANANADTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private String username;
    private String email;
    private String password;
    private String bio;
    private LocalDateTime createdAt;

    public BoarBANANADTO() {
        this.createdAt = LocalDateTime.now();
        this.bio = "まだ自己紹介は未設定です。";
    }

    public BoarBANANADTO(String username, String email, String password) {
        this();
        this.username = username;
        this.email = email;
        this.password = password;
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

    public String getBio() {
        return bio;
    }

    public void setBio(String bio) {
        this.bio = bio == null ? "まだ自己紹介は未設定です。" : bio;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }
}