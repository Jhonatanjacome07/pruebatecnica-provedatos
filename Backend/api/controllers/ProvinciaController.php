<?php
require_once __DIR__ . '/../models/Provincia.php'; 

class ProvinciaController {
    private $db;
    private $provincia;

    public function __construct($db) {
        $this->db = $db;
        $this->provincia = new Provincia($db);
    }

    // Método para la URL: /provincias/listar
    public function listar() {
        $stmt = $this->provincia->getAll();
        $num = $stmt->rowCount();

        if ($num > 0) {
            $provincias_arr = array();
            $provincias_arr["provincias"] = array(); 

            while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
                extract($row);
                $provincia_item = array(
                    "id" => $id_provincia,
                    "nombre" => $nombre_provincia
                );
                array_push($provincias_arr["provincias"], $provincia_item);
            }
            
            http_response_code(200);
            echo json_encode($provincias_arr);
        } else {
            http_response_code(404);
            echo json_encode(array("mensaje" => "No se encontraron provincias."));
        }
    }

    // método por defecto si solo se llama /provincias
    public function index() {
        $this->listar();
    }
}
?>