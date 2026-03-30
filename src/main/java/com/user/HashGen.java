package com.user;
import org.mindrot.jbcrypt.BCrypt;
import java.io.PrintWriter;

public class HashGen {
    public static void main(String[] args) {
        try {
            String hash = BCrypt.hashpw("admin123", BCrypt.gensalt());
            PrintWriter writer = new PrintWriter("hash.txt", "UTF-8");
            writer.println(hash);
            writer.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
