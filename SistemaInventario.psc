Proceso SistemaInventario
	
    Definir opcion Como Entero;
    Definir stock Como Entero;
	
    stock <- 50;
	
    Repetir 
		
		
        Escribir "======== MENÚ ========";
        Escribir "                      ";
        Escribir "1. Ver stock actual";
        Escribir "2. Registrar entrada";
        Escribir "3. Registrar salida";
        Escribir "0. Salir";
		Escribir "                      ";
        Escribir "Seleccione una opcion:";
		Escribir "======================";
        Leer opcion;
		
        Segun opcion Hacer
			1:
				Limpiar Pantalla;
                VerStock(stock);
				Escribir " Pulsa cualquier tecla para volver al menu ";
				Esperar Tecla;
            2:
				Limpiar Pantalla;
                RegistrarEntrada(stock);
				Escribir " Pulsa cualquier tecla para volver al menu ";
				Esperar Tecla;
				
            3:
				Limpiar Pantalla;
                RegistrarSalida(stock);
				Escribir " Pulsa cualquier tecla para volver al menu ";
				Esperar Tecla;
            0:
				Escribir "Saliendo del sistema...";
				
				
            De Otro Modo:
                Escribir "Opcion invalida";
				
        FinSegun
	Hasta Que opcion==0
		
	
FinProceso


SubProceso VerStock(stock Por Valor)
    Escribir "Stock actual: ", stock, " unidades";
FinSubProceso


SubProceso RegistrarEntrada(stock Por Referencia)
	
    Definir cantidad Como Entero;
	
    Escribir "Ingrese cantidad a registrar:";
    Leer cantidad;
	
    Si cantidad > 0 Entonces
        stock <- stock + cantidad;
        Escribir "Entrada de mercancia registrada";
		
        Si stock <= 5 Entonces
            Escribir "ALERTA: STOCK CRITICO";
        FinSi
		
    SiNo
        Escribir "Error: La cantidad debe ser mayor a cero";
    FinSi
	
FinSubProceso

SubProceso RegistrarSalida(stock Por Referencia)
	
    Definir cantidad Como Entero;
	
    Escribir "Ingrese cantidad a retirar:";
    Leer cantidad;
	
    Si cantidad > 0 Entonces
		
        Si cantidad <= stock Entonces
            stock <- stock - cantidad;
            Escribir "Venta realizada con exito";
			
            Si stock <= 5 Entonces
                Escribir "ALERTA: STOCK CRITICO";
            FinSi
			
        SiNo
            Escribir "Error: Cantidad insuficiente";
        FinSi
		
    SiNo
        Escribir "Error: La cantidad debe ser mayor a cero";
    FinSi
	
FinSubProceso