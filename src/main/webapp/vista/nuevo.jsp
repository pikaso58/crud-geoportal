<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css"/>
        <title>Nuevo Trabajador</title>
    </head>
    <body>

        <div class="container mt-3">
            <div class="card">
                <div class="card-body">
                    <h3>
                        <c:if test="${trabajador.idTrabajador == 0}">
                            Nuevo Trabajador
                        </c:if>
                        <c:if test="${trabajador.idTrabajador != 0}">
                            Editar Trabajador
                        </c:if>
                    </h3>
                    <hr/>

                    <a href="TrabajadorControlador?accion=listar" class="btn btn-secondary btn-sm">
                        <i class="fa fa-arrow-left"></i> Volver
                    </a>

                    <jsp:include page="../components/Mensaje.jsp" />

                    <form action="TrabajadorControlador?accion=guardar" method="post">

                        <!-- ID oculto -->
                        <input type="hidden" name="idTrabajador" value="${trabajador.idTrabajador}" />

                        <div class="row mt-3">

                            <div class="col-md-6">
                                <label>Cédula</label>
                                <input type="text" name="cedula" 
                                       value="${trabajador.cedula}" 
                                       class="form-control" required />
                            </div>

                            <div class="col-md-6">
                                <label>Nombre</label>
                                <input type="text" name="nombre" 
                                       value="${trabajador.nombre}" 
                                       class="form-control" required />
                            </div>

                            <div class="col-md-6 mt-3">
                                <label>Apellido</label>
                                <input type="text" name="apellido" 
                                       value="${trabajador.apellido}" 
                                       class="form-control" required />
                            </div>

                            <div class="col-md-6 mt-3">
                                <label>Fecha Nacimiento</label>
                                <input type="date" name="fechaNacimiento" 
                                       value="${trabajador.fechaNacimiento}" 
                                       class="form-control" required />
                            </div>

                            <div class="col-md-6 mt-3">
                                <label>Edad</label>
                                <input type="number" name="edad" 
                                       value="${trabajador.edad}" 
                                       class="form-control" required />
                            </div>

                            <div class="col-md-6 mt-3">
                                <label>Teléfono</label>
                                <input type="text" name="telefono" 
                                       value="${trabajador.telefono}" 
                                       class="form-control" />
                            </div>

                            <div class="col-md-12 mt-3">
                                <label>Dirección</label>
                                <input type="text" name="direccion" 
                                       value="${trabajador.direccion}" 
                                       class="form-control" />
                            </div>

                        </div>

                        <div class="mt-4">
                            <button type="submit" class="btn btn-primary btn-sm">
                                <i class="fa fa-save"></i> Guardar
                            </button>
                        </div>

                    </form>

                </div>
            </div>
        </div>

    </body>
</html>
