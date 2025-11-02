package analizador;

import java_cup.runtime.Symbol;

%%

%class AnalizadorLexico
%cup
%line
%char

%{
    public int err_lexicos = 0;
%}

ESPACIO = [ \t\r\n]+
IDENTIFICADOR = [a-zA-Z_][a-zA-Z0-9_]*
NUMERO = [0-9]+

%%

<YYINITIAL> {
    {ESPACIO}        { }
    
    "<funcion>"      { return new Symbol(sym.ET_FUNCION_A, yyline, (int)yychar, yytext()); }
    "</funcion>"     { return new Symbol(sym.ET_FUNCION_C, yyline, (int)yychar, yytext()); }
    "<parametros>"   { return new Symbol(sym.ET_PARAM_A, yyline, (int)yychar, yytext()); }
    "</parametros>"  { return new Symbol(sym.ET_PARAM_C, yyline, (int)yychar, yytext()); }
    "<codigo>"       { return new Symbol(sym.ET_CODIGO_A, yyline, (int)yychar, yytext()); }
    "</codigo>"      { return new Symbol(sym.ET_CODIGO_C, yyline, (int)yychar, yytext()); }
    "<if>"           { return new Symbol(sym.ET_IF_A, yyline, (int)yychar, yytext()); }
    "</if>"          { return new Symbol(sym.ET_IF_C, yyline, (int)yychar, yytext()); }
    "<do>"           { return new Symbol(sym.ET_DO_A, yyline, (int)yychar, yytext()); }
    "</do>"          { return new Symbol(sym.ET_DO_C, yyline, (int)yychar, yytext()); }
    "<condicion>"    { return new Symbol(sym.ET_COND_A, yyline, (int)yychar, yytext()); }
    "</condicion>"   { return new Symbol(sym.ET_COND_C, yyline, (int)yychar, yytext()); }

    "="              { return new Symbol(sym.OP_ASIGNACION, yyline, (int)yychar, yytext()); }
    ">"              { return new Symbol(sym.OP_MAYOR, yyline, (int)yychar, yytext()); }
    "<"              { return new Symbol(sym.OP_MENOR, yyline, (int)yychar, yytext()); }
    "&&"             { return new Symbol(sym.OP_AND, yyline, (int)yychar, yytext()); }
    "+"              { return new Symbol(sym.OP_SUMA, yyline, (int)yychar, yytext()); }
    ";"              { return new Symbol(sym.DELIM_PYC, yyline, (int)yychar, yytext()); }
    ","              { return new Symbol(sym.DELIM_COMA, yyline, (int)yychar, yytext()); }
    
    "and"            { return new Symbol(sym.OP_AND, yyline, (int)yychar, yytext()); } 
    "-"              { return new Symbol(sym.OP_RESTA, yyline, (int)yychar, yytext()); }
    "*"              { return new Symbol(sym.OP_MULTI, yyline, (int)yychar, yytext()); }

    {IDENTIFICADOR}  { return new Symbol(sym.IDENTIFICADOR, yyline, (int)yychar, yytext()); }
    {NUMERO}         { return new Symbol(sym.NUMERO, yyline, (int)yychar, yytext()); }
}

[^] {
    System.out.println("Error Léxico: Caracter no reconocido '" + yytext() + "' en la línea " + (yyline + 1) + ", columna " + ((int)yychar + 1));
    err_lexicos++;
}