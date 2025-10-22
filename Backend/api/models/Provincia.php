<?php
class Provincia {
    private $conn;
    private $table_name = "Provincia";

    public function __construct($db) {
        $this->conn = $db;
    }

    // Método para leer todas las provincias
    public function getAll() {
        $query = "SELECT id_provincia, nombre_provincia 
                  FROM " . $this->table_name . " 
                  ORDER BY nombre_provincia ASC";
        
        $stmt = $this->conn->prepare($query);
        $stmt->execute();
        return $stmt;
    }
}
?>