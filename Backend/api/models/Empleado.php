<?php
class Empleado {
    private $conn;
    private $table_name = "Empleado";

    // Propiedades del Empleado
    public $codigo_empleado;
    public $nombres;
    public $apellidos;
    public $cedula;
    public $id_provincia_personal;
    public $fecha_nacimiento;
    public $email;
    public $observaciones_personales;
    public $fotografia;
    public $fecha_ingreso;
    public $cargo;
    public $departamento;
    public $id_provincia_laboral;
    public $sueldo;
    public $jornada_parcial;
    public $observaciones_laborales;
    public $status;

    public function __construct($db) {
        $this->conn = $db;
    }

    // --- Método para CREAR un nuevo empleado ---
    public function create() {
        $query = "INSERT INTO " . $this->table_name . " SET
                    codigo_empleado = :codigo_empleado,
                    nombres = :nombres,
                    apellidos = :apellidos,
                    cedula = :cedula,
                    id_provincia_personal = :id_provincia_personal,
                    fecha_nacimiento = :fecha_nacimiento,
                    email = :email,
                    observaciones_personales = :observaciones_personales,
                    fotografia = :fotografia,
                    fecha_ingreso = :fecha_ingreso,
                    cargo = :cargo,
                    departamento = :departamento,
                    id_provincia_laboral = :id_provincia_laboral,
                    sueldo = :sueldo,
                    jornada_parcial = :jornada_parcial,
                    observaciones_laborales = :observaciones_laborales,
                    status = 'VIGENTE'"; // Status por defecto

        $stmt = $this->conn->prepare($query);

        // Limpieza de datos
        $this->codigo_empleado = htmlspecialchars(strip_tags($this->codigo_empleado));
        $this->nombres = htmlspecialchars(strip_tags($this->nombres));
        $this->apellidos = htmlspecialchars(strip_tags($this->apellidos));
        $this->cedula = htmlspecialchars(strip_tags($this->cedula));
        $this->email = htmlspecialchars(strip_tags($this->email));
        $this->cargo = htmlspecialchars(strip_tags($this->cargo));
        $this->departamento = htmlspecialchars(strip_tags($this->departamento));

        // Enlazar los valores
        $stmt->bindParam(":codigo_empleado", $this->codigo_empleado);
        $stmt->bindParam(":nombres", $this->nombres);
        $stmt->bindParam(":apellidos", $this->apellidos);
        $stmt->bindParam(":cedula", $this->cedula);
        $stmt->bindParam(":email", $this->email);
        $stmt->bindParam(":cargo", $this->cargo);
        $stmt->bindParam(":departamento", $this->departamento);

        // Manejo de valores que pueden ser NULL o vacíos
        $stmt->bindParam(":id_provincia_personal", $this->id_provincia_personal);
        $stmt->bindParam(":fecha_nacimiento", $this->fecha_nacimiento);
        $stmt->bindParam(":observaciones_personales", $this->observaciones_personales);
        $stmt->bindParam(":fotografia", $this->fotografia);
        $stmt->bindParam(":fecha_ingreso", $this->fecha_ingreso);
        $stmt->bindParam(":id_provincia_laboral", $this->id_provincia_laboral);
        $stmt->bindParam(":sueldo", $this->sueldo);
        $stmt->bindParam(":jornada_parcial", $this->jornada_parcial);
        $stmt->bindParam(":observaciones_laborales", $this->observaciones_laborales);

        try {
            if ($stmt->execute()) {
                return true;
            }
        } catch (PDOException $e) {
            // Capturar error (ej. Cédula duplicada)
            throw new Exception("Error al crear empleado: " . $e->getMessage());
        }
        return false;
    }

    public function getAll($nombre = null, $codigo = null) {
        // Base de la consulta
        $query = "SELECT codigo_empleado, nombres, apellidos, status 
                  FROM " . $this->table_name;
        
        $whereClauses = []; 
        $params = []; 

        // Añadir filtro por nombre
        if ($nombre !== null && $nombre !== '') {
            $whereClauses[] = "(nombres LIKE :nombre OR apellidos LIKE :nombre)";
            $params[':nombre'] = '%' . $nombre . '%'; 
        }

        // Añadir filtro por código
        if ($codigo !== null && $codigo !== '') {
             $whereClauses[] = "codigo_empleado = :codigo";
             $params[':codigo'] = $codigo;
        }

        // Unir las cláusulas WHERE si existen
        if (!empty($whereClauses)) {
            $query .= " WHERE " . implode(" AND ", $whereClauses);
        }

        // Ordenar y Limitar (¡UNA SOLA VEZ!)
        $query .= " ORDER BY apellidos, nombres LIMIT 20"; 

       
        // Preparar y ejecutar
        $stmt = $this->conn->prepare($query);

        foreach ($params as $key => $value) {
            // Usamos bindValue para evitar problemas con LIKE y bindParam
            $stmt->bindValue($key, $value); 
        }

        $stmt->execute();
        return $stmt;
    }
    
    // --- Método para LEER UNO (para Editar) ---
    public function getOne($codigo) {
         $query = "SELECT * FROM " . $this->table_name . " WHERE codigo_empleado = ? LIMIT 0,1";

        $stmt = $this->conn->prepare($query);
        $stmt->bindParam(1, $codigo);
        $stmt->execute();

        $row = $stmt->fetch(PDO::FETCH_ASSOC);

        if($row) {
            // Asignar valores a las propiedades del objeto
            $this->codigo_empleado = $row['codigo_empleado'];
            $this->nombres = $row['nombres'];
            $this->apellidos = $row['apellidos'];
            $this->cedula = $row['cedula'];
            $this->id_provincia_personal = $row['id_provincia_personal'];
            $this->fecha_nacimiento = $row['fecha_nacimiento'];
            $this->email = $row['email'];
            $this->observaciones_personales = $row['observaciones_personales'];
            $this->fotografia = $row['fotografia'];
            $this->fecha_ingreso = $row['fecha_ingreso'];
            $this->cargo = $row['cargo'];
            $this->departamento = $row['departamento'];
            $this->id_provincia_laboral = $row['id_provincia_laboral'];
            $this->sueldo = $row['sueldo'];
            $this->jornada_parcial = $row['jornada_parcial'];
            $this->observaciones_laborales = $row['observaciones_laborales'];
            $this->status = $row['status'];
            return true;
        }
        return false;
    }
    // --- Método para ACTUALIZAR un empleado ---
    public function update($codigo) {
        $query = "UPDATE " . $this->table_name . " SET
                    nombres = :nombres,
                    apellidos = :apellidos,
                    cedula = :cedula,
                    id_provincia_personal = :id_provincia_personal,
                    fecha_nacimiento = :fecha_nacimiento,
                    email = :email,
                    observaciones_personales = :observaciones_personales,
                    fotografia = :fotografia,
                    fecha_ingreso = :fecha_ingreso,
                    cargo = :cargo,
                    departamento = :departamento,
                    id_provincia_laboral = :id_provincia_laboral,
                    sueldo = :sueldo,
                    jornada_parcial = :jornada_parcial,
                    observaciones_laborales = :observaciones_laborales,
                    status = :status
                WHERE
                    codigo_empleado = :codigo_empleado";

        $stmt = $this->conn->prepare($query);

        // Limpieza de datos
        $this->nombres = htmlspecialchars(strip_tags($this->nombres));
        $this->apellidos = htmlspecialchars(strip_tags($this->apellidos));
        $this->cedula = htmlspecialchars(strip_tags($this->cedula));
        $this->email = htmlspecialchars(strip_tags($this->email));
        $this->cargo = htmlspecialchars(strip_tags($this->cargo));
        $this->departamento = htmlspecialchars(strip_tags($this->departamento));
        $codigo = htmlspecialchars(strip_tags($codigo));

        // Enlazar los valores
        $stmt->bindParam(":nombres", $this->nombres);
        $stmt->bindParam(":apellidos", $this->apellidos);
        $stmt->bindParam(":cedula", $this->cedula);
        $stmt->bindParam(":email", $this->email);
        $stmt->bindParam(":cargo", $this->cargo);
        $stmt->bindParam(":departamento", $this->departamento);
        $stmt->bindParam(":status", $this->status);

        $stmt->bindParam(":id_provincia_personal", $this->id_provincia_personal);
        $stmt->bindParam(":fecha_nacimiento", $this->fecha_nacimiento);
        $stmt->bindParam(":observaciones_personales", $this->observaciones_personales);
        $stmt->bindParam(":fotografia", $this->fotografia);
        $stmt->bindParam(":fecha_ingreso", $this->fecha_ingreso);
        $stmt->bindParam(":id_provincia_laboral", $this->id_provincia_laboral);
        $stmt->bindParam(":sueldo", $this->sueldo);
        $stmt->bindParam(":jornada_parcial", $this->jornada_parcial);
        $stmt->bindParam(":observaciones_laborales", $this->observaciones_laborales);
        
        // El código del WHERE
        $stmt->bindParam(":codigo_empleado", $codigo);

        try {
            if ($stmt->execute()) {
                return true;
            }
        } catch (PDOException $e) {
            // Capturar error (ej. Cédula duplicada)
            throw new Exception("Error al actualizar empleado: " . $e->getMessage());
        }
        return false;
    }


    
    // --- Método para el REPORTE GENERAL ---
    // --- Método para el REPORTE GENERAL ---
public function getReportData($orderBy = 'apellidos', $orderDir = 'ASC', $fechaInicio = null, $fechaFin = null) {
    // Lista de columnas válidas para ordenar (previene inyección SQL)
    $columnasValidas = [
        'NOMBRE' => 'apellidos', 'apellidos' => 'apellidos',
        'RUC_CEDULA' => 'cedula', 'cedula' => 'cedula',
        'CODIGO' => 'codigo_empleado', 'codigo_empleado' => 'codigo_empleado',
        'DIRECCION' => 'apellidos',
        'TELEFONO' => 'apellidos', 
        'DIVISION' => 'apellidos', 
        'DEPARTAMENTO' => 'departamento', 'departamento' => 'departamento',
        'SECCION' => 'apellidos', 
        'CARGO' => 'cargo', 'cargo' => 'cargo',
        'FEC_ING' => 'fecha_ingreso', 'fecha_ingreso' => 'fecha_ingreso',
        'STATUS' => 'status', 'status' => 'status',
        'SUELDO' => 'sueldo', 'sueldo' => 'sueldo',
        'DISCAPACIDAD' => 'apellidos', 
        'EMAIL' => 'email', 'email' => 'email',
        'CATEGORIA' => 'apellidos', 
        'ESTADO_CIVIL' => 'apellidos', 
        'TIPO_SANGRE' => 'apellidos', 
        'PROVINCIA' => 'provincia_nombre', 'provincia_nombre' => 'provincia_nombre'
    ];

    // Validar columna de ordenamiento
    $columnaOrden = $columnasValidas[strtoupper($orderBy)] ?? 'apellidos';

    // Validar dirección de ordenamiento
    $direccionOrden = (strtoupper($orderDir) === 'DESC') ? 'DESC' : 'ASC';

    $query = "SELECT
                e.nombres,
                e.apellidos,
                e.cedula,
                e.codigo_empleado,
                '' AS direccion,
                '' AS telefono,
                '' AS division,
                e.departamento,
                '' AS seccion,
                e.cargo,
                e.fecha_ingreso,
                e.status,
                e.sueldo,
                'N' AS con_discapacidad,
                e.email,
                '' AS categoria,
                '' AS estado_civil,
                '' AS tipo_sangre,
                p.nombre_provincia AS provincia_nombre
            FROM
                " . $this->table_name . " AS e
            LEFT JOIN
                Provincia AS p ON e.id_provincia_laboral = p.id_provincia
            WHERE 1=1"; // Condición siempre verdadera para facilitar añadir más filtros

    if ($fechaInicio !== null && $fechaInicio !== '') {
        $query .= " AND e.fecha_ingreso >= :fechaInicio";

    }
    if ($fechaFin !== null && $fechaFin !== '') {
        $query .= " AND e.fecha_ingreso <= :fechaFin";
    }
    $query .= " ORDER BY " . $columnaOrden . " " . $direccionOrden;
    $stmt = $this->conn->prepare($query);

    if ($fechaInicio !== null && $fechaInicio !== '') {
        $stmt->bindParam(':fechaInicio', $fechaInicio);
    }
    if ($fechaFin !== null && $fechaFin !== '') {
        $stmt->bindParam(':fechaFin', $fechaFin);
    }

    $stmt->execute();
    return $stmt;
}
}

?>