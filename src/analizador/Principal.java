package analizador;

import java.io.FileReader;

public class Principal {

    public static void main(String[] args) {
        
        String rutaArchivo = "casos_prueba/prueba 5.txt"; 

        try {

            FileReader fileReader = new FileReader(rutaArchivo);
            
            AnalizadorLexico lexer = new AnalizadorLexico(fileReader);
            
            parser p = new parser(lexer);
            
            System.out.println("Iniciando análisis del archivo: " + rutaArchivo);
            System.out.println("-------------------------------------------------");
            
            p.parse();
            
            System.out.println("-------------------------------------------------");
            System.out.println("Análisis completado. Generando reporte...");
            System.out.println();
            
            System.out.println("-- REPORTE DE VALIDACIÓN --");
            System.out.println("Funciones válidas: " + p.fun_validas);
            System.out.println("Funciones inválidas: " + p.fun_invalidas);
            System.out.println("Parámetros válidos: " + p.param_validos);
            System.out.println("Parámetros inválidos: " + p.param_invalidos);
            System.out.println("Asignaciones válidas: " + p.asig_validas);
            System.out.println("Asignaciones inválidas: " + p.asig_invalidas);
            System.out.println("If válidos: " + p.if_validos);
            System.out.println("If inválidos: " + p.if_invalidos);
            System.out.println("Do válidos: " + p.do_validos);
            System.out.println("Do inválidos: " + p.do_invalidos);
            System.out.println("Condiciones válidas: " + p.cond_validas);
            System.out.println("Condiciones inválidas: " + p.cond_invalidas);
            System.out.println("Errores léxicos: " + lexer.err_lexicos);
            System.out.println("Errores sintácticos: " + p.err_sintacticos);
            
        } catch (Exception e) {
            System.out.println("Ocurrió un error grave durante el análisis.");
            e.printStackTrace();
        }
    }
}