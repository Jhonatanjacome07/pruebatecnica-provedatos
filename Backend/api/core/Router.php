<?php
class Router {
    private $db;

    public function __construct($db) {
        $this->db = $db;
    }

    public function handleRequest($url) {
        $urlParts = explode('/', filter_var(rtrim($url, '/'), FILTER_SANITIZE_URL));

        // 1. Obtener el Controlador
        $controllerName = ucfirst($urlParts[0] ?? 'Default') . 'Controller';
        $controllerFile = __DIR__ . '/../controllers/' . $controllerName . '.php';

        if (!file_exists($controllerFile)) {
            // Si la URL está vacía (ruta raíz), mostramos el mensaje de éxito
            if ($controllerName == 'DefaultController' || $controllerName == 'Controller') {
                http_response_code(200);
                echo json_encode(["status" => "success", "mensaje" => "API conectada y BD lista."]);
                return;
            }
            throw new Exception("Ruta no encontrada. Controlador no existe: $controllerName");
        }

        require_once $controllerFile;

        // 2. Obtener el Método
        $methodName = $urlParts[1] ?? 'index'; // 'index' es el método por defecto

        // 3. Obtener los Parámetros (ej. "empleados/editar/007J")
        $params = array_slice($urlParts, 2);

        // 4. Crear instancia y llamar al método
        $controller = new $controllerName($this->db); 

        if (!method_exists($controller, $methodName)) {
            throw new Exception("Método no encontrado: $methodName en $controllerName");
        }

        call_user_func_array([$controller, $methodName], $params);
    }
}
?>