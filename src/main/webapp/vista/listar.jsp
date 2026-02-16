<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css"  crossorigin="anonymous" referrerpolicy="no-referrer" />
        <title>Trabajadores</title>
    </head>
    <body>

        <div class="container mt-3">
            <div class="card">
                <div class="card-body">
                    <h3>Gest. Trabajadores</h3>
                    <hr />
                    <jsp:include page="../components/Header.jsp" />


                    <a href="TrabajadorControlador?accion=nuevo" class="btn btn-success btn-sm">
                        <i class="fa fa-plus-circle"></i> Nuevo
                    </a>

                    <jsp:include page="../components/Mensaje.jsp" />


                    <%-- //aqui voy a gregar la busqueda --%>  
                    <tr></tr>
                    <input type="text" id="buscar" class="form-control mb-2" placeholder="Buscar trabajador...">


                    <div class="table-responsive">
                        <table class="table table-bordered table-striped mt-2">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Cédula</th>
                                    <th>Nombre</th>
                                    <th>Apellido</th>
                                    <th>Fecha Nacimiento</th>
                                    <th>Edad</th>
                                    <th>Teléfono</th>
                                    <th>Dirección</th>
                                    <th>Acción</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${trabajadores}" var="item">
                                    <tr>
                                        <td>${item.idTrabajador}</td>
                                        <td>${item.cedula}</td>
                                        <td>${item.nombre}</td>
                                        <td>${item.apellido}</td>
                                        <td>${item.fechaNacimiento}</td>
                                        <td>${item.edad}</td>
                                        <td>${item.telefono}</td>
                                        <td>${item.direccion}</td>
                                        <td>
                                            <a href="TrabajadorControlador?accion=editar&id=${item.idTrabajador}"
                                               class="btn btn-info btn-sm">
                                                <i class="fa fa-edit"></i>
                                            </a>
                                            <a href="TrabajadorControlador?accion=eliminar&id=${item.idTrabajador}"
                                               onclick="return confirm('Está seguro que desea eliminar el trabajador con id ${item.idTrabajador}')"
                                               class="btn btn-danger btn-sm">
                                                <i class="fa fa-trash"></i>
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>

                                <c:if test="${trabajadores.size() == 0}">
                                    <tr class="text-center">
                                        <td colspan="9">No hay registros</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                    <!-- PAGINACIÓN (sale si totalPaginas > 1) -->
                    <c:if test="${not empty totalPaginas && totalPaginas > 1}">
                        <nav class="mt-3">
                            <ul class="pagination justify-content-center">

                                <!-- Anterior -->
                                <li class="page-item ${paginaActual == 1 ? 'disabled' : ''}">
                                    <a class="page-link"
                                       href="TrabajadorControlador?accion=listar&pagina=${paginaActual - 1}">
                                        &laquo; Anterior
                                    </a>
                                </li>
                                 <!-- Páginas -->
                                <c:forEach begin="1" end="${totalPaginas}" var="i">
                                    <li class="page-item ${i == paginaActual ? 'active' : ''}">
                                        <a class="page-link"
                                           href="TrabajadorControlador?accion=listar&pagina=${i}">
                                            ${i}
                                        </a>
                                    </li>
                                </c:forEach>

                                <!-- Siguiente -->
                                <li class="page-item ${paginaActual == totalPaginas ? 'disabled' : ''}">
                                    <a class="page-link"
                                       href="TrabajadorControlador?accion=listar&pagina=${paginaActual + 1}">
                                        Siguiente &raquo;
                                    </a>
                                </li>

                            </ul>
                        </nav>
                    </c:if>


                </div>
            </div>
        </div>
    </body>
    <%-- // aqui se pone el java script--%>

    <script>
        document.getElementById("buscar").addEventListener("keyup", function () {
            let filtro = this.value.toLowerCase();
            let filas = document.querySelectorAll("tbody tr");

            filas.forEach(function (fila) {
                let texto = fila.textContent.toLowerCase();
                fila.style.display = texto.includes(filtro) ? "" : "none";
            });
        });
    </script>

</html>
