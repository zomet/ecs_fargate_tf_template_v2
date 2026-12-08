import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpServer;

import java.io.IOException;
import java.net.InetSocketAddress;
import java.nio.charset.StandardCharsets;

public class Main {

    public static void main(String[] args) throws IOException {
        var server = HttpServer.create(
                new InetSocketAddress("0.0.0.0", 8080),
                0
        );

        server.createContext("/", exchange -> {
            String path = exchange.getRequestURI().getPath();

            if (!"GET".equals(exchange.getRequestMethod())) {
                exchange.getResponseHeaders().set("Allow", "GET");
                respond(exchange, 405, "{\"error\":\"method_not_allowed\"}");
                return;
            }

            switch (path) {
                case "/" -> respond(
                        exchange,
                        200,
                        "{\"message\":\"ECS ARM64 demo OK\"}"
                );
                case "/health" -> respond(
                        exchange,
                        200,
                        "{\"status\":\"UP\"}"
                );
                default -> respond(
                        exchange,
                        404,
                        "{\"error\":\"not_found\"}"
                );
            }
        });

        Runtime.getRuntime().addShutdownHook(new Thread(() -> {
            System.out.println("Stopping HTTP server");
            server.stop(5);
        }));

        server.start();

        System.out.printf(
                "HTTP server started on port 8080; architecture=%s%n",
                System.getProperty("os.arch")
        );
    }

    private static void respond(
            HttpExchange exchange,
            int status,
            String body
    ) throws IOException {
        byte[] bytes = body.getBytes(StandardCharsets.UTF_8);

        exchange.getResponseHeaders().set(
                "Content-Type",
                "application/json; charset=utf-8"
        );

        try {
            exchange.sendResponseHeaders(status, bytes.length);

            try (var output = exchange.getResponseBody()) {
                output.write(bytes);
            }
        } finally {
            exchange.close();
        }
    }
}
