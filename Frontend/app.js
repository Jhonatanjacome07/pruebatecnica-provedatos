var app = angular.module("employeeApp", ["ngRoute"]);

// --- URL API ---
var apiUrl = "http://localhost/prueba-tecnica/Backend/";

// 2. Configuramos las rutas
app.config(function ($routeProvider) {
  $routeProvider
    .when("/", {
      templateUrl: "views/listado.html",
      controller: "ListadoController",
    })
    .when("/crear", {
      templateUrl: "views/formulario.html",
      controller: "FormularioController",
    })
    .when("/editar/:codigo", {
      templateUrl: "views/formulario.html",
      controller: "FormularioController",
    })
    .when("/reporte", {
      templateUrl: "views/reporte.html",
      controller: "ReporteController",
    })
    .when("/reporte/:codigo", {
      templateUrl: "views/reporte.html",
      controller: "ReporteController",
    })
    .otherwise({
      redirectTo: "/",
    });
});

// --- 1 CONTROLADOR DEL LISTADO ---

app.controller("ListadoController", function ($scope, $location, $http) {
  // Objeto para guardar los términos de búsqueda de los ng-model
  $scope.empleados = [];
  $scope.filtros = {
    nombre: "",
    codigo: "",
  };
  // Objeto para las fechas del modal
  $scope.fechasReporte = {
    inicio: null,
    fin: new Date(), // Fecha actual por defecto en 'Hasta'
  };

  var modalInstancia = null;

  // --- Función para Abrir el Modal ---
  $scope.abrirModalReporte = function () {
    if (!modalInstancia) {
      var modalElement = document.getElementById("modalRangoFechas");
      if (modalElement) {
        try {
          modalInstancia = new bootstrap.Modal(modalElement);
        } catch (e) {
          if (typeof Swal !== "undefined") {
            Swal.fire({
              icon: "error",
              title: "Error",
              text: "Error al inicializar el modal. Verifique la consola.",
            });
          } else {
            alert("Error al inicializar el modal.");
          }
          return;
        }
      } else {
        if (typeof Swal !== "undefined") {
          Swal.fire({
            icon: "error",
            title: "Error",
            text: "No se pudo encontrar el HTML del modal.",
          });
        } else {
          alert("Error: No se pudo encontrar el HTML del modal.");
        }
        return;
      }
    }
    if (modalInstancia) {
      modalInstancia.show();
    } else {
    }
  };
  // --- Función llamada desde el Modal para Generar el Reporte ---
  $scope.generarReporteConFechas = function () {
    var fechaInicioStr = formatearFechaYMD($scope.fechasReporte.inicio);
    var fechaFinStr = formatearFechaYMD($scope.fechasReporte.fin);

    if (modalInstancia) {
      modalInstancia.hide();
    }

    // Redirigir y establecer parámetros de búsqueda en la URL.
    $location.path("/reporte");

    // Establecer los parámetros de búsqueda
    var searchParams = {};
    if (fechaInicioStr) searchParams.inicio = fechaInicioStr;
    if (fechaFinStr) searchParams.fin = fechaFinStr;

    $location.search(searchParams);
  };

  // --- Función auxiliar para formatear fecha ---
  function formatearFechaYMD(fecha) {
    if (!(fecha instanceof Date)) return null;
    var anio = fecha.getFullYear();
    var mes = ("0" + (fecha.getMonth() + 1)).slice(-2);
    var dia = ("0" + fecha.getDate()).slice(-2);
    return anio + "-" + mes + "-" + dia;
  }

  // --- Función para cargar empleados desde la API (con o sin filtros) ---
  function cargarEmpleados() {
    var url = apiUrl + "empleado/listar";
    var params = [];
    if ($scope.filtros.nombre) {
      params.push("nombre=" + encodeURIComponent($scope.filtros.nombre));
    }
    if ($scope.filtros.codigo) {
      params.push("codigo=" + encodeURIComponent($scope.filtros.codigo));
    }
    if (params.length > 0) {
      url += "?" + params.join("&");
    }

    $http
      .get(url)
      .then(function (response) {
        $scope.empleados = response.data.empleados;
      })
      .catch(function (error) {
        if (error.status === 404) {
          $scope.empleados = [];
        }
      });
  }

  // --- Función que se llama con ng-submit para buscar ---
  $scope.buscar = function () {
    // Validar que los campos de búsqueda no estén vacíos (después de usar trim).
    var nombreTrimmed = ($scope.filtros.nombre || "").trim();
    var codigoTrimmed = ($scope.filtros.codigo || "").trim();

    if (!nombreTrimmed && !codigoTrimmed) {
      if (typeof Swal !== "undefined") {
        Swal.fire({
          icon: "warning",
          title: "Campos vacíos",
          text: "Por favor ingrese al menos un criterio de búsqueda (nombre o código del empleado).",
          confirmButtonText: "Entendido",
          confirmButtonColor: "#6c757d",
        });
      } else {
        alert("Por favor ingrese al menos un criterio de búsqueda.");
      }
      return;
    }
    cargarEmpleados();
  };

  // --- Función para limpiar los filtros y recargar ---
  $scope.resetBusqueda = function () {
    $scope.filtros.nombre = "";
    $scope.filtros.codigo = "";
    cargarEmpleados();
  };

  // --- Función para ir a editar un empleado ---
  $scope.escogerEmpleado = function (codigo) {
    $location.path("/editar/" + codigo);
  };

  // --- Cargar la lista inicialmente ---
  cargarEmpleados();
});

