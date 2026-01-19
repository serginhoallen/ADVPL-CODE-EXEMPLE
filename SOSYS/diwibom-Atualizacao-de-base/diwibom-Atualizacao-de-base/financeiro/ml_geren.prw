#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_GEREN ³ Autor ³ Jose Vergani         ³ Data³ 16/12/2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio Gerencial Divibom                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄdeÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ML_GEREN()

cString  := "SBM"
titulo   := "Relatorio Gerencial Divibom"
cDesc1   := "Este programa ira emitir relatorio gerencial por vendedor conforme "
cDesc2   := "os parametros estabelecidos                                        "
cDesc3   := "Especifico para a distribuidora Divibom."
tamanho  := "G"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
cPerg    := Padr("MLGERE",Len(SX1->X1_GRUPO))
nTipo    := 0
cCancel  := "*** Cancelado Pelo Operador ***"
lAbortPrint := .F.
oText    := " "
cbcont   := 0
cbtext   := space(10)
li       := 80
m_pag    := 1
nomeprog := wnrel :="ML_GEREN"
nLastKey := 0
_aArqTrb := {}

//Verifica as perguntas selecionadas
_ValidPerg()
Pergunte(cPerg,.F.)

titulo := "Relatorio Gerencial Divibom"

//Envia controle para a funcao SETPRINT
wnrel := SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey==27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey==27
	Return
EndIf

//_qtddias := (mv_par04 - mv_par03 ) //se a diferenca de dias entre as data for maior que 31 a mascara sera sem decimais

If SUBSTR(DTOS(mv_par03),5,2)  == SUBSTR(DTOS(mv_par04),5,2)
	cMesAnoI := SUBSTR(DTOS(mv_par03),5,2) + LEFT(DTOS(mv_par03),4)
	cMesAnoF := SUBSTR(DTOS(mv_par04),5,2) + LEFT(DTOS(mv_par04),4)
	
	cMesAnoI2 := SUBSTR(DTOS(mv_par03),5,2) + LEFT(DTOS(mv_par03),4)
	cMesAnoF2 := SUBSTR(DTOS(mv_par04),5,2) + LEFT(DTOS(mv_par04),4)
	
Else
	cMesAnoI := SUBSTR(DTOS(mv_par03),5,2) + LEFT(DTOS(mv_par03),4)
	cMesAnoF := "12" + LEFT(DTOS(mv_par03),4)
	
	cMesAnoI2 := "01" + LEFT(DTOS(mv_par04),4)
	cMesAnoF2 := SUBSTR(DTOS(mv_par04),5,2) + LEFT(DTOS(mv_par04),4)
EndIf

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

//----------------------------------
// Gera arquivo temporario e imprime
RptStatus({|| RptDetail() })

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_GEREN  ºAutor  ³Microsiga           º Data ³  07/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function rptdetail()

Local cAliasTmp1 := ""
Local cAliasTmp2 := ""
Local cAliasTmp3 := ""
Local cAliasTmp4 := ""
Local cAliasTmp5 := ""
Local cAliasTmp6 := ""
Local cAliasTmp7 := ""
Local cAliasTmp8 := ""
Local cAliasTmp9 := ""
Local cAliasTmpA := ""
Local cAliasTmpB := ""
Local cAliasTmpC := ""
Local cAliasTmpD := ""
Local cAliasTmpE := ""
Local cAliasTmpF := ""
Local _aAreaTmp  := {}
Local _aArea1    := {}
Local _aArea2    := {}
Local _aArea3    := {}
Local _aArea4    := {}
Local _aArea5    := {}
Local _aArea6    := {}
Local _aArea7    := {}
Local _aArea8    := {}
Local _aArea9    := {}
Local _aAreaA    := {}
Local _aAreaB    := {}
Local _aAreaC    := {}
Local _aAreaD    := {}
Local _aAreaE    := {}
Local _aAreaF    := {}
Local cAliasTrb  := GetNextAlias()
Local nPot       := IIF(mv_par07==1,mv_par08,0)
Local _cPot      := ""
Local _cCodVend  := "######"

If nPot != 0
	If nPot == 1
		_cPot := "A"
	ElseIf nPot == 2
		_cPot := "B"
	ElseIf nPot == 3
		_cPot := "C"
	ElseIf nPot == 4
		_cPot := "D"
	Else
		_cPot := "E"
	EndIf
EndIf

// Cria arquivo temporario
u_ArqTrb ("Cria", cAliasTrb, {{"TRB_CODROT" ,"C",03,0},;    // Codigo da rota
										{"TRB_OBJ001" ,"N",14,2},;    // Objetivo do grupo 0001
										{"TRB_OBJ002" ,"N",14,2},;    // Objetivo do grupo 0002
										{"TRB_OBJ003" ,"N",14,2},;    // Objetivo do grupo 0003
										{"TRB_OBJ006" ,"N",14,2},;    // Objetivo do grupo 0006
										{"TRB_OBJTOT" ,"N",14,2},;    // Total dos objetivos
										{"TRB_REA001" ,"N",14,2},;    // Realizado do grupo 0001 Qtde
										{"TRB_REA002" ,"N",14,2},;    // Realizado do grupo 0002 Qtde
										{"TRB_REA003" ,"N",14,2},;    // Realizado do grupo 0003 Qtde
										{"TRB_REA006" ,"N",14,2},;    // Realizado do grupo 0006 Qtde
										{"TRB_REATOT" ,"N",14,2},;    // Total do realizado Qtde
										{"TRB_VLRTOT" ,"N",14,2},;    // Total do realizado Valor
										{"TRB_VAR001" ,"N",14,2},;    // Variacao do grupo 0001
										{"TRB_VAR002" ,"N",14,2},;    // Variacao do grupo 0002
										{"TRB_VAR003" ,"N",14,2},;    // Variacao do grupo 0003
										{"TRB_VAR006" ,"N",14,2},;    // Variacao do grupo 0006
										{"TRB_VARTOT" ,"N",14,2},;    // Total da variacao
										{"TRB_POTENA" ,"N",14,2},;    // Clientes com potencial A
										{"TRB_POTENB" ,"N",14,2},;    // Clientes com potencial B
										{"TRB_POTENC" ,"N",14,2},;    // Clientes com potencial C
										{"TRB_POTEND" ,"N",14,2},;    // Clientes com potencial D
										{"TRB_POTENE" ,"N",14,2},;    // Clientes com potencial E
										{"TRB_POTTOT" ,"N",14,2},;    // Total do potencial
										{"TRB_NRCONS" ,"N",14,2},;    // Numero de conservadoras
										{"TRB_PECONS" ,"N",08,2},;    // Percentual
										{"TRB_FTCONS" ,"N",14,2},;    // Faturamento da conservadora
										{"TRB_CLSCOM" ,"N",14,2},;    // Clientes sem comprar
										{"TRB_PESCOM" ,"N",08,2},;    // Percentual
										{"TRB_VLRIND" ,"N",14,2},;    // Valor da indenizacao
										{"TRB_PERIND" ,"N",08,2},;    // Percentual da indenizacao
										{"TRB_VLRDEV" ,"N",14,2},;    // Valor da Devolucao
										{"TRB_PERDEV" ,"N",10,2},;    // Percentual
										{"TRB_NRVISI" ,"N",06,0},;    // Numero de visitas
										{"TRB_NRPEDI" ,"N",06,0},;    // Numero de pedidos
										{"TRB_ABERTO" ,"N",06,0},;    // Numero de clientes abertos
										{"TRB_FECHAD" ,"N",06,0}},;   // Numero de clientes fechados
										{"TRB_CODROT"},;
										_aArqTrb)

// -------------------------------------------------
// ALIMENTA O ARQUIVO TEMPORARIO COM AS INFORMACOES
// DAS QUERYES
cAliasTmp1 := GetNextAlias()
_sQuery    := ""
_sQuery += " SELECT A3.A3_COD, "
_sQuery += "        A3.A3_NOME "
_sQuery += "   FROM "+RetSQLName("SA3")+" A3 "
_sQuery += "  WHERE A3.A3_FILIAL  = '" + xfilial("SA3") + "' "
_sQuery += "    AND A3.D_E_L_E_T_ = '' "
_sQuery += "    AND A3.A3_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += " ORDER BY A3.A3_COD"
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp1,.F.,.F.)
Do While !(cAliasTmp1)->(Eof())
	
	// inclui os objetivos/metas do vendedor_____________________________________________________________________
	cAliasTmp2 := GetNextAlias()
	_sQuery    := ""
	_sQuery += " SELECT A3.A3_COD, "
	_sQuery += "        A3.A3_NOME, "
	_sQuery += "        ZN.ZN_MESANO, "
	_sQuery += "        ZN.ZN_GRUPO, "
	_sQuery += "        SUM(ZN.ZN_TOTAL) AS META "
	_sQuery += "   FROM "+RetSQLName("SA3")+" A3, "
	_sQuery += "        "+RetSQLName("SZN")+" ZN  "
	_sQuery += "  WHERE A3.A3_FILIAL  = '" + xfilial("SA3") + "' "
	_sQuery += "    AND ZN.ZN_FILIAL  = '" + xfilial("SZN") + "' "
	_sQuery += "    AND A3.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZN.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZN.ZN_VENDE   = A3.A3_COD "
	_sQuery += "    AND ZN.ZN_GRUPO BETWEEN '0001' AND '0007' "
	_sQuery += "    AND ZN.ZN_VENDE   = '"+(cAliasTmp1)->a3_cod+ "' "
	_sQuery += "    AND (( ZN.ZN_MESANO BETWEEN '" + cMesAnoI + "' AND '" + cMesAnoF + "') OR "
	_sQuery += "         ( ZN.ZN_MESANO BETWEEN '" + cMesAnoI2 + "' AND '" + cMesAnoF2 + "')) "
	_sQuery += " GROUP BY A3.A3_COD, "
	_sQuery += "          A3.A3_NOME, "
	_sQuery += "          ZN.ZN_MESANO, "
	_sQuery += "          ZN.ZN_GRUPO "
	_sQuery += " ORDER BY A3.A3_COD "
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp2,.F.,.F.)
	Do While !(cAliasTmp2)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
			reclock(cAliasTrb,.F.)
		Else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		EndIf
		
		Do Case
			Case (cAliasTmp2)->zn_grupo == "0001" //IMPULSE
				(cAliasTrb)->TRB_OBJ001 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0002" //TAKE HOME
				(cAliasTrb)->TRB_OBJ002 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0003" //SCOOPING
				(cAliasTrb)->TRB_OBJ003 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0004" //SECA
				(cAliasTrb)->TRB_OBJ003 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0005" //COBERTURA KARO
				(cAliasTrb)->TRB_OBJ003 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0006" //CARTEDOR
				(cAliasTrb)->TRB_OBJ006 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0007" //MULTIPACK
				(cAliasTrb)->TRB_OBJ001 += (cAliasTmp2)->meta
		EndCase
		(cAliasTrb)->TRB_OBJTOT := (cAliasTrb)->TRB_OBJ001+;
		(cAliasTrb)->TRB_OBJ002+;
		(cAliasTrb)->TRB_OBJ003+;
		(cAliasTrb)->TRB_OBJ006
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp2)->(DbSkip())
		
	EndDo
	(cAliasTmp2)->(DbCloseArea())
	
	// inclui o realizado do vendedor_____________________________________________________________________
	cAliasTmp3 := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT F2.F2_VEND1, "
	_sQuery += "        D2.D2_GRUPO, "
	_sQuery += "        SUM(D2.D2_QTSEGUM) AS LITROS, "
	_sQuery += "        SUM(D2.D2_TOTAL) AS VALOR "
	_sQuery += "   FROM "+RetSqlName("SD2")+" D2, "
	If !Empty(_cPot)
		_sQuery += "        "+RetSqlName("SA1")+" A1, "
	EndIf
	_sQuery += "        "+RetSqlName("SF4")+" F4, "
	_sQuery += "        "+RetSqlName("SF2")+" F2 "
	_sQuery += "  WHERE D2_FILIAL      = '"+xFilial("SD2") + "' "
	_sQuery += "    AND D2.D2_GRUPO BETWEEN '0001' AND '0007' "
	_sQuery += "    AND D2_EMISSAO BETWEEN '" + DTOS(MV_PAR03) + "' AND '"+DTOS(MV_PAR04)+"' "
	_sQuery += "    AND D2.D2_LOCAL    = '01' "
	_sQuery += "    AND D2.D2_TIPO     = 'N' "
	_sQuery += "    AND F2_FILIAL      = '"+xFilial("SF2")+"' "
	_sQuery += "    AND F2.F2_VEND1    = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND D2_DOC         = F2_DOC"
	_sQuery += "    AND D2_SERIE       = F2_SERIE"
	_sQuery += "    AND D2_CLIENTE     = F2_CLIENTE"
	_sQuery += "    AND D2_LOJA        = F2_LOJA"
	If !Empty(_cPot)
		_sQuery += "    AND A1.A1_FILIAL   = '"+xFilial("SA1")+"' "
		_sQuery += "    AND A1.A1_COD      = F2.F2_CLIENTE"
		_sQuery += "    AND A1.A1_LOJA     = F2.F2_LOJA"
		//_sQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
	EndIf
	_sQuery += "    AND F4_FILIAL      = '"+xFilial("SF4")+"' "
	_sQuery += "    AND F4_CODIGO      = D2_TES"
	_sQuery += "    AND F4.F4_CALCLIT  = 'S' "
	_sQuery += "    AND D2.D_E_L_E_T_ = '' "
	_sQuery += "    AND F2.D_E_L_E_T_ = '' "
	_sQuery += "    AND F4.D_E_L_E_T_ = '' "
	_sQuery += " GROUP BY F2.F2_VEND1, "
	_sQuery += "       D2.D2_GRUPO "
	_sQuery += " ORDER BY F2.F2_VEND1, "
	_sQuery += "       D2.D2_GRUPO "
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp3,.F.,.F.)
	Do While !(cAliasTmp3)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
			RECLOCK(cAliasTrb,.F.)
		Else
			RECLOCK(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		EndIf
		
		Do Case
			Case (cAliasTmp3)->d2_grupo == "0001" //IMPULSE
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA001 += (cAliasTmp3)->litros
					// inclui a variacao
					//(cAliasTrb)->TRB_VAR001 := ( (cAliasTrb)->TRB_REA001 / (cAliasTrb)->TRB_OBJ001 ) * 100
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA001 += (cAliasTmp3)->valor
				EndIf
				
			Case (cAliasTmp3)->d2_grupo == "0002" //TAKE HOME
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA002 += (cAliasTmp3)->litros
					// inclui a variacao
					//(cAliasTrb)->TRB_VAR002 := ( (cAliasTrb)->TRB_REA002 / (cAliasTrb)->TRB_OBJ002 ) * 100
				Elseif mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA002 += (cAliasTmp3)->valor
				EndIf
				
			Case (cAliasTmp3)->d2_grupo == "0003" //SCOOPING
				if mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA003 += (cAliasTmp3)->litros
					// inclui a variacao
					//(cAliasTrb)->TRB_VAR003 := ( (cAliasTrb)->TRB_REA003 / (cAliasTrb)->TRB_OBJ003 ) * 100
				elseif mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA003 += (cAliasTmp3)->valor
				endif
				
			Case (cAliasTmp3)->d2_grupo == "0004" //SECA
				If mv_par06 == 2 // valor
					(cAliasTrb)->TRB_REA003 += (cAliasTmp3)->valor
				EndIf
				
			Case (cAliasTmp3)->d2_grupo == "0005" //COBERTURA KARO
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA003 += (cAliasTmp3)->litros
				ElseIf mv_par06 == 2 // valor
					(cAliasTrb)->TRB_REA003 += (cAliasTmp3)->valor
				EndIf
				
			Case (cAliasTmp3)->d2_grupo == "0006" //CARTE DOR
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA006 += (cAliasTmp3)->litros
					// inclui a variacao
					//(cAliasTrb)->TRB_VAR006 := ( (cAliasTrb)->TRB_REA006 / (cAliasTrb)->TRB_OBJ006 ) * 100
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA006 += (cAliasTmp3)->valor
				EndIf
				
			Case (cAliasTmp3)->d2_grupo == "0007" //MULTIPACK
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA001 += (cAliasTmp3)->litros
					// inclui a variacao
					//(cAliasTrb)->TRB_VAR001 := ( (cAliasTrb)->TRB_REA001 / (cAliasTrb)->TRB_OBJ001 ) * 100
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA001 += (cAliasTmp3)->valor
				EndIf
		EndCase
		
		(cAliasTrb)->TRB_REATOT := (cAliasTrb)->TRB_REA001 +;
		(cAliasTrb)->TRB_REA002 +;
		(cAliasTrb)->TRB_REA003 +;
		(cAliasTrb)->TRB_REA006
		
		(cAliasTrb)->TRB_VLRTOT += (cAliasTmp3)->VALOR
		
		//If mv_par06 == 1      // litros
			// inclui a variacao
			//(cAliasTrb)->TRB_VARTOT := ( (cAliasTrb)->TRB_REATOT / (cAliasTrb)->TRB_OBJTOT ) * 100
		//EndIf
		
		(cAliasTrb)->(msunlock())
		
		(cAliasTmp3)->(DbSkip())
	EndDo
	(cAliasTmp3)->(DbCloseArea())
	
	// inclui o numero de clientes___________________________________________________________________________
	/*
	cAliasTmp4 := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT A3.A3_COD, "
	_sQuery += "        A1.A1_POTENCI, "
	_sQuery += "        COUNT(A1.A1_POTENCI) AS NRCLI "
	_sQuery += "   FROM "+RetSQLName("SA1")+" A1, "
	_sQuery += "        "+RetSQLName("SA3")+" A3  "
	_sQuery += "  WHERE A1.A1_FILIAL   = '" + xfilial("SA1") + "' "
	_sQuery += "    AND A3.A3_FILIAL   = '" + xfilial("SA3") + "' "
	_sQuery += "    AND A1.D_E_L_E_T_  = '' "
	_sQuery += "    AND A3.D_E_L_E_T_  = '' "
	_sQuery += "    AND A1.A1_VEND     = A3.A3_COD "
	_sQuery += "    AND A1.A1_VEND     = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND (A1.A1_POSFREG = 'S' "
	_sQuery += "    AND A1.A1_DTCAD    <= '"+dtos(MV_PAR04)+"' "
	_sQuery += "     OR A1.A1_POSFREG  = 'N' "
	_sQuery += "    AND A1.A1_DTCANC   > '"+dtos(MV_PAR04)+"' ) "
	If !Empty(_cPot)
		_sQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
	EndIf
	_sQuery += " GROUP BY A3.A3_COD, "
	_sQuery += "          A1.A1_POTENCI "
	_sQuery += " ORDER BY A3.A3_COD, "
	_sQuery += "          A1.A1_POTENCI "
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp4,.F.,.F.)
	Do While !(cAliasTmp4)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
			reclock(cAliasTrb,.F.)
		Else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		EndIf
		
		Do Case
			Case (cAliasTmp4)->a1_potenci == "A"
				(cAliasTrb)->TRB_POTENA += (cAliasTmp4)->nrcli
			Case (cAliasTmp4)->a1_potenci == "B"
				(cAliasTrb)->TRB_POTENB += (cAliasTmp4)->nrcli
			Case (cAliasTmp4)->a1_potenci == "C"
				(cAliasTrb)->TRB_POTENC += (cAliasTmp4)->nrcli
			Case (cAliasTmp4)->a1_potenci == "D"
				(cAliasTrb)->TRB_POTEND += (cAliasTmp4)->nrcli
			Case (cAliasTmp4)->a1_potenci == "E"
				(cAliasTrb)->TRB_POTENE += (cAliasTmp4)->nrcli
		EndCase
		(cAliasTrb)->TRB_POTTOT := (cAliasTrb)->TRB_POTENA +;
		(cAliasTrb)->TRB_POTENB +;
		(cAliasTrb)->TRB_POTENC +;
		(cAliasTrb)->TRB_POTEND +;
		(cAliasTrb)->TRB_POTENE
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp4)->(dbskip())
		
	EndDo
	(cAliasTmp4)->(DbCloseArea())
	*/
	
	// inclui o numero de conservadoras_____________________________________________________________________
	cAliasTmp5 := GetNextAlias()
	_sQuery    := ""
	_sQuery += ""
	_sQuery += " SELECT A3.A3_COD, "
	_sQuery += "        A1.A1_COD, "
	_sQuery += "        A1.A1_LOJA, "
	_sQuery += "        COUNT(T9.T9_CLIENTE) AS TOTCONS "
	_sQuery += "   FROM "+RetSqlName("SA3")+" A3, "
	_sQuery += "        "+RetSqlName("ST9")+" T9, "
	_sQuery += "        "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	_sQuery += "    AND T9.T9_FILIAL  = '"+XFILIAL("ST9")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND A3.D_E_L_E_T_ = '' "
	_sQuery += "    AND T9.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND T9.T9_CLIENTE = A1.A1_COD  "
	_sQuery += "    AND T9.T9_LOJACLI = A1.A1_LOJA "
	_sQuery += "    AND A1.A1_VEND    = A3.A3_COD "
	_sQuery += "    AND T9.T9_CODFAMI = '000100' "   // familia das conservadoras
	_sQuery += "    AND T9.T9_CLIENTE <> '001839' "  // cliente <> divibom
	_sQuery += "    AND T9.T9_SITBEM  = 'A' "        // situacao do bem Ativo
	_sQuery += "    AND A1.A1_POSFREG = 'S' "        // situacao do cliente Ativo
	If !Empty(_cPot)
		_sQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
	EndIf
	_sQuery += "    AND A1.A1_VEND    = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += " GROUP BY A3.A3_COD, "
	_sQuery += "          A1.A1_COD, "
	_sQuery += "          A1.A1_LOJA "
	_sQuery += " ORDER BY A3.A3_COD, "
	_sQuery += "          A1.A1_COD, "
	_sQuery += "          A1.A1_LOJA "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp5,.f.,.f.)
	Do While !(cAliasTmp5)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
			reclock(cAliasTrb,.F.)
		Else
			reclock(cAliastrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		EndIf
		(cAliasTrb)->TRB_NRCONS += (cAliasTmp5)->totcons
		(cAliasTrb)->TRB_PECONS := ( (cAliasTrb)->TRB_NRCONS / (cAliasTrb)->TRB_POTTOT )
		(cAliasTrb)->TRB_FTCONS := ( (cAliasTrb)->TRB_REATOT / (cAliasTrb)->TRB_NRCONS )
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp5)->(DbSkip())
	EndDo
	(cAliasTmp5)->(DbCloseArea())
	
	// inclui o numero de clientes sem comprar______________________________________________________________
	_dData := (ddatabase - mv_par05)
	cAliasTmp6 := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT A3.A3_COD, "
	_sQuery += "        COUNT(A1.A1_COD) AS NCOMPRA "
	_sQuery += "   FROM "+RetSqlName("SA3")+" A3, "
	_sQuery += "        "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND A3.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.A1_VEND    = A3.A3_COD "
	_sQuery += "    AND A1.A1_ULTCOM  <= '" +DTOS(_dData)+"' "
	_sQuery += "    AND A1.A1_ULTCOM  <> '' "
	_sQuery += "    AND A1.A1_POSFREG = 'S' "
	If !Empty(_cPot)
		_sQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
	EndIf
   _sQuery += "    AND A1.A1_VEND = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += " GROUP BY A3.A3_COD "
	_sQuery += " ORDER BY A3.A3_COD "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp6,.f.,.f.)
	Do While !(cAliasTmp6)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
			reclock(cAliasTrb,.F.)
		Else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		EndIf
		(cAliasTrb)->TRB_CLSCOM += (cAliasTmp6)->ncompra
		(cAliasTrb)->TRB_PESCOM := ( (cAliasTrb)->TRB_CLSCOM / (cAliasTrb)->TRB_POTTOT ) * 100
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp6)->(DbSkip())
	EndDo
	(cAliasTmp6)->(DbCloseArea())
	
	// inclui as indenizacoes pagas___________________________________________________________________
	cAliasTmp7 := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT A3.A3_COD, "
	_sQuery += "        SUM(ZD.ZD_VALOR) AS VLRIND "
	_sQuery += "   FROM "+RetSqlName("SA3")+" A3, "
	_sQuery += "        "+RetSqlName("SZB")+" ZB, "
	_sQuery += "        "+RetSqlName("SZD")+" ZD, "
	_sQuery += "        "+RetSqlName("SA1")+" A1 "
	_sQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	_sQuery += "    AND ZB.ZB_FILIAL  = '"+XFILIAL("SZB")+"' "
	_sQuery += "    AND ZD.ZD_FILIAL  = '"+XFILIAL("SZD")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND A3.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZB.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZD.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.A1_COD     = ZD.ZD_CLIENTE "
	_sQuery += "    AND A1.A1_LOJA    = ZD.ZD_LOJA "
	_sQuery += "    AND A1.A1_VEND    = A3.A3_COD "
	_sQuery += "    AND ZB.ZB_CODIGO  = ZD.ZD_CODIGO "
	_sQuery += "    AND ZB.ZB_MOTIND BETWEEN '001' AND '005' "
	If !Empty(_cPot)
		_sQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
	EndIf
   _sQuery += "    AND A1.A1_VEND = '" + (cAliasTmp1)->a3_cod + "' "
   _sQuery += "    AND ZD.ZD_DTPGIND BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
	_sQuery += " GROUP BY A3.A3_COD "
	_sQuery += " ORDER BY A3.A3_COD "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp7,.f.,.f.)
	Do While !(cAliasTmp7)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
			reclock(cAliasTrb,.F.)
		else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		endif
		
		(cAliasTrb)->TRB_VLRIND += (cAliasTmp7)->vlrind
		(cAliasTrb)->TRB_PERIND := ( (cAliasTrb)->TRB_VLRIND / (cAliasTrb)->TRB_VLRTOT ) * 100
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp7)->(DbSkip())
	EndDo
	(cAliasTmp7)->(DbCloseArea())
	
	// inclui indenizacoes pagas por devolucao via nota fiscal de entrada___________________________
	cAliasTmp8 := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT A3.A3_COD, "
	_sQuery += "        SUM(D1.D1_TOTAL) AS VLRIND "
	_sQuery += "   FROM "+RetSqlName("SA3")+" A3, "
	_sQuery += "        "+RetSqlName("SD1")+" D1, "
	_sQuery += "        "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	_sQuery += "    AND D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND A3.D_E_L_E_T_ = '' "
	_sQuery += "    AND D1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
	_sQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA "
	_sQuery += "    AND A1.A1_VEND    = A3.A3_COD "
	_sQuery += "    AND D1.D1_TIPO    = 'D' "
	_sQuery += "    AND D1.D1_TES     = '025' "
	If !Empty(_cPot)
		_sQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
	EndIf
   _sQuery += "    AND A1.A1_VEND = '" + (cAliasTmp1)->a3_cod + "' "
	_sQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
	_sQuery += " GROUP BY A3.A3_COD "
	_sQuery += " ORDER BY A3.A3_COD "
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp8,.F.,.F.)
	Do While !(cAliasTmp8)->(Eof())
		
		dbselectarea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
			reclock(cAliasTrb,.F.)
		Else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		EndIf
		
		(cAliasTrb)->TRB_VLRIND += (cAliasTmp8)->vlrind
		(cAliasTrb)->TRB_PERIND := ( (cAliasTrb)->TRB_VLRIND / (cAliasTrb)->TRB_VLRTOT ) * 100
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp8)->(DbSkip())
	EndDo
	(cAliasTmp8)->(DbCloseArea())
	
	// inclui as devolucoes____________________________________________________________________________
	// abate as devolucoes do que foi realizado________________________________________________________
	cAliasTmp9 := GetNextAlias()
	_sQuery    := ""
	_sQuery += " SELECT A1.A1_VEND, "
	_sQuery += "        D1.D1_GRUPO, "
	_sQuery += "        D1.D1_TES, "
	_sQuery += "        SUM(D1.D1_QTSEGUM) AS LITROS, "
	_sQuery += "        SUM(D1.D1_TOTAL) AS VLRDEV "
	_sQuery += "   FROM "+RetSqlName("SD1")+" D1, "
	_sQuery += "        "+RetSqlName("SB1")+" B1, "
	_sQuery += "        "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "
	_sQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND D1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND B1.D_E_L_E_T_ = '' "
	_sQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
	_sQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA "
	_sQuery += "    AND D1.D1_TIPO    = 'D' "
	_sQuery += "    AND D1.D1_CF      IN ('1411','1949') "
	_sQuery += "    AND D1.D1_COD     = B1.B1_COD "
	_sQuery += "    AND D1.D1_LOCAL   = '01' "
	If !Empty(_cPot)
		_sQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
	EndIf
   _sQuery += "    AND A1.A1_VEND = '" + (cAliasTmp1)->a3_cod + "' "
	_sQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
	_sQuery += " GROUP BY A1.A1_VEND, "
	_sQuery += "          D1.D1_GRUPO, "
	_sQuery += "          D1.D1_TES "
	_sQuery += " ORDER BY A1.A1_VEND, "
	_sQuery += "          D1.D1_GRUPO, "
	_sQuery += "          D1.D1_TES "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp9,.f.,.f.)
	Do While !(cAliasTmp9)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
			reclock(cAliasTrb,.F.)
		Else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		EndIf
		
		Do Case
			Case (cAliasTmp9)->d1_grupo == "0001"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA001 -= (cAliasTmp9)->litros
					// inclui a variacao
					//(cAliasTrb)->TRB_VAR001 := ( (cAliasTrb)->TRB_REA001 / (cAliasTrb)->TRB_OBJ001 ) * 100
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA001 -= (cAliasTmp9)->vlrdev
				EndIf
				
			Case (cAliasTmp9)->d1_grupo == "0002"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA002 -= (cAliasTmp9)->litros
					// inclui a variacao
					//(cAliasTrb)->TRB_VAR002 := ( (cAliasTrb)->TRB_REA002 / (cAliasTrb)->TRB_OBJ002 ) * 100
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA002 -= (cAliasTmp9)->vlrdev
				EndIf
				
			Case (cAliasTmp9)->d1_grupo == "0003"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA003 -= (cAliasTmp9)->litros
					// inclui a variacao
					//(cAliasTrb)->TRB_VAR003 := ( (cAliasTrb)->TRB_REA003 / (cAliasTrb)->TRB_OBJ003 ) * 100
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA003 -= (cAliasTmp9)->vlrdev
				EndIf
				
			Case (cAliasTmp9)->d1_grupo == "0004"
				if mv_par06 == 2 // valor
					(cAliasTrb)->TRB_REA003 -= (cAliasTmp9)->vlrdev
				endif
				
			Case (cAliasTmp9)->d1_grupo == "0005"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA003 -= (cAliasTmp9)->litros
				ElseIf mv_par06 == 2 // valor
					(cAliasTrb)->TRB_REA003 -= (cAliasTmp9)->vlrdev
				EndIf
				
			Case (cAliasTmp9)->d1_grupo == "0006"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA006 -= (cAliasTmp9)->litros
					// inclui a variacao
					//(cAliasTrb)->TRB_VAR006 := ( (cAliasTrb)->TRB_REA006 / (cAliasTrb)->TRB_OBJ006 ) * 100
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA006 -= (cAliasTmp9)->vlrdev
				EndIf
				
			Case (cAliasTmp9)->d1_grupo == "0007"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA001 -= (cAliasTmp9)->litros
					// inclui a variacao
					//(cAliasTrb)->TRB_VAR001 := ( (cAliasTrb)->TRB_REA001 / (cAliasTrb)->TRB_OBJ001 ) * 100
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA001 -= (cAliasTmp9)->vlrdev
				EndIf
		EndCase
		
		(cAliasTrb)->TRB_REATOT := (cAliasTrb)->TRB_REA001 +;
		(cAliasTrb)->TRB_REA002 +;
		(cAliasTrb)->TRB_REA003 +;
		(cAliasTrb)->TRB_REA006
		
		(cAliasTrb)->TRB_VLRTOT -= (cAliasTmp9)->vlrdev
		
		//(cAliasTrb)->TRB_VLRDEV += (cAliasTmp9)->vlrdev
		//(cAliasTrb)->TRB_PERDEV := ( (cAliasTrb)->TRB_VLRDEV / (cAliasTrb)->TRB_VLRTOT ) * 100
		
		//If mv_par06 == 1      // litros
			// inclui a variacao
		   //(cAliasTrb)->TRB_VARTOT := ( (cAliasTrb)->TRB_REATOT / (cAliasTrb)->TRB_OBJTOT ) * 100
		//EndIf
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp9)->(DbSkip())
	EndDo
	(cAliasTmp9)->(DbCloseArea())
	
	// no calculo do percentual retirado as devolucoes do TES 069 (conforme decisao dia 09/05/08)
	cAliasTmpD := GetNextAlias()
	_sQuery    := ""
	_sQuery += " SELECT A1.A1_VEND, "
	_sQuery += "        D1.D1_GRUPO, "
	_sQuery += "        D1.D1_TES, "
	_sQuery += "        SUM(D1.D1_QTSEGUM) AS LITROS, "
	_sQuery += "        SUM(D1.D1_TOTAL) AS VLRDEV "
	_sQuery += "   FROM "+RetSqlName("SD1")+" D1, "
	_sQuery += "        "+RetSqlName("SB1")+" B1, "
	_sQuery += "        "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "
	_sQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND D1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND B1.D_E_L_E_T_ = '' "
	_sQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
	_sQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA "
	_sQuery += "    AND D1.D1_TIPO    = 'D' "
	_sQuery += "    AND D1.D1_TES     = '005' "
	_sQuery += "    AND D1.D1_COD     = B1.B1_COD "
	_sQuery += "    AND D1.D1_LOCAL   = '01' "
	If !Empty(_cPot)
		_sQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
	EndIf
	_sQuery += "    AND A1.A1_VEND = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
	_sQuery += " GROUP BY A1.A1_VEND, "
	_sQuery += "          D1.D1_GRUPO, "
	_sQuery += "          D1.D1_TES "
	_sQuery += " ORDER BY A1.A1_VEND, "
	_sQuery += "          D1.D1_GRUPO, "
	_sQuery += "          D1.D1_TES "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmpD,.f.,.f.)
	Do While !(cAliasTmpD)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
			reclock(cAliasTrb,.F.)
		Else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		EndIf
		
		(cAliasTrb)->TRB_VLRDEV += (cAliasTmpD)->vlrdev
		(cAliasTrb)->TRB_PERDEV := ( (cAliasTrb)->TRB_VLRDEV / (cAliasTrb)->TRB_VLRTOT ) * 100
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmpD)->(DbSkip())
	EndDo
	(cAliasTmpD)->(DbCloseArea())
	
	// inclui o numero de visitas do roteiro______________________________________
	cAliasTmpA := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT ZX.ZX_VEND, "
	_sQuery += "        SUM(ZX_CLIVIS) AS QTVIS, "
	_sQuery += "        SUM(ZX_CLIATE) AS QTPED "
	_sQuery += "   FROM "+RetSqlName("SZX")+" ZX "
	_sQuery += "  WHERE ZX.ZX_FILIAL  = '" + xFilial("SZX") + "' "
	_sQuery += "    AND ZX.D_E_L_E_T_ = '' "
   _sQuery += "    AND ZX.ZX_VEND = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND ZX.ZX_DATA BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' "
	_sQuery += " GROUP BY ZX.ZX_VEND "
	_sQuery += " ORDER BY ZX.ZX_VEND "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmpA,.F.,.F.)
	Do While !(cAliasTmpA)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(dbseek((cAliasTmp1)->a3_cod))
			reclock(cAliasTrb,.F.)
		Else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		EndIf
		
		(cAliasTrb)->TRB_NRVISI += (cAliasTmpA)->qtvis
		(cAliasTrb)->TRB_NRPEDI += (cAliasTmpA)->qtped
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmpA)->(dbskip())
	EndDo
	(cAliasTmpA)->(DbCloseArea())
	
	// inclui o numero de clientes abertos___________________________________________________________________
	cAliasTmpB := GetNextAlias()
	_sQuery    := ""
	_sQuery += " SELECT A1.A1_VEND, "
	_sQuery += "        COUNT(A1.A1_COD) AS ABERTO "
	_sQuery += "   FROM "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE A1.A1_FILIAL  = '" + xfilial("SA1") + "' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	If !Empty(_cPot)
		_sQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
	EndIf
   _sQuery += "    AND A1.A1_VEND = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND A1.A1_DTCAD BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"'"
	_sQuery += "    AND A1.A1_DTCANC  = '' "
	_sQuery += " GROUP BY A1.A1_VEND "
	_sQuery += " ORDER BY A1.A1_VEND "
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmpB,.F.,.F.)
	Do While !(cAliasTmpB)->(Eof())
		
		DbSelectArea(cAliasTrb)
		if (cAliasTrb)->(dbseek((cAliasTmp1)->a3_cod))
			reclock(cAliasTrb,.F.)
		else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		endif
		(cAliasTrb)->TRB_ABERTO := (cAliasTmpB)->aberto
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmpB)->(DbSkip())
	EndDo
	(cAliasTmpB)->(DbCloseArea())
	
	// inclui o numero de clientes fechados______________________________________
	cAliasTmpC := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT A1.A1_VEND, "
	_sQuery += "        COUNT(A1.A1_COD) AS FECHADO "
	_sQuery += "   FROM "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE A1.A1_FILIAL  = '" + xfilial("SA1") + "' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	If !Empty(_cPot)
		_sQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
	EndIf
	_sQuery += "    AND A1.A1_VEND    = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND A1.A1_DTCANC  BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"'"
	_sQuery += " GROUP BY A1.A1_VEND "
	_sQuery += " ORDER BY A1.A1_VEND "
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmpC,.F.,.F.)
	Do While !(cAliasTmpC)->(Eof())
		
		DbSelectArea(cAliasTrb)
		if (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
			reclock(cAliasTrb,.F.)
		else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		endif
		(cAliasTrb)->TRB_FECHAD := (cAliasTmpC)->fechado
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmpC)->(DbSkip())
	enddo
	(cAliasTmpC)->(DbCloseArea())
	
	(cAliasTmp1)->(DbSkip())
	
enddo
(cAliasTmp1)->(DbCloseArea())

//REALIZA O CALCULO DAS VARIACOES
DbSelectArea(cAliasTrb)
(cAliasTrb)->(DbGoTop())
Do While !(cAliasTrb)->(EOF())
   
   If _cCodVend != (cAliasTrb)->TRB_CODROT
      RecLock(cAliasTrb,.F.)
      _cCodVend := (cAliasTrb)->TRB_CODROT
   EndIf
   
   (cAliasTrb)->TRB_VAR001 := ( (cAliasTrb)->TRB_REA001 / (cAliasTrb)->TRB_OBJ001 ) * 100
   (cAliasTrb)->TRB_VAR002 := ( (cAliasTrb)->TRB_REA002 / (cAliasTrb)->TRB_OBJ002 ) * 100
   (cAliasTrb)->TRB_VAR003 := ( (cAliasTrb)->TRB_REA003 / (cAliasTrb)->TRB_OBJ003 ) * 100
   (cAliasTrb)->TRB_VAR006 := ( (cAliasTrb)->TRB_REA006 / (cAliasTrb)->TRB_OBJ006 ) * 100
   (cAliasTrb)->TRB_VARTOT := ( (cAliasTrb)->TRB_REATOT / (cAliasTrb)->TRB_OBJTOT ) * 100
   
   MsUnlock(cAliasTrb)
   
   (cAliasTrb)->(DbSkip())
EndDo

// ------------------------------------------------------------------------------------------------
// inicio da impressao
// ------------------------------------------------------------------------------------------------
If mv_par06 == 1     // litros
	//                   1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2
	//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
	cabec1 := "ROTA [                 O B J E T I V O   LITROS                ]  [                R E A L I Z A D O   LITROS             ]   [      V A R I A C A O  %             ]   [  N R.  C L I E N T E S       ]  [ CONSV.  ( % ) ]"
	cabec2 := "     [  IMP+MTPK  TAKE HOME  SCO+SEC+KA  CARTEDOR        TOTAL ]  [ IMP+MTKP TAKE HOME   SCO+SEC+KA  CARTEDOR      TOTAL  ]   [ IMPU    TAKE    SCOO    CART    TOT ]   [  A    B    C    D    E   TOT ]  [               ]"
	//
ElseIf mv_par06 == 2 // real
	//                   1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2
	//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
	cabec1 := "ROTA [                 O B J E T I V O   LITROS                ]  [                R E A L I Z A D O   REAIS              ]   [      V A R I A C A O  %             ]   [  N R.  C L I E N T E S       ]  [ CONSV.  ( % ) ]"
	cabec2 := "     [  IMP+MTPK  TAKE HOME  SCO+SEC+KA  CARTEDOR        TOTAL ]  [ IMP+MTKP TAKE HOME   SCO+SEC+KA  CARTEDOR      TOTAL  ]   [ IMPU    TAKE    SCOO    CART    TOT ]   [  A    B    C    D    E   TOT ]  [               ]"
	//
EndIf

_Vez:=1
tot_obj001 := 0
tot_obj002 := 0
tot_obj003 := 0
tot_obj006 := 0
tot_objtot := 0
tot_rea001 := 0
tot_rea002 := 0
tot_rea003 := 0
tot_rea006 := 0
tot_reatot := 0
tot_vlrtot := 0
tot_var001 := 0
tot_var002 := 0
tot_var003 := 0
tot_var006 := 0
tot_vartot := 0
tot_potena := 0
tot_potenb := 0
tot_potenc := 0
tot_potend := 0
tot_potene := 0
tot_pottot := 0
tot_nrcons := 0

dbselectarea(cAliasTrb)
(cAliasTrb)->(dbgotop())

setregua(lastrec())

dbselectarea(cAliasTrb)
(cAliasTrb)->(dbgotop())
Do While !(cAliasTrb)->(eof())
	
	incregua()
	
	If li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	EndIf
	
	If _Vez == 1
		@ li, 000 psay "Periodo de " + dtoc(mv_par03) + " ate " + dtoc(mv_par04)
		li++
		li++
		_Vez := 2
	EndIf
	
	@ li, 000 psay (cAliasTrb)->TRB_CODROT     picture "@!"
	
	//If _qtddias > 31       // se quantidade de dias > 31  - Adelar 05/01/07
	//	@ li, 006 psay TRB_OBJ001     picture "@E 9,999,999"
	//	@ li, 018 psay TRB_OBJ002     picture "@E 9,999,999"
	//	@ li, 029 psay TRB_OBJ003     picture "@E 9,999,999"
	//	@ li, 040 psay TRB_OBJ006     picture "@E 9,999,999"
	//	@ li, 052 psay TRB_OBJTOT     picture "@E 99,999,999"
		//
	//Else
	@ li, 006 psay (cAliasTrb)->TRB_OBJ001     picture "@E 99,999.99"
	@ li, 018 psay (cAliasTrb)->TRB_OBJ002     picture "@E 99,999.99"
	@ li, 029 psay (cAliasTrb)->TRB_OBJ003     picture "@E 99,999.99"
	@ li, 040 psay (cAliasTrb)->TRB_OBJ006     picture "@E 99,999.99"
	@ li, 052 psay (cAliasTrb)->TRB_OBJTOT     picture "@E 999,999.99"
	//EndIf
	
	@ li, 066 psay (cAliasTrb)->TRB_REA001     picture "@E 999,999.99"
	@ li, 077 psay (cAliasTrb)->TRB_REA002     picture "@E 999,999.99"
	@ li, 088 psay (cAliasTrb)->TRB_REA003     picture "@E 999,999.99"
	@ li, 099 psay (cAliasTrb)->TRB_REA006     picture "@E 999,999.99"
	@ li, 111 psay (cAliasTrb)->TRB_REATOT     picture "@E 999,999.99"
	
	@ li, 126 psay (cAliasTrb)->TRB_VAR001     picture "@E 9999.99"
	@ li, 134 psay (cAliasTrb)->TRB_VAR002     picture "@E 9999.99"
	@ li, 142 psay (cAliasTrb)->TRB_VAR003     picture "@E 9999.99"
	@ li, 150 psay (cAliasTrb)->TRB_VAR006     picture "@E 9999.99"
	@ li, 157 psay (cAliasTrb)->TRB_VARTOT     picture "@E 9999.99"
	
	@ li, 169 psay (cAliasTrb)->TRB_POTENA     picture "@E 999"
	@ li, 174 psay (cAliasTrb)->TRB_POTENB     picture "@E 999"
	@ li, 179 psay (cAliasTrb)->TRB_POTENC     picture "@E 999"
	@ li, 184 psay (cAliasTrb)->TRB_POTEND     picture "@E 999"
	@ li, 189 psay (cAliasTrb)->TRB_POTENE     picture "@E 999"
	@ li, 194 psay (cAliasTrb)->TRB_POTTOT     picture "@E 9999"
	
	@ li, 204 psay TRB_NRCONS     picture "@E 9999"
	@ li, 211 psay TRB_PECONS     picture "@E 999.99"
	
	// totais objetivos
	tot_obj001 += (cAliasTrb)->TRB_OBJ001
	tot_obj002 += (cAliasTrb)->TRB_OBJ002
	tot_obj003 += (cAliasTrb)->TRB_OBJ003
	tot_obj006 += (cAliasTrb)->TRB_OBJ006
	tot_objtot += (cAliasTrb)->TRB_OBJTOT
	
	// totais realizados
	tot_rea001 += (cAliasTrb)->TRB_REA001
	tot_rea002 += (cAliasTrb)->TRB_REA002
	tot_rea003 += (cAliasTrb)->TRB_REA003
	tot_rea006 += (cAliasTrb)->TRB_REA006
	tot_reatot += (cAliasTrb)->TRB_REATOT
	tot_vlrtot += (cAliasTrb)->TRB_VLRTOT
	
	// totais dos potenciais
	tot_potena += (cAliasTrb)->TRB_POTENA
	tot_potenb += (cAliasTrb)->TRB_POTENB
	tot_potenc += (cAliasTrb)->TRB_POTENC
	tot_potend += (cAliasTrb)->TRB_POTEND
	tot_potene += (cAliasTrb)->TRB_POTENE
	tot_pottot += (cAliasTrb)->TRB_POTTOT
	
	//totais das variacoes
	tot_var001 += (cAliasTrb)->TRB_VAR001
	tot_var002 += (cAliasTrb)->TRB_VAR002
	tot_var003 += (cAliasTrb)->TRB_VAR003
	tot_var006 += (cAliasTrb)->TRB_VAR006
	tot_vartot += (cAliasTrb)->TRB_VARTOT
	
	tot_nrcons += TRB_NRCONS
	
	li:=li+1
	
	(cAliasTrb)->(DbSkip())
	
EndDo

li++
li++

//totais dos objetivos
//If _qtddias > 31       // se quantidade de dias > 31
//	@ li, 005 psay TOT_OBJ001  picture "@E 99,999,999"
//	@ li, 017 psay TOT_OBJ002  picture "@E 99,999,999"
//	@ li, 028 psay TOT_OBJ003  picture "@E 99,999,999"
//	@ li, 039 psay TOT_OBJ006  picture "@E 99,999,999"
//	@ li, 052 psay TOT_OBJTOT  picture "@E 99,999,999"
//Else
@ li, 005 psay TOT_OBJ001  picture "@E 999,999.99"
@ li, 017 psay TOT_OBJ002  picture "@E 999,999.99"
@ li, 028 psay TOT_OBJ003  picture "@E 999,999.99"
@ li, 039 psay TOT_OBJ006  picture "@E 999,999.99"
@ li, 052 psay TOT_OBJTOT  picture "@E 999,999.99"
//EndIf

//totais realizados
@ li, 065 psay TOT_REA001  picture "@E 999,999.99"
@ li, 076 psay TOT_REA002  picture "@E 999,999.99"
@ li, 087 psay TOT_REA003  picture "@E 999,999.99"
@ li, 098 psay TOT_REA006  picture "@E 999,999.99"
@ li, 110 psay TOT_REATOT  picture "@E 9,999,999.99"

//totais percentuais de variacao litros
If mv_par06 == 1
	@ li, 126 psay ((TOT_REA001/TOT_OBJ001)*100) picture "999.99"
	@ li, 134 psay ((TOT_REA002/TOT_OBJ002)*100) picture "999.99"
	@ li, 142 psay ((TOT_REA003/TOT_OBJ003)*100) picture "999.99"
	@ li, 150 psay ((TOT_REA006/TOT_OBJ006)*100) picture "999.99"
	@ li, 157 psay ((TOT_REATOT/TOT_OBJTOT)*100) picture "999.99"
	
	//@ li, 126 psay TOT_VAR001 picture "9999.99"
	//@ li, 134 psay TOT_VAR002 picture "9999.99"
	//@ li, 142 psay TOT_VAR003 picture "9999.99"
	//@ li, 150 psay TOT_VAR006 picture "9999.99"
	//@ li, 157 psay TOT_VARTOT picture "9999.99"
	
EndIf

//totais dos potenciais
@ li, 168 psay TOT_POTENA   picture "@E 9999"
@ li, 173 psay TOT_POTENB   picture "@E 9999"
@ li, 178 psay TOT_POTENC   picture "@E 9999"
@ li, 183 psay TOT_POTEND   picture "@E 9999"
@ li, 188 psay TOT_POTENE   picture "@E 9999"
@ li, 194 psay TOT_POTTOT   picture "@E 9999"

@ li, 203 psay TOT_NRCONS   picture "@E 99999"
@ li, 211 psay (TOT_NRCONS/TOT_POTTOT) picture "@E 999.99"

li+=4
@ li, 000 psay "___________________________________________________________________________________________________________________________________________________________________________________________________________________________"
li+=2
@ li, 000 psay "ROTA [  FATURAMENTO        N.CLIENTES         ( % )    ]    [  INDENIZACAO      ( % )          RET.MERCADORIA    ( % )    ]   [      P O S I T I V A C A O          ]   [  CLIENTES        CLIENTES    ]      FATURAMENTO       "
li++
@ li, 000 psay "     [  CONSERVADORA       S/ COMPRAR "+space(02)+"      " + space(08) + " ]    [   V A L O R                      V A L O R                  ]   [    NR VISITAS     NR PEDIDOS        ]   [   ABERTOS        FECHADOS    ]      P/CLIENTE"
li++
@ li, 000 psay "___________________________________________________________________________________________________________________________________________________________________________________________________________________________"
li++

tot_ftcons := 0
tot_clscom := 0
tot_vlrind := 0
tot_vlrdev := 0
tot_nrpedi := 0
tot_nrvisi := 0
tot_aberto := 0
tot_fechad := 0
tot_fclien := 0
tot_totave := 0
_nTM01 := 0
_nTM02 := 0
_Vez   := 1

DbSelectArea(cAliasTrb)
(cAliasTrb)->(DbGoTop())

SetRegua(LASTREC())

DbSelectArea(cAliasTrb)
(cAliasTrb)->(DbGoTop())
Do While ! (cAliasTrb)->(EOF())
	
	incregua()
	
	if _Vez == 1
		@ li, 000 psay "Periodo de " + dtoc(mv_par03) + " ate " + dtoc(mv_par04)
		li++
		li++
		_Vez := 2
	endif
	
	@ li, 000 psay (cAliasTrb)->TRB_CODROT  picture "@!"
	
	@ li, 008 psay (cAliasTrb)->TRB_FTCONS  picture "@E 9,999,999.99"
	
	@ li, 029 psay (cAliasTrb)->TRB_CLSCOM  picture "@E 99999"
	@ li, 044 psay (cAliasTrb)->TRB_PESCOM  picture "@E 999.99"
	
	@ li, 061 psay (cAliasTrb)->TRB_VLRIND  picture "@E 9,999,999.99"
	@ li, 079 psay (cAliasTrb)->TRB_PERIND  picture "@E 999.99"
	
	@ li, 092 psay (cAliasTrb)->TRB_VLRDEV  picture "@E 9,999,999.99"
	@ li, 112 psay (cAliasTrb)->TRB_PERDEV  picture "@E 9,999.99"
	
	@ li, 135 psay (cAliasTrb)->TRB_NRVISI  picture "@E 99999"
	@ li, 150 psay (cAliasTrb)->TRB_NRPEDI  picture "@E 99999"
	
	@ li, 174 psay (cAliasTrb)->TRB_ABERTO  picture "@E 99999"
	@ li, 190 psay (cAliasTrb)->TRB_FECHAD  picture "@E 99999"
	
	_fc := ( (cAliasTrb)->TRB_REATOT / (cAliasTrb)->TRB_POTTOT )
	@ li, 205 psay _fc         picture "@E 99,999.99"
	
	// totais
	tot_ftcons += (cAliasTrb)->TRB_FTCONS
	tot_clscom += (cAliasTrb)->TRB_CLSCOM
	tot_vlrind += (cAliasTrb)->TRB_VLRIND
	tot_vlrdev += (cAliasTrb)->TRB_VLRDEV
	tot_nrpedi += (cAliasTrb)->TRB_NRPEDI
	tot_nrvisi += (cAliasTrb)->TRB_NRVISI
	tot_aberto += (cAliasTrb)->TRB_ABERTO
	tot_fechad += (cAliasTrb)->TRB_FECHAD
	tot_fclien += _fc
	tot_totave += 1
	
	li := li + 1
	
	(cAliasTrb)->(dbskip())
	
enddo
li++
li++
@ li, 008 psay tot_ftcons/tot_totave         picture "@E 9,999,999.99"
@ li, 029 psay tot_clscom                    picture "@E 99999"
@ li, 044 psay (tot_clscom/tot_pottot)*100   picture "@E 999.99"
@ li, 061 psay tot_vlrind                    picture "@E 9,999,999.99"
@ li, 079 psay (tot_vlrind/tot_vlrtot)*100   picture "@E 999.99"
@ li, 092 psay tot_vlrdev                    picture "@E 9,999,999.99"
@ li, 112 psay (tot_vlrdev/tot_vlrtot)*100   picture "@E 999.99"
@ li, 135 psay tot_nrvisi                    picture "@E 99999"
@ li, 150 psay tot_nrpedi                    picture "@E 99999"
@ li, 174 psay tot_aberto                    picture "@E 99999"
@ li, 190 psay tot_fechad                    picture "@E 99999"
@ li, 205 psay tot_fclien/tot_totave         picture "@E 99,999.99"

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

Set Device To Screen

Set Printer To

If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_GEREN  ºAutor  ³Microsiga           º Data ³  07/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria Perguntas no SX1                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _ValidPerg()

local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3  GRPSXG
AADD(_aRegs,{cPerg,"01","Vendedor de                     ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",            "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "SA3", ""})
AADD(_aRegs,{cPerg,"02","Vendedor ate                    ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",   "mv_par02", "",            "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "SA3", ""})
AADD(_aRegs,{cPerg,"03","Periodo  de                     ?", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",   "mv_par03", "",            "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg,"04","Periodo ate                     ?", "",    "",    "mv_ch4", "D", 08, 0,  0,     "G", "",   "mv_par04", "",            "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg,"05","Nao compra (N) dias             ?", "",    "",    "mv_ch5", "N", 03, 0,  0,     "G", "",   "mv_par05", "",            "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg,"06","Litros/Reais                    ?", "",    "",    "mv_ch6", "N", 01, 0,  0,     "C", "",   "mv_par06", "Litros",      "",           "",           "",   "",   "Reais",       "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg,"07","Considerar Param. Abaixo        ?", "",    "",    "mv_ch7", "N", 01, 0,  0,     "C", "",   "mv_par07", "Sim",         "",           "",           "",   "",   "Nao",         "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg,"08","Potencial                       ?", "",    "",    "mv_ch8", "N", 01, 0,  0,     "C", "",   "mv_par08", "Potencial A", "",           "",           "",   "",   "Potencial B", "",           "",           "",   "",   "Potencial C",   "",              "",              "",   "",   "Potencial D",   "",              "",              "",   "",   "Potencial E",   "",      "",      "",   "",    ""})

DbSelectArea ("SX1")
DbSetOrder (1)
For _i:=1 To Len(_aRegs)
	If ! DbSeek(cPerg+_aRegs[_i,2])
		RecLock("SX1",.T.)
	Else
		RecLock("SX1",.F.)
	EndIf
	For _j:=1 To FCount()
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left(fieldname(_j),6) != "X1_CNT" .and. fieldname(_j) != "X1_PRESEL"
			FieldPut(_j, _aRegs [_i, _j])
		Endif
	Next _j
	MsUnlock("SX1")
Next _i

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek(cPerg,.T.)
Do While !eof() .and. x1_grupo == cPerg
	If ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock ("SX1", .F.)
		dbdelete()
		msunlock("SX1")
	EndIf
	DbSkip()
EndDo

restarea(_aArea)

Return
