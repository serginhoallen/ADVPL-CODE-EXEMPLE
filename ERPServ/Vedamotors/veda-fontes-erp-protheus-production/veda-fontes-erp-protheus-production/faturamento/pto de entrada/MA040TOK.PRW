
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  MA040TOK    ºAutor  Willian Wamser    º Data ³  23/05/22  	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc: TUDOK DA INCLUSÃO E ALTERAÇÃO Na TudOK na inclusão e alteração   º±±
±±ºDesc: de vendedores quando a validação do sistema for igual a .T.      º±±
±±ºFonte: MATA040.PRW													  °±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MA040TOK()

    Local lRetorno:=.T.

    If ((AllTrim(M->A3_SUPER)!='' .AND. M->A3_BACKOFF = M->A3_SUPER))
        lRetorno:=.F.
        Aviso("Supervisor","O campo 'Backoffice' não pode ter o mesmo vendedor que o campo 'Supervisor'. Por favor, verifique! ",{"Ok"})
    ElseIf ((AllTrim(M->A3_GEREN)!='' .AND. M->A3_BACKOFF = M->A3_GEREN))
        lRetorno:=.F.
        Aviso("Gerente","O campo 'Backoffice' não pode ter o mesmo vendedor que o campo 'Gerente'. Por favor, verifique! ",{"Ok"})
    EndIf

Return lRetorno
