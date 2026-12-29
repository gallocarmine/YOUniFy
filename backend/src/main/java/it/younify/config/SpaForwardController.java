package it.younify.config;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class SpaForwardController {

    @GetMapping(value = {
            "/login",
            "/auth",
            "/2fa",
            "/logout",
            "/thread",
            "/thread/{id}",
            "/events",
            "/match",
            "/profile",
            "/notifications"
    })
    public String forwardToIndex() {
        return "forward:/index.html";
    }
}
