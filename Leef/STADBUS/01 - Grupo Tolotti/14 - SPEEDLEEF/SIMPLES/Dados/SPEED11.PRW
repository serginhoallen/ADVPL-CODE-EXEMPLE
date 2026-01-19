#include "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE "RWMAKE.CH"

#Define  CRLF Chr(13)+Chr(10)

// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF 		                                           ##
// ------------------------------------------------------------------------------- ##
// Referencia: SPEED11.PRW                                                         ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 05/03/2020                                                          ##
// Objetivo..: Cancelar títulos enviados para o SpeedLeef                          ##
//           : > Chamada via "Outras ações" do Funções contas a Receber            ##
//           : (Cancelar)                                                          ##
// ##################################################################################

User function SPEED11()
	Local lRet

	Private cCadastro := "Cancelar SPEED Leef"
	Private cPerg     := "SPEED11"
	Private cMark     := GetMark()
	Private oDlgCan
	Private oTable
	Private oMark 
	Private aCamp   
	Private aCores

	ValidPerg()

	If Pergunte(cPerg, .T.)
		Processa( {|| (lRet := STRUCTCRIA()) }, "Aguarde...", "Buscando Títulos...", .F. )

		If lRet
			TELADEL()
		EndIF
	EndIf

Return

Static Function STRUCTCRIA()
	Local cNextTrb   := GetNextAlias()
	Local lRet       := .F.
			
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cSQLDados()), cNextTrb, .F., .T.)

	If (cNextTrb)->(EOF())
		Aviso(cCadastro, "Não encontrado títulos para o cancelamento", {"OK"}, 3)
		
		(cNextTrb)->(DBCloseArea())
			
		Return lRet
	EndIf
	
	ProcRegua((cNextTrb)->(LASTREC()))
	
	U_SPEEDTFI(@oTable, "TCANC") // Montagem da Tela

	(cNextTrb)->(DbGotop())

	While !(cNextTrb)->(EOF())
		IncProc()

		DbSelectArea("TCANC")
		RecLock("TCANC",.T.)

		TCANC->OK      := cMark
		TCANC->FILIAL  := (cNextTrb)->E1_FILIAL 
		TCANC->PREF    := (cNextTrb)->E1_PREFIXO 
		TCANC->TITULO  := (cNextTrb)->E1_NUM
		TCANC->PARC    := (cNextTrb)->E1_PARCELA
		TCANC->TIPO    := (cNextTrb)->E1_TIPO
		TCANC->VALOR   := (cNextTrb)->E1_VALOR
		TCANC->EMISSA  := StoD((cNextTrb)->E1_EMISSAO)
		TCANC->VENC    := StoD((cNextTrb)->E1_VENCTO)
		TCANC->BORDER  := (cNextTrb)->E1_NUMBOR
		TCANC->CLIENT  := (cNextTrb)->E1_CLIENTE
		TCANC->LOJA    := (cNextTrb)->A1_LOJA
		TCANC->NOMEC   := (cNextTrb)->A1_NOME
		TCANC->ITSSIT  := (cNextTrb)->E1_ITSSIT
		TCANC->NRDOC   := (cNextTrb)->YA1_NRDOC
		TCANC->IDSPEED := (cNextTrb)->E1_IDSPEED

		MsUnlock()
	
		(cNextTrb)->(DbSkip())
	EndDo

	(cNextTrb)->(DBCloseArea()); lRet := .T.
	
Return lRet

