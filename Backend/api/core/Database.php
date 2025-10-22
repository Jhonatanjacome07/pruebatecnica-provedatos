<?php
class Database {
    private $host;
    private $db;
    private $user;
    private $pass;
    private $conn;

    public function __construct($config = []) {
        $this->host = $config['host'] ?? 'localhost';
        $this->db   = $config['db'] ?? 'prueba_tecnica_db';
        $this->user = $config['user'] ?? 'root';
        $this->pass = $config['pass'] ?? '';
    }

    public function getConnection() {
        try {
            $this->conn = new PDO(
                "mysql:host={$this->host};dbname={$this->db};charset=utf8",
                $this->user,
                $this->pass
            );
            $this->conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
            return $this->conn;
        } catch (PDOException $e) {
            throw new Exception("Error de conexión: " . $e->getMessage());
        }
    }
}