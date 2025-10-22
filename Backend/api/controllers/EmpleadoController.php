<?php
// Cargar el modelo
require_once __DIR__ . '/../models/Empleado.php';

class EmpleadoController {
    private $db;
    private $empleado;

    public function __construct($db) {
        $this->db = $db;
        $this->empleado = new Empleado($db);
    }

    // Función para subir una foto a la base de datos
 
    private function manejarSubidaArchivo($codigoEmpleado) {
        if (isset($_FILES['archivoFoto']) && $_FILES['archivoFoto']['error'] == UPLOAD_ERR_OK) {
            $archivoTemporal = $_FILES['archivoFoto']['tmp_name'];
            $nombreArchivo = basename($_FILES['archivoFoto']['name']);
            $extension = strtolower(pathinfo($nombreArchivo, PATHINFO_EXTENSION));
            $permitidas = array('jpg', 'jpeg', 'png', 'gif');
            if (!in_array($extension, $permitidas)) {
                throw new Exception("Error: Solo se permiten archivos JPG, JPEG, PNG o GIF.");
            }
            if ($_FILES['archivoFoto']['size'] > 5000000) { // Límite de 5MB
                throw new Exception("Error: El archivo es demasiado grande (máximo 5MB).");
            }
            $directorioUploads = __DIR__ . '/../../uploads/';
            if (!is_dir($directorioUploads)) {
                if (!mkdir($directorioUploads, 0777, true)) {
                    throw new Exception("Error: No se pudo crear el directorio de uploads.");
                }
            }
            if (!is_writable($directorioUploads)) {
                 chmod($directorioUploads, 0777); 
                 if(!is_writable($directorioUploads)){
                     throw new Exception("Error: El directorio de uploads no tiene permisos de escritura.");
                 }
            }
            $nuevoNombreArchivo = $codigoEmpleado . '.' . $extension;
            $rutaDestino = $directorioUploads . $nuevoNombreArchivo;
            if (move_uploaded_file($archivoTemporal, $rutaDestino)) {
                return 'uploads/' . $nuevoNombreArchivo;
            } else {
                $error = error_get_last();
                throw new Exception("Error al mover el archivo subido: " . ($error['message'] ?? 'Error desconocido'));
            }
        }
        return null;
    }
    // Crear un empleado
    public function crear() {
        $data = $_POST;
        // 2. Validamos que los campos obligatorios estén completos
        if (empty($data['nombres']) || empty($data['apellidos']) || empty($data['cedula'])) {
            http_response_code(400);
            echo json_encode(array("mensaje" => "Nombres, apellidos y cédula son obligatorios."));
            return;
        }
        if (!preg_match('/^[0-9]{10}$/', $data['cedula'])) {
            http_response_code(400);
            echo json_encode(array("mensaje" => "La cédula debe contener exactamente 10 números."));
            return;
        }
        if (!empty($data['email']) && !filter_var($data['email'], FILTER_VALIDATE_EMAIL)) {
            http_response_code(400);
            echo json_encode(array("mensaje" => "El formato del correo electrónico no es válido."));
            return;
        }

        // 3. Generamos el código del empleado basado en cédula y nombre
        $codigoGenerado = substr($data['cedula'], 0, 4) . strtoupper(substr($data['nombres'], 0, 1));
        $this->empleado->codigo_empleado = $codigoGenerado;

        // 4. Procesamos la foto si el usuario subió una
        try {
            $rutaFotoGuardada = $this->manejarSubidaArchivo($codigoGenerado);
            $this->empleado->fotografia = $rutaFotoGuardada; // Guarda la ruta o null
        } catch (Exception $e) {
            http_response_code(400);
            echo json_encode(array("mensaje" => $e->getMessage()));
            return;
        }
        // 5. Asignar y transformar resto de datos
        $this->empleado->nombres = strtoupper($data['nombres']);
        $this->empleado->apellidos = strtoupper($data['apellidos']);
        $this->empleado->cedula = $data['cedula'];
        $this->empleado->email = $data['email'];
        $this->empleado->cargo = !empty($data['cargo']) ? strtoupper($data['cargo']) : null;
        $this->empleado->departamento = !empty($data['departamento']) ? strtoupper($data['departamento']) : null;
        $this->empleado->id_provincia_personal = !empty($data['provincia_personal']) ? $data['provincia_personal'] : null;
        $this->empleado->fecha_nacimiento = !empty($data['fecha_nacimiento']) ? $data['fecha_nacimiento'] : null;
        $this->empleado->observaciones_personales = !empty($data['obs_personal']) ? $data['obs_personal'] : null;
        $this->empleado->fecha_ingreso = !empty($data['fecha_ingreso']) ? $data['fecha_ingreso'] : null;
        $this->empleado->id_provincia_laboral = !empty($data['provincia_laboral']) ? $data['provincia_laboral'] : null;
        $this->empleado->sueldo = !empty($data['sueldo']) ? $data['sueldo'] : null;
        $this->empleado->jornada_parcial = !empty($data['jornada_parcial']) ? $data['jornada_parcial'] : 'No';
        $this->empleado->observaciones_laborales = !empty($data['obs_laboral']) ? $data['obs_laboral'] : null;
        // status se asigna por defecto en el modelo

        // 6. Intentar crear
        try {
            if ($this->empleado->create()) {
                http_response_code(201);
                echo json_encode(array("mensaje" => "Empleado creado exitosamente.", "codigo" => $this->empleado->codigo_empleado));
            } else {
                http_response_code(503);
                echo json_encode(array("mensaje" => "No se pudo crear el empleado."));
            }
        } catch (Exception $e) {
             if (strpos($e->getMessage(), '1062') !== false) { // Error de duplicado
                 http_response_code(409);
                 echo json_encode(array("mensaje" => "Error: La cédula o el código de empleado ya existen."));
            } else {
                 http_response_code(503);
                 echo json_encode(array("mensaje" => "Error BD: " . $e->getMessage()));
            }
        }
    }
   //Actualizar DATOS
    public function actualizar($codigo) {
        // 1. Obtener datos (Ahora de $_POST)
        $data = $_POST;

        // 2. Validaciones (Usando $data['campo'])
        if (empty($data['nombres']) || empty($data['apellidos']) || empty($data['cedula'])) { /*...*/ return; }
        if (!preg_match('/^[0-9]{10}$/', $data['cedula'])) { /*...*/ return; }
        if (!empty($data['email']) && !filter_var($data['email'], FILTER_VALIDATE_EMAIL)) { /*...*/ return; }

        // 3. Cargar datos existentes para no perder la foto si no se sube una nueva
        $fotoActual = null;
        if ($this->empleado->getOne($codigo)) {
            $fotoActual = $this->empleado->fotografia; // Guardamos la ruta de la foto actual
        } else {
             http_response_code(404);
             echo json_encode(array("mensaje" => "Empleado no encontrado para actualizar."));
             return;
        }

        // 4. Manejar subida de archivo
        $rutaFotoGuardada = null;
        try {
            $rutaFotoGuardada = $this->manejarSubidaArchivo($codigo); // Usa el código existente
        } catch (Exception $e) {
            http_response_code(400);
            echo json_encode(array("mensaje" => $e->getMessage()));
            return;
        }

        // 5. Asignar y transformar datos
        $this->empleado->nombres = strtoupper($data['nombres']);
        $this->empleado->apellidos = strtoupper($data['apellidos']);
        $this->empleado->cedula = $data['cedula'];
        $this->empleado->email = $data['email'];
        $this->empleado->cargo = !empty($data['cargo']) ? strtoupper($data['cargo']) : null;
        $this->empleado->departamento = !empty($data['departamento']) ? strtoupper($data['departamento']) : null;
        $this->empleado->id_provincia_personal = !empty($data['provincia_personal']) ? $data['provincia_personal'] : null;
        $this->empleado->fecha_nacimiento = !empty($data['fecha_nacimiento']) ? $data['fecha_nacimiento'] : null;
        $this->empleado->observaciones_personales = !empty($data['obs_personal']) ? $data['obs_personal'] : null;
        $this->empleado->fecha_ingreso = !empty($data['fecha_ingreso']) ? $data['fecha_ingreso'] : null;
        $this->empleado->id_provincia_laboral = !empty($data['provincia_laboral']) ? $data['provincia_laboral'] : null;
        $this->empleado->sueldo = !empty($data['sueldo']) ? $data['sueldo'] : null;
        $this->empleado->jornada_parcial = !empty($data['jornada_parcial']) ? $data['jornada_parcial'] : 'No';
        $this->empleado->observaciones_laborales = !empty($data['obs_laboral']) ? $data['obs_laboral'] : null;
        $this->empleado->status = !empty($data['status']) ? $data['status'] : 'VIGENTE'; // Permitir actualizar status

        // Asignar foto: la nueva si existe, si no, la que ya estaba
        $this->empleado->fotografia = ($rutaFotoGuardada !== null) ? $rutaFotoGuardada : $fotoActual;

        // 6. Intentar actualizar
        try {
            if ($this->empleado->update($codigo)) { // Pasa el código al modelo
                http_response_code(200);
                echo json_encode(array("mensaje" => "Empleado actualizado exitosamente."));
            } else {
                 // Esto podría pasar si el código no existe, aunque ya lo validamos antes
                http_response_code(503);
                echo json_encode(array("mensaje" => "No se pudo actualizar el empleado (posiblemente no se modificó nada o el código no existe)."));
            }
        } catch (Exception $e) {
             if (strpos($e->getMessage(), '1062') !== false) { // Cédula duplicada
                 http_response_code(409);
                 echo json_encode(array("mensaje" => "Error: La cédula ya está en uso por otro empleado."));
            } else {
                 http_response_code(503);
                 echo json_encode(array("mensaje" => "Error BD al actualizar: " . $e->getMessage()));
            }
        }
    }
   