Static Function TELADEL()
	Local cExcluidos := ""
	Local lRet       := .F.
	Local nOpca		 := 0
	Local aBotoes    := {}

	Private oSize    := NIL
	Private a3NDROW  := {}
	
	CriaArrays()
	CriaSize()

	Aadd(aBotoes, {, {|| U_SPEEDLEG()}, "Legenda", "Legenda"})

	DbSelectArea("TCANC")
   	DbGotop()

	oDlgCan := MSDialog():New(oSize:aWindSize[1],oSize:aWindSize[2],oSize:aWindSize[3],oSize:aWindSize[4],cCadastro,,,.T.,,,,,,.T.,,,.T. )
	oMark   := MsSelect():New("TCANC","OK",,aCamp,,@cMark,{a3NDROW[1],a3NDROW[2],a3NDROW[3],a3NDROW[4]},,,,,aCores)
	
	oMark:bAval	:= {|| RegsOK(1)}

	oMark:oBrowse:lHasMark    := .T.
	oMark:oBrowse:lCanAllmark := .T.
	oMark:oBrowse:bAllMark    := {|| RegsOK(2)}

	oDlgCan:bInit := {|| EnchoiceBar(oDlgCan, {|| nOpca := 1, oDlgCan:End()}, {|| oDlgCan:End()}, , aBotoes)}
	oDlgCan:Activate(,,,.T.)

	If nOpca == 1
		Processa( {|| DELSPEED(@cExcluidos) }, "Aguarde...", "Cancelando Títulos...", .F. )
		
		If !Empty(cExcluidos)
			cExcluidos := Iif(Len(cExcluidos) < 200, "Solicitado o cancelamento dos títulos: " + CRLF + cExcluidos, "Enviado títulos para o cancelamento"); lRet := .T.
		
		Else
			cExcluidos := "Nenhum título foi enviado"
		EndIf

		Aviso(cCadastro, cExcluidos, {"OK"}, 3)
	EndIf

	TCANC->(DbCloseArea())
   	oTable:Delete()

Return lRet

Static Function DELSPEED(cExcluidos)
	Local cAlias := "TCANC"
	Local lMsg   := .T.

	DbSelectArea(cAlias)

	ProcRegua((cAlias)->(LASTREC()))
	
	(cAlias)->(DbGotop())

	Do While !(cAlias)->(Eof())
		IncProc()

		If IsMark("OK", cMark)

			If U_SPEEDBAI((cAlias)->NRDOC, (cAlias)->IDSPEED, @lMsg)
				
				If !Empty(cExcluidos)
				 cExcluidos += ", "
				  EndIf
				
				cExcluidos += (cAlias)->PREF + (cAlias)->TITULO + (cAlias)->PARC + (cAlias)->TIPO
			EndIf
		EndIf
	
		(cAlias)->(dbSkip())
	EndDo
Return 

Static Function cSQLDados()
	Local cQuery := ''

	cQuery := "Select SE1.E1_FILIAL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_VALOR, SE1.E1_EMISSAO, " + CRLF
	cQuery += "   SE1.E1_VENCTO, SE1.E1_NUMBOR, SE1.E1_CLIENTE, SE1.E1_IDSPEED, SE1.E1_ITSSIT, " + CRLF
	cQuery += "   YA1.YA1_NRDOC, YA1.YA1_ITSSIT, YA1.YA1_PORTAD, YA1.YA1_AGEDEP, YA1.YA1_CONTA, " + CRLF
	cQuery += "   SA1.A1_LOJA, SA1.A1_NOME " + CRLF
	cQuery += "From " + RetSqlName("SE1") + " SE1 " + CRLF
	cQuery += "   Inner Join " + RetSqlName("YA1") + " YA1 On YA1.YA1_FILIAL = SE1.E1_FILIAL " + CRLF
	cQuery += "      And YA1.YA1_PREFIX = SE1.E1_PREFIXO " + CRLF
	cQuery += "      And YA1.YA1_NUM = SE1.E1_NUM " + CRLF
	cQuery += "      And YA1.YA1_PARCEL = SE1.E1_PARCELA " + CRLF
	cQuery += "      And YA1.YA1_TIPO = SE1.E1_TIPO " + CRLF
	cQuery += "	     And YA1.YA1_SPEED = SE1.E1_IDSPEED " + CRLF
	cQuery += "   Inner Join " + RetSqlName("SA1") + " SA1 On SA1.A1_COD = SE1.E1_CLIENTE And SA1.A1_LOJA = SE1.E1_LOJA "
	cQuery += "Where SE1.E1_IDSPEED <> ' ' " + CRLF
	cQuery += "   And SE1.E1_ITSSIT Not In ('S6','S10') " + CRLF 
	cQuery += "   And SE1.E1_NUMBOR Between '" + MV_PAR01 + "' And '" + MV_PAR02 + "' " + CRLF
	cQuery += "   And SE1.E1_FILIAL Between '" + MV_PAR03 + "' And '" + MV_PAR04 + "' " + CRLF
	cQuery += "   And SE1.E1_PREFIXO Between '" + MV_PAR05 + "' And '" + MV_PAR06 + "' " + CRLF
	cQuery += "   And SE1.E1_NUM Between '" + MV_PAR07 + "' And '" + MV_PAR08 + "' " + CRLF
	cQuery += "   And SE1.E1_TIPO Between '" + MV_PAR09 + "' And '" + MV_PAR10 + "' " + CRLF
	cQuery += "   And SE1.E1_EMISSAO Between '" + DTOS(MV_PAR11) + "' And '" + DTOS(MV_PAR12) + "' " + CRLF
	cQuery += "   And SE1.E1_VENCTO Between '" + DTOS(MV_PAR13) + "' And '" + DTOS(MV_PAR14) + "' " + CRLF
	cQuery += "   And SE1.E1_CLIENTE Between '" + MV_PAR15 + "' And '" + MV_PAR16 + "' " + CRLF
	cQuery += "   And SE1.D_E_L_E_T_ <> '*' " + CRLF
	cQuery += "   And YA1.D_E_L_E_T_ <> '*' " + CRLF

	If !Empty(MV_PAR17)
		cQuery += "   And YA1.YA1_PORTAD = '" + MV_PAR17 + "' " + CRLF
	EndIf

	If !Empty(MV_PAR18)
		cQuery += "   And YA1.YA1_AGEDEP = '" + MV_PAR18 + "' " + CRLF
	EndIf

	If !Empty(MV_PAR19)
		cQuery += "   And YA1.YA1_CONTA = '" + MV_PAR19 + "' " + CRLF
	EndIf
Return cQuery

Static Function ValidPerg()
	Local aPerg := {}
                                                                                          
	aadd(aPerg, {'01','Do Bordero?'	      ,''	,'','mv_ch01','C',06,0,,'G','','MV_PAR01','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'02','Ate o Bordero?'    ,''	,'','mv_ch02','C',06,0,,'G','','MV_PAR02','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'03','Da Filial?'	      ,''	,'','mv_ch03','C',02,0,,'G','','MV_PAR03','','','','','','','','','','','','','','SM0_01','S','','',''})
	aadd(aPerg, {'04','Ate Filial?'       ,''	,'','mv_ch04','C',02,0,,'G','','MV_PAR04','','','','','','','','','','','','','','SM0_01','S','','',''})
	aadd(aPerg, {'05','Do Prefixo?'	      ,''	,'','mv_ch05','C',03,0,,'G','','MV_PAR05','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'06','Ate o Prefixo?'    ,''	,'','mv_ch06','C',03,0,,'G','','MV_PAR06','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'07','Do Titulo?'	      ,''	,'','mv_ch07','C',09,0,,'G','','MV_PAR07','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'08','Ate o Titulo?'     ,''	,'','mv_ch08','C',09,0,,'G','','MV_PAR08','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'09','Do Tipo?'	      ,''	,'','mv_ch09','C',03,0,,'G','','MV_PAR09','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'10','Ate Tipo?'         ,''	,'','mv_ch10','C',03,0,,'G','','MV_PAR10','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'11','Emissao De?'	      ,''	,'','mv_ch11','D',10,0,,'G','','MV_PAR11','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'12','Emissao Ate?'      ,''	,'','mv_ch12','D',10,0,,'G','','MV_PAR12','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'13','Vencimento De?'    ,''	,'','mv_ch13','D',10,0,,'G','','MV_PAR13','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'14','Vencimento Ate?'   ,''	,'','mv_ch14','D',10,0,,'G','','MV_PAR14','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'15','Do Cliente?'       ,''	,'','mv_ch15','C',06,0,,'G','','MV_PAR15','','','','','','','','','','','','','','SA1','S','','',''})
	aadd(aPerg, {'16','Ate o Cliente?'    ,''	,'','mv_ch16','C',06,0,,'G','','MV_PAR16','','','','','','','','','','','','','','SA1','S','','',''})
	aadd(aPerg, {'17','Codigo do Banco?'  ,''   ,'','mv_ch17','C',03,0,,'G','','MV_PAR17','','','','','','','','','','','','','','SA6','S','','',''})
	aadd(aPerg, {'18','Codigo da Agencia?',''   ,'','mv_ch18','C',05,0,,'G','','MV_PAR18','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'19','Codigo da Conta?'  ,''   ,'','mv_ch19','C',10,0,,'G','','MV_PAR19','','','','','','','','','','','','','','','S','','',''})
	
	U_SPEEDSX1(aPerg, cPerg)
Return

Static Function CriaArrays()
	aCamp := {}
	aAdd(aCamp, {"OK"    , , ""            ,                         })
	aAdd(aCamp, {"FILIAL", , "Filial"      , X3Picture("E1_FILIAL")  })
	aAdd(aCamp, {"PREF"  , , "Pref"        , X3Picture("E1_PREFIXO") })
	aAdd(aCamp, {"TITULO", , "Título"      , X3Picture("E1_NUM")     })
	aAdd(aCamp, {"PARC"  , , "Parc"        , X3Picture("E1_PARCELA") })
	aAdd(aCamp, {"TIPO"  , , "Tipo"        , X3Picture("E1_TIPO")    })
	aAdd(aCamp, {"VALOR" , , "Valor"       , X3Picture("E1_VALOR")   })
	aAdd(aCamp, {"EMISSA", , "Emissao"     , X3Picture("E1_EMISSAO") })
	aAdd(aCamp, {"VENC"  , , "Vencimento"  , X3Picture("E1_VENCTO")  })
	aAdd(aCamp, {"BORDER", , "Bordero"     , X3Picture("E1_NUMBOR")  })
	aAdd(aCamp, {"CLIENT", , "Cliente"     , X3Picture("E1_CLIENTE") })
	aAdd(aCamp, {"LOJA"  , , "Loja"        , X3Picture("A1_LOJA")    })
	aAdd(aCamp, {"NRDOC" , , "Nº Doc"      , X3Picture("YA1_NRDOC")  })
	aAdd(aCamp, {"NOMEC" , , "Nome Cliente", X3Picture("A1_NOME")    })

	aCores := {}
	aAdd(aCores, {"AllTrim(TCANC->ITSSIT) == 'S1'" , "BR_AMARELO"})
	aAdd(aCores, {"AllTrim(TCANC->ITSSIT) == 'S3'" , "BR_AZUL"})
	aAdd(aCores, {"AllTrim(TCANC->ITSSIT) == 'S5'" , "BR_VERDE" })
	aAdd(aCores, {"AllTrim(TCANC->ITSSIT) == 'S9'" , "BR_BRANCO"})
	aAdd(aCores, {"AllTrim(TCANC->ITSSIT) == 'S6'" , "BR_PINK"})
	aAdd(aCores, {"AllTrim(TCANC->ITSSIT) == 'S8'" , "BR_MARROM"})
	aAdd(aCores, {"AllTrim(TCANC->ITSSIT) == ''  " , "BR_MARROM"})
	aAdd(aCores, {"AllTrim(TCANC->ITSSIT) == 'S2'" , "BR_VERMELHO"})
	aAdd(aCores, {"AllTrim(TCANC->ITSSIT) == 'S4'" , "BR_LARANJA"})
	aAdd(aCores, {"AllTrim(TCANC->ITSSIT) == 'S10'", "BR_PRETO"})
Return

/*
   'S1'    'SALVO'           
   'S2'    'FALHA'           
   'S3'    'EMITIDO'         
   'S4'    'REJEITADO'       
   'S5'    'REGISTRADO'      
   'S6'    'LIQUIDADO'       
   'S7'    'BAIXADO'         
   'S8'    'PENDENTE'        
   'S9'    'REMESSA'         
   'S10'   'CANCELADO'       
*/

Static Function CriaSize()
	oSize := FwDefSize():New(.T.)

	oSize:lLateral := .F.
	oSize:lProp := .T.
	oSize:AddObject("3NDROW", 100, 50, .T., .T.)
	oSize:Process()

	a3NDROW := {oSize:GetDimension("3NDROW","LININI"),;
				oSize:GetDimension("3NDROW","COLINI"),;
				oSize:GetDimension("3NDROW","LINEND"),;
				oSize:GetDimension("3NDROW","COLEND"),;
				oSize:GetDimension("3NDROW","XSIZE"),;
				oSize:GetDimension("3NDROW","YSIZE")}
Return

Static Function RegsOK(nOpc)
	Local nReg := TCANC->(Recno())

	DbSelectArea("TCANC")

	If nOpc == 1
		RecLock("TCANC",.F.) 
			TCANC->OK := Iif(!IsMark("OK", cMark), cMark, "")
		MsUnlock()

	ElseIf nOpc == 2
		TCANC->(dbGoTop())

		Do While !TCANC->(Eof())
			RecLock("TCANC", .F.)
				TCANC->OK := Iif(!IsMark("OK", cMark), cMark, "")        
			MsUnlock()

			TCANC->(dbSkip())
		EndDo
	EndIF

	TCANC->(DbGoto(nReg))
	oMark:oBrowse:Refresh(.T.)
Return
