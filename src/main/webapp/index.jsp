<%-- 
    Document   : index
    Created on : 13 feb 2026, 23:07:25
    Author     : administrador
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Inicio</title>
    </head>
    <body>
         <%
    response.sendRedirect("TrabajadorControlador?accion=listar");
      
        %>
        
    </body>
</html>
