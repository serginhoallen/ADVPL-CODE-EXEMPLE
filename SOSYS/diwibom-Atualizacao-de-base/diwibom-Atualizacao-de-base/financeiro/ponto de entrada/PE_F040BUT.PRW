#INCLUDE "TOTVS.CH"

User Function F040BUT()
Local lRetorno := .T.
Local aButtons := {}

    aAdd(aButtons, {"BUDGETY", {|| FWMsgRun(, {|| ExecBlock( "DWPFIN101", .F., .F., { .T., .T. } ) }, "Processando", "Gerando o PDF do boleto: " + SE1->E1_NUM ) } , "* Envia Boleto PDF - E-Mail" } )
                                
Return aButtons

