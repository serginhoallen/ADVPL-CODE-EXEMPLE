#include "protheus.ch"
#include "topconn.ch"

/*/{Protheus.doc} User Function VED483
    (Relatório de rastreio de lote do fornecedor)
    @type User Function
    @author Willian Wamser
    @since 09/03/2023
    @version 1.0.0
/*/
User Function VED483()
	**********************
	Local oReport
	Local cPerg:= 'VED483'
    
	fSX1Inicio(cPerg)
    
    if Pergunte(cPerg,.T.)

        If(mv_par01=1)
            If(Empty(mv_par02) .or. AllTrim(mv_par02)=='')
                Aviso("Inconsistência","O código da OP esta vazio. Por favor, verifique.",{"Ok"})
                U_VED483()
                Return
            ElseIf((!Empty(mv_par02) .and. AllTrim(mv_par02)<>'') .and. !U_fConsOP(AllTrim(mv_par02)))
                Aviso("Inconsistência","O código da OP é inválido. Por favor, verifique.",{"Ok"})
                U_VED483()
                Return
            ElseIf(Empty(mv_par05))
                Aviso("Inconsistência","A data inicial não pode estar vazia. Por favor, verifique.",{"Ok"})
                U_VED483()
                Return
            ElseIf(Empty(mv_par06))
                Aviso("Inconsistência","A data final não pode estar vazia. Por favor, verifique.",{"Ok"})
                U_VED483()
                Return
            ElseIf(mv_par06<mv_par05)
                Aviso("Inconsistência","A data final não pode ser menor que a data inicial. Por favor, verifique.",{"Ok"})
                U_VED483()
                Return
            Else
                oReport:= ReportDef()
		        oReport:PrintDialog()
			EndIf
        ElseIf(mv_par01=2)

            If((Empty(mv_par03) .or. AllTrim(mv_par03)==''))
			    Aviso("Inconsistência","O código do produto esta vazio. Por favor, verifique.",{"Ok"})
			    U_VED483()
			    Return

            ElseIf((!Empty(mv_par03) .and. AllTrim(mv_par03)<>'') .and. !U_ConsProd(mv_par03))
			    Aviso("Inconsistência","O código do produto é inválido. Por favor, verifique.",{"Ok"})
			    U_VED483()
			    Return
            /*ElseIf((Empty(mv_par04) .or. AllTrim(mv_par04)==''))
			    Aviso("Inconsistência","O lote esta vazio. Por favor, verifique.",{"Ok"})
			    U_VED483()
			    Return*/
            ElseIf(Empty(mv_par05))
                Aviso("Inconsistência","A data inicial não pode estar vazia. Por favor, verifique.",{"Ok"})
                U_VED483()
                Return
            ElseIf(Empty(mv_par06))
                Aviso("Inconsistência","A data final não pode estar vazia. Por favor, verifique.",{"Ok"})
                U_VED483()
                Return
            ElseIf(mv_par06<mv_par05)
                Aviso("Inconsistência","A data final não pode ser menor que a data inicial. Por favor, verifique.",{"Ok"})
                U_VED483()
                Return
            Else
                oReport:= ReportDef()
		        oReport:PrintDialog()
		    Endif
        Else
            Aviso("Inconsistência","Opção de procura indisponível. Por favor, verifique.",{"Ok"})
            U_VED483()
			Return
		Endif	
		    
    Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED483',"Rastreamento de lote do fornecedor",,{|oReport| PrintReport(oReport)},"Rastreamento de lote do fornecedor")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Rastreamento de lote do fornecedor",{"QRYVED483"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

	TRCell():New(oSection1,"D3_OP"		        ,"QRYVED483","OP"	   	 ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D3_COD"	            ,"QRYVED483","Produto" ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B1_DESC"	        ,"QRYVED483","Descrição Produto"	 ,/*"@E 999,999.99"*/,70,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_TIPO"		    ,"QRYVED483","Tipo Produto"	   	 ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D3_EMISSAO"         ,"QRYVED483","Dt. Emissão" ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D3_TM"	            ,"QRYVED483","Cód. Movimentação" ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"F5_TEXTO"	        ,"QRYVED483","Movimentação"	 ,/*"@E 999,999.99"*/,40,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D3_LOTVEDA"	        ,"QRYVED483","Lote"	 ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"D3_QUANT"	        ,"QRYVED483","Quantidade"	 ,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)

	
    oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""
    
    cQuery+=" SELECT "
    cQuery+=" 	D3_OP, "
    cQuery+=" 	D3_COD, "
    cQuery+=" 	B1_DESC, "
    cQuery+=" 	B1_TIPO, "
    cQuery+=" 	D3_TM,F5_TEXTO, "
    cQuery+=" 	D3_LOTVEDA, "
    cQuery+=" 	D3_QUANT, "
    cQuery+=" 	D3_EMISSAO "
    cQuery+=" FROM "
    cQuery+=" 	"+RetSqlName("SD3")+" SD3 "
    cQuery+=" 		INNER JOIN "+RetSqlName("SF5")+" SF5 ON "
    cQuery+=" 			SF5.F5_CODIGO= SD3.D3_TM AND SF5.F5_FILIAL='"+xFilial("SF5")+"' "
    cQuery+=" 		INNER JOIN "+RetSqlName("SB1")+" SB1 ON "
    cQuery+=" 			SB1.B1_COD=SD3.D3_COD AND SB1.B1_FILIAL='"+xFilial("SB1")+"' "
    cQuery+=" WHERE "
    cQuery+=" 	SD3.D_E_L_E_T_<>'*' "
    cQuery+=" 	AND "
    cQuery+=" 	D3_FILIAL='"+xFilial("SD3")+"' "
    cQuery+=" 	AND "
    cQuery+=" 	D3_UM NOT IN ('HR','HM') "    
    cQuery+="   AND D3_EMISSAO BETWEEN '"+DTOS(mv_par05)+"' AND '"+DTOS(mv_par06)+"' "
    
    If(mv_par01=1)
        cQuery+=" 	AND "
        cQuery+=" 	D3_OP='"+AllTrim(mv_par02)+"' "
    ElseIf(mv_par01=2)
        cQuery+=" 	AND "
        cQuery+=" 	D3_COD='"+AllTrim(mv_par03)+"' "
	EndIf

    If((!Empty(mv_par04) .and. AllTrim(mv_par04)<>''))
        cQuery+=" 	AND "
	    cQuery+=" 	D3_LOTVEDA='"+AllTrim(mv_par04)+"' "
    EndIf
        
    /*cQuery+=" 	AND "
    cQuery+=" 	D3_LOTVEDA<>'' "*/

    cQuery+=" ORDER BY "
    cQuery+=" 	SD3.R_E_C_N_O_ "

	If Select("QRYVED483") > 0
		dbSelectARea("QRYVED483")
		dbCloseArea()
	Endif

	TCQUERY cQuery NEW ALIAS "QRYVED483"

    oSection1:CELL("D3_OP"):SetBlock({|| AllTrim(QRYVED483->D3_OP) })
    oSection1:CELL("D3_COD"):SetBlock({|| QRYVED483->D3_COD})
    oSection1:CELL("B1_DESC"):SetBlock({|| AllTrim(QRYVED483->B1_DESC)})
    oSection1:CELL("B1_TIPO"):SetBlock({|| AllTrim(QRYVED483->B1_TIPO)})
    oSection1:CELL("D3_EMISSAO"):SetBlock({|| StoD(QRYVED483->D3_EMISSAO)})
    oSection1:CELL("D3_TM"):SetBlock({|| AllTrim(QRYVED483->D3_TM)})
    oSection1:CELL("F5_TEXTO"):SetBlock({|| AllTrim(QRYVED483->F5_TEXTO)})
    oSection1:CELL("D3_LOTVEDA"):SetBlock({|| AllTrim(QRYVED483->D3_LOTVEDA)})
    oSection1:CELL("D3_QUANT"):SetBlock({|| QRYVED483->D3_QUANT})
    
	cQuebra := ''

	oReport:SetMeter(RecCount())

	cQuebra := ""
	DbSelectArea("QRYVED483")

	oSection1:Init()

	While QRYVED483->(!Eof())
		//coloca os registros na tela

		If oReport:Cancel()
			Exit
		ENDIF
		oSection1:PrintLine()

		QRYVED483->(dbSkip())

	EndDo

	oSection1:Finish()

	oReport:IncMeter()

Return

Static Function fSX1Inicio(cPerg)
	**********************************

	U_xPutSx1(cPerg,"01","Procurar por" ,"","","mv_ch1","N",4,0,1,"C","","","","","mv_par01","OP","","","","Produto","","",""/*"Grande"*/,"","",""/*"Extra Grande"*/,"","","","","",{""},{""})
    U_xPutSx1(cPerg,"02","OP","","","mv_ch2","C",11,0,1,"C","","SC2","","","mv_par02","","","","","","","","","","","","","","","","",{""},{""})
	U_xPutSx1(cPerg,"03","Produto","","","mv_ch3","C",15,0,1,"C","","SB1","","","mv_par03","","","","","","","","","","","","","","","","",{""},{""})
    U_xPutSx1(cPerg,"04","Lote","","","mv_ch4","C",20,0,1,"C","","","","","mv_par04","","","","","","","","","","","","","","","","",{""},{""})
    U_XPutSx1(cPerg,"05","Data Inicial"	    ,"","","mv_ch5","D",8,0,1,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"Data Inicial"},{""},{""})
    U_XPutSx1(cPerg,"06","Data Final"  	    ,"","","mv_ch6","D",8,0,1,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",{"Data Final"},{""},{""})
	
Return
