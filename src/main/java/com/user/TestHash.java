package com.user;

import org.mindrot.jbcrypt.BCrypt;

public class TestHash {
    public static void main(String[] args) {
        String hash = "$2a$10$btolEYHUl3hmm34QA/.yneATZI4GjUXTXjoVNFAAqnyoLI7UpERFO";
        boolean match = BCrypt.checkpw("admin123", hash);
        System.out.println("Does admin123 match hash? " + match);
        
        System.out.println("Trying new hash: " + BCrypt.hashpw("admin123", BCrypt.gensalt()));
    }
}