// --- 2 CONTROLADOR DEL FORMULARIO ---
app.controller(
  "FormularioController",
  function ($scope, $routeParams, $location, $http) {
    var codigo = $routeParams.codigo;
    $scope.empleado = {};
    $scope.listaProvincias = [];
    $scope.titulo = "Crear Empleado Nuevo";
    $scope.codigo = codigo;

    // Fechas máximas para validación
    var hoy = new Date();
    $scope.fechaHoy = hoy.toISOString().split("T")[0];
    var hace18Anios = new Date(
      hoy.getFullYear() - 18,
      hoy.getMonth(),
      hoy.getDate()
    );
    $scope.fechaMaxNacimiento = hace18Anios.toISOString().split("T")[0];

    function cargarProvincias() {
      $http
        .get(apiUrl + "provincia/listar")
        .then(function (response) {
          $scope.listaProvincias = response.data.provincias;
        })
        .catch(function (error) {});
    }

    if (codigo) {
      $scope.titulo = "Editar Empleado";
      $http
        .get(apiUrl + "empleado/obtenerUno/" + codigo)
        .then(function (response) {
          $scope.empleado = response.data;

          // Convertir sueldo a número
          if (
            $scope.empleado.sueldo !== null &&
            typeof $scope.empleado.sueldo !== "undefined"
          ) {
            $scope.empleado.sueldo = parseFloat($scope.empleado.sueldo);
          }
          // Construir URL de la foto
          if ($scope.empleado.fotografia) {
            $scope.imagenPreview = apiUrl + $scope.empleado.fotografia;
          }
          // Convertir fechas
          if ($scope.empleado.fecha_nacimiento) {
            $scope.empleado.fecha_nacimiento = new Date(
              $scope.empleado.fecha_nacimiento
            );
          }
          if ($scope.empleado.fecha_ingreso) {
            $scope.empleado.fecha_ingreso = new Date(
              $scope.empleado.fecha_ingreso
            );
          }
        })
        .catch(function (error) {
          if (typeof Swal !== "undefined") {
            Swal.fire({
              icon: "error",
              title: "Error",
              text:
                error.data?.mensaje ||
                "Error al cargar los datos del empleado.",
            });
          } else {
            alert(error.data?.mensaje || "Error al cargar los datos.");
          }
          $location.path("/");
        });
    } else {
      // --- MODO CREAR ---
      $scope.titulo = "Crear Empleado Nuevo";
      $scope.empleado.jornada_parcial = "No";
    }
    // --- FUNCIÓN PARA VALIDAR Y CAMBIAR A TAB LABORALES ---
    $scope.irALaborales = function () {
      if ($scope.formularioEmpleado) {
        Object.keys($scope.formularioEmpleado).forEach(function (field) {
          if (
            $scope.formularioEmpleado[field] &&
            $scope.formularioEmpleado[field].$setTouched
          ) {
            $scope.formularioEmpleado[field].$setTouched();
          }
        });
        // Validar solo los campos obligatorios del tab personal
        var camposPersonalesValidos =
          $scope.formularioEmpleado.nombres.$valid &&
          $scope.formularioEmpleado.apellidos.$valid &&
          $scope.formularioEmpleado.cedula.$valid &&
          $scope.formularioEmpleado.email.$valid;

        if (!camposPersonalesValidos) {
          if (typeof Swal !== "undefined") {
            Swal.fire({
              icon: "warning",
              title: "Datos incompletos",
              text: "Por favor complete correctamente todos los campos obligatorios marcados con *",
              confirmButtonText: "Entendido",
            });
          } else {
            alert("Por favor complete todos los campos obligatorios.");
          }
          return;
        }
      }
      document.getElementById("laborales-tab").click();
    };

    // --- FUNCIÓN GUARDAR --
    $scope.guardar = function () {
      // Validar formulario completo
      if ($scope.formularioEmpleado && $scope.formularioEmpleado.$invalid) {
        // Marcar todos los campos como touched
        Object.keys($scope.formularioEmpleado).forEach(function (field) {
          if (
            $scope.formularioEmpleado[field] &&
            $scope.formularioEmpleado[field].$setTouched
          ) {
            $scope.formularioEmpleado[field].$setTouched();
          }
        });

        if (typeof Swal !== "undefined") {
          Swal.fire({
            icon: "error",
            title: "Formulario incompleto",
            text: "Por favor complete correctamente todos los campos obligatorios antes de guardar.",
            confirmButtonText: "Revisar",
          });
        } else {
          alert("Por favor complete todos los campos obligatorios.");
        }

        // Volver al tab de datos personales si hay errores ahí
        document.getElementById("personales-tab").click();
        return;
      }

      var formData = new FormData();

      // Añadir todos los campos al FormData
      for (var key in $scope.empleado) {
        if ($scope.empleado.hasOwnProperty(key) && key !== "archivoFoto") {
          var valor = $scope.empleado[key];
          if (valor instanceof Date) {
            var anio = valor.getFullYear();
            var mes = ("0" + (valor.getMonth() + 1)).slice(-2);
            var dia = ("0" + valor.getDate()).slice(-2);
            formData.append(key, anio + "-" + mes + "-" + dia);
          } else if (valor !== null && typeof valor !== "undefined") {
            formData.append(key, valor);
          }
        }
      }

      // Añadir archivo de foto
      if ($scope.empleado.archivoFoto) {
        formData.append("archivoFoto", $scope.empleado.archivoFoto);
      }

      var urlApi, peticionHttp;

      if (codigo) {
        // MODO ACTUALIZAR
        urlApi = apiUrl + "empleado/actualizar/" + codigo;
        peticionHttp = $http.post(urlApi, formData, {
          transformRequest: angular.identity,
          headers: { "Content-Type": undefined },
        });
      } else {
        // MODO CREAR
        urlApi = apiUrl + "empleado/crear";
        peticionHttp = $http.post(urlApi, formData, {
          transformRequest: angular.identity,
          headers: { "Content-Type": undefined },
        });
      }

      peticionHttp
        .then(function (response) {
          // Mostrar notificación de éxito.
          if (typeof Swal !== "undefined") {
            Swal.fire({
              icon: "success",
              title: codigo ? "¡Actualizado!" : "¡Creado!",
              text: response.data.mensaje,
              confirmButtonText: "Ir al listado",
              confirmButtonColor: "#28a745",
            }).then(() => {
              $location.path("/");
              $scope.$apply(); // Necesario para actualizar Angular
            });
          } else {
            alert(response.data.mensaje);
            $location.path("/");
          }
          // ============================================
        })
        .catch(function (error) {
          var mensajeError = "No se pudo guardar el empleado.";
          if (error && error.data && error.data.mensaje) {
            mensajeError = error.data.mensaje;
          } else if (error && error.statusText) {
            mensajeError =
              "Error del servidor: " + error.status + " " + error.statusText;
          }
          // Mostrar notificación de error.
          if (typeof Swal !== "undefined") {
            Swal.fire({
              icon: "error",
              title: "Error al guardar",
              text: mensajeError,
              confirmButtonText: "Entendido",
              confirmButtonColor: "#dc3545",
            });
          } else {
            alert("Error: " + mensajeError);
          }
          // ============================================
        });
    };

    // --- FUNCIÓN PARA LA VISTA PREVIA DE LA IMAGEN ---
    $scope.imagenPreview =
      "data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxNTAiIGhlaWdodD0iMTUwIiB2aWV3Qm94PSIwIDAgMjQgMjQiIGZpbGw9Im5vbmUiIHN0cm9rZT0iI2NjYyIgc3Ryb2tlLXdpZHRoPSIxIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiPjxwYXRoIGQ9Ik0yMCAyMWE3IDcgMCAwIDAtMTQgME0xNiA3YTQgNCAwIDEgMS00LTQgNCA0IDAgMCAxIDQgNHoiLz48L3N2Zz4=";

    $scope.archivoSeleccionado = function (files) {
      if (files && files.length > 0) {
        var archivo = files[0];

        // Validar tamaño (5MB máximo)
        if (archivo.size > 5000000) {
          if (typeof Swal !== "undefined") {
            Swal.fire({
              icon: "error",
              title: "Archivo muy grande",
              text: "La imagen no debe superar los 5MB.",
            });
          } else {
            alert("Error: La imagen no debe superar los 5MB.");
          }
          return;
        }

        // Validar tipo
        var tiposPermitidos = [
          "image/jpeg",
          "image/jpg",
          "image/png",
          "image/gif",
        ];
        if (!tiposPermitidos.includes(archivo.type)) {
          if (typeof Swal !== "undefined") {
            Swal.fire({
              icon: "error",
              title: "Formato no válido",
              text: "Solo se permiten imágenes JPG, PNG o GIF.",
            });
          } else {
            alert("Error: Solo se permiten imágenes JPG, PNG o GIF.");
          }
          return;
        }

        $scope.empleado.archivoFoto = archivo;
        $scope.nombreArchivoSeleccionado = archivo.name;

        var reader = new FileReader();
        reader.onload = function (e) {
          $scope.$apply(function () {
            $scope.imagenPreview = e.target.result;
          });
        };
        reader.readAsDataURL(archivo);
      } else {
        $scope.empleado.archivoFoto = null;
        $scope.nombreArchivoSeleccionado = null;
      }
    };

    // Cargar provincias al iniciar
    cargarProvincias();
  }
);

// --- 3. CONTROLADOR DEL REPORTE ---
app.controller(
  "ReporteController",
  function ($scope, $http, $routeParams, $location) {
    $scope.reporteEmpleados = [];
    $scope.columnaOrden = "NOMBRE";
    $scope.direccionOrden = "ASC";
    var codigoEmpleado = $routeParams.codigo;
    $scope.esReporteIndividual = !!codigoEmpleado;

    // Leer fechas de los parámetros de la URL
    var queryParams = $location.search();
    $scope.fechaInicioReporte = queryParams.inicio || null;
    $scope.fechaFinReporte = queryParams.fin || null;

    function cargarReporte() {
      var url;
      var params = {};

      if (codigoEmpleado) {
        url = apiUrl + "empleado/reporteIndividual/" + codigoEmpleado;
        $scope.tituloReporte = "REPORTE INDIVIDUAL EMPLEADO";
      } else {
        url = apiUrl + "empleado/reporteGeneral";
        $scope.tituloReporte = "REPORTE GENERAL EMPLEADOS";

        params.ordenarPor = $scope.columnaOrden;
        params.direccion = $scope.direccionOrden;

        if ($scope.fechaInicioReporte) {
          params.fechaInicio = $scope.fechaInicioReporte;
        }
        if ($scope.fechaFinReporte) {
          params.fechaFin = $scope.fechaFinReporte;
        }
      }
      $http
        .get(url, { params: params })
        .then(function (response) {
          $scope.reporteEmpleados = response.data.empleados;
        })
        .catch(function (error) {
          $scope.reporteEmpleados = [];
          var mensajeError = "No se pudo cargar el reporte.";
          if (error && error.data && error.data.mensaje) {
            mensajeError = error.data.mensaje;
          } else if (error && error.statusText) {
            mensajeError =
              "Error del servidor: " + error.status + " " + error.statusText;
          }
          if (typeof Swal !== "undefined") {
            Swal.fire({ icon: "error", title: "Error", text: mensajeError });
          } else {
            alert("Error: " + mensajeError);
          }
        });
    }

    $scope.ordenarPor = function (columnaNueva) {
      if (!codigoEmpleado) {
        if ($scope.columnaOrden === columnaNueva) {
          $scope.direccionOrden =
            $scope.direccionOrden === "ASC" ? "DESC" : "ASC";
        } else {
          $scope.columnaOrden = columnaNueva;
          $scope.direccionOrden = "ASC";
        }
        $scope.nombreOrden = $scope.columnaOrden;
        cargarReporte();
      }
    };

    $scope.nombreOrden = $scope.columnaOrden;
    cargarReporte();
  }
);