    // --- Método para: /empleado/listar?nombre=...&codigo=... ---
    public function listar() {
        // Leer parámetros de la URL (si existen)
        $filtroNombre = $_GET['nombre'] ?? null;
        $filtroCodigo = $_GET['codigo'] ?? null;

        // Llamar al modelo pasándole los filtros
        $stmt = $this->empleado->getAll($filtroNombre, $filtroCodigo); 
        $num = $stmt->rowCount();

        if ($num > 0) {
            // ... (el resto de la función para crear el JSON no cambia) ...
             $empleados_arr = array();
             $empleados_arr["empleados"] = array(); 
             while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
                extract($row);
                $empleado_item = array(
                    "codigo" => $codigo_empleado,
                    "nombre_completo" => $apellidos . " " . $nombres, 
                    "status" => $status
                );
                array_push($empleados_arr["empleados"], $empleado_item);
            }
            http_response_code(200);
            echo json_encode($empleados_arr);
        } else {
            http_response_code(404); // Not Found (importante para que Angular sepa que no hay resultados)
            echo json_encode(array("mensaje" => "No se encontraron empleados con esos criterios."));
        }
    }

    public function obtenerUno($codigo) {
        if ($this->empleado->getOne($codigo)) {
            $empleado_data = array(
                "codigo_empleado" => $this->empleado->codigo_empleado,
                "nombres" => $this->empleado->nombres,
                "apellidos" => $this->empleado->apellidos,
                "cedula" => $this->empleado->cedula,
                "provincia_personal" => $this->empleado->id_provincia_personal,
                "fecha_nacimiento" => $this->empleado->fecha_nacimiento,
                "email" => $this->empleado->email,
                "obs_personal" => $this->empleado->observaciones_personales,
                "fotografia" => $this->empleado->fotografia,
                "fecha_ingreso" => $this->empleado->fecha_ingreso,
                "cargo" => $this->empleado->cargo,
                "departamento" => $this->empleado->departamento,
                "provincia_laboral" => $this->empleado->id_provincia_laboral,
                "sueldo" => $this->empleado->sueldo,
                "jornada_parcial" => $this->empleado->jornada_parcial,
                "obs_laboral" => $this->empleado->observaciones_laborales,
                "status" => $this->empleado->status
            );
            http_response_code(200);
            echo json_encode($empleado_data);
        } else {
            http_response_code(404);
            echo json_encode(array("mensaje" => "Empleado no encontrado."));
        }
    }
  
    public function index() {
        $this->listar();
    }

    // ---
    // Método para: /empleado/reporteGeneral?ordenarPor=NOMBRE&direccion=ASC
    // (Responde a peticiones GET)
    // ---
    public function reporteGeneral() {
    // Obtener parámetros
    $ordenarPor = $_GET['ordenarPor'] ?? 'apellidos';
    $direccion = $_GET['direccion'] ?? 'ASC';
    $fechaInicio = $_GET['fechaInicio'] ?? null;
    $fechaFin = $_GET['fechaFin'] ?? null;
    

    $stmt = $this->empleado->getReportData($ordenarPor, $direccion, $fechaInicio, $fechaFin);
    $num = $stmt->rowCount();
    
    if ($num > 0) {
        $reporte_arr = array();
        $reporte_arr["empleados"] = array();

        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            $item = array(
                "NOMBRE" => $row['apellidos'] . " " . $row['nombres'],
                "RUC_CEDULA" => $row['cedula'],
                "CODIGO" => $row['codigo_empleado'],
                "DIRECCION" => $row['direccion'],
                "TELEFONO" => $row['telefono'],
                "DIVISION" => $row['division'],
                "DEPARTAMENTO" => $row['departamento'],
                "SECCION" => $row['seccion'],
                "CARGO" => $row['cargo'],
                "FEC_ING" => $row['fecha_ingreso'],
                "STATUS" => $row['status'],
                "SUELDO" => number_format((float)$row['sueldo'], 2, '.', ''),
                "CON_DISCAPACIDAD" => $row['con_discapacidad'],
                "EMAIL" => $row['email'],
                "CATEGORIA" => $row['categoria'],
                "ESTADO_CIVIL" => $row['estado_civil'],
                "TIPO_SANGRE" => $row['tipo_sangre'],
                "PROVINCIA" => $row['provincia_nombre']
            );
            array_push($reporte_arr["empleados"], $item);
        }

        http_response_code(200);
        echo json_encode($reporte_arr);
        } else {
            http_response_code(404);
            // Mensaje más específico cuando hay filtros de fecha
            if ($fechaInicio || $fechaFin) {
                echo json_encode(array("mensaje" => "No se encontraron empleados en el rango de fechas especificado."));
            } else {
                echo json_encode(array("mensaje" => "No se encontraron empleados para el reporte."));
            }
        }
    }

    // Método para: /empleado/reporteIndividual/[codigo]
    // (Responde a peticiones GET)
    // ---
    public function reporteIndividual($codigo) {
        $stmt = $this->empleado->getReportData('apellidos', 'ASC'); // Obtenemos todos
        $empleadoEncontrado = null;

        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            // Buscamos el empleado con el código específico
            if ($row['codigo_empleado'] === $codigo) { 
                 $empleadoEncontrado = array(
                    "NOMBRE" => $row['apellidos'] . " " . $row['nombres'],
                    "RUC_CEDULA" => $row['cedula'],
                    "CODIGO" => $row['codigo_empleado'],
                    "DIRECCION" => $row['direccion'],
                    "TELEFONO" => $row['telefono'],
                    "DIVISION" => $row['division'],
                    "DEPARTAMENTO" => $row['departamento'],
                    "SECCION" => $row['seccion'],
                    "CARGO" => $row['cargo'],
                    "FEC_ING" => $row['fecha_ingreso'],
                    "STATUS" => $row['status'],
                    "SUELDO" => number_format((float)$row['sueldo'], 2, '.', ''),
                    "CON_DISCAPACIDAD" => $row['con_discapacidad'],
                    "EMAIL" => $row['email'],
                    "CATEGORIA" => $row['categoria'],
                    "ESTADO_CIVIL" => $row['estado_civil'],
                    "TIPO_SANGRE" => $row['tipo_sangre'],
                    "PROVINCIA" => $row['provincia_nombre']
                );
                break; // Salimos del bucle una vez encontrado
            }
        }

        if ($empleadoEncontrado) {
             // Devolvemos el resultado en el mismo formato que reporteGeneral
             // pero con un solo empleado en el array
            $reporte_arr = array();
            $reporte_arr["empleados"] = array($empleadoEncontrado); 

            http_response_code(200);
            echo json_encode($reporte_arr);
        } else {
            http_response_code(404);
            echo json_encode(array("mensaje" => "Empleado no encontrado para el reporte individual."));
        }
    }
} 
?>