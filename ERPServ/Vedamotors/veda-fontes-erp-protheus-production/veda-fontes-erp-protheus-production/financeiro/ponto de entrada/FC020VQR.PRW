#Include "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ FC020VQR	³ Autor ³ Willian Wamser        ³ Data ³ 20.09.20 			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ O ponto de entrada FC020VQR permite que o usuário insira na query, em³±±
±±³Descri‡…o ³ sintaxe SQL ANSI, a condição para filtro das vendas.				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FC020VQR()

    Local cFiltro := ""

    Conout("Fonte Pai FC020VQR: "+FunName())
    
    If((FunName()=="FLUXOV2").or.(FunName()=="GRAFLU").or.(FunName()=="TESTE").or.(FunName()=="U_GRAFLU").or.(FunName()=="ENVIRONMENT").or.(FunName()=="COMP2")) //colocar o ambiente teste por causa que quando depura é isso que chama a funcao.
        Conout("Entrada FC020VQR: "+cValToChar(Date())+"-"+cValToChar(Time()))    
        
        // SQl para chamar view que traz os pedidos residuos, e feito not in para nao incluir eles no processamento.
        
        cFiltro+=" AND SC6.C6_NUM NOT IN (SELECT "
        cFiltro+=" 	C5_NUM "
        cFiltro+=" FROM "

        If(FWCodEmp()=='01')
            cFiltro+=" 	VW_PEDIDO_RESIDUO) "
            Conout("View selecionada: VW_PEDIDO_RESIDUO"+cValToChar(Date())+"-"+cValToChar(Time()))    
        ElseIf(FWCodEmp()=='02')
            cFiltro+=" 	VW_PEDIDO_RESIDUO_SPORTECH) "
            Conout("View selecionada: VW_PEDIDO_RESIDUO_SPORTECH"+cValToChar(Date())+"-"+cValToChar(Time()))    
        Else
            cFiltro:=""
        EndIf
    
        Conout("Saida FC020VQR: "+cValToChar(Date())+"-"+cValToChar(Time()))                	
    EndIf
    Conout("Filtro SQL FC020VQR: "+cFiltro)        
Return(cFiltro)
