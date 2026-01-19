/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DvImprIn  ³ Autor ³  Eleandro Casagrande  ³ Data ³ Dez/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao da indenizacao                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function DW_INDE2()
	//O programa DW_INDE2 não será utilizado, suas opções foram agrupadas no DV_INDE2
	U_DV_INDE2()
	
Return

cPerg :=Padr("DV_INDE2",Len(SX1->X1_GRUPO))
_ValidPerg()
pergunte(cPerg,.F.)

//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro         ³
//³ mv_par01              Codigo de             ³
//³ mv_par02              Codigo ate            ³
//³ mv_par03              Data de               ³
//³ mv_par04              Data ate              ³
//³ mv_par06              Emissao NF de ?       ³
//³ mv_par07              Emissao NF de ?       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString  := "SZB"
cDesc1   := OemToAnsi("Este programa tem como objetivo, imprimir as indenizacoes")
cDesc2   := OemToAnsi("importadas do palm ou manuais")
cDesc3   := ""
tamanho  := "M"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "DW_INDE2"
wnrel    := nomeprog
aLinha   := {}
nLastKey := 0
titulo   := "Indenizacoes"
cCancel  := "***** CANCELADO PELO OPERADOR *****"
aOrd     := {"Por Codigo"}

//SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,tamanho)

SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Set Filter To
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
Endif

//Impressao do relatorio
RptStatus({|| RptDetail() })

Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao relatorio                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function RptDetail()

Local _aArea    := GetArea()
Local _aAreaSZC := {}
Local cTmpAlias := ""
Local _sQuery   := ""

li       := 80
m_pag    := 01
//          1  		  2			3			 4			  5			6			 7			  8			9			 0			  1			2			 3			  4			5
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
cabec1 := " Cd.Indeni  Cliente     Nome Cliente                           Vendedor     Qtd. Itens      Valor Indeni.     Nota Fiscal                      "
cabec2 := ""
                     
		
cTmpAlias := GetNextAlias()
_sQuery := ""
_sQuery := "SELECT SZB.ZB_CODIGO, "
_sQuery += "       SZB.ZB_CLIENTE, "
_sQuery += "       SZB.ZB_LOJA, "
_sQuery += "       SZB.ZB_AFIXO, "
_sQuery += "       SZB.ZB_DATA, "
_sQuery += "       SZB.ZB_LOTE, "
_sQuery += "       SZB.ZB_MOTIND, "
_sQuery += "       SZB.ZB_TOTAL, "
_sQuery += "       SZB.ZB_NOTA, "
_sQuery += "       SZB.ZB_OBSERV, "
_sQuery += "       SA1.A1_COD, "
_sQuery += "       SA1.A1_NREDUZ, "
_sQuery += "       SA1.A1_NOME, "
_sQuery += "       SA1.A1_END, "
_sQuery += "       SA1.A1_BAIRRO, "
_sQuery += "       SA1.A1_CEP, "
_sQuery += "       SA1.A1_MUN, "
_sQuery += "       SA1.A1_EST, "
_sQuery += "       SA1.A1_TEL, "
_sQuery += "       SA1.A1_TEL1, "
_sQuery += "       SA1.A1_TEL2, "
_sQuery += "       SA1.A1_VEND "
_sQuery += "  FROM "+RetSqlName("SZB")+" SZB, "
_sQuery += "       "+RetSqlName("SA1")+" SA1 "
_sQuery += " WHERE SZB.D_E_L_E_T_ = '' "
_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
_sQuery += "   AND SZB.ZB_FILIAL  = '"+xFilial("SZB")+"' "
_sQuery += "   AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
_sQuery += "   AND SZB.ZB_CLIENTE = SA1.A1_COD "
_sQuery += "   AND SZB.ZB_LOJA    = SA1.A1_LOJA "
_sQuery += "   AND SZB.ZB_CODIGO  BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += "   AND SZB.ZB_DATA    BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
_sQuery += "   AND SA1.A1_VEND    BETWEEN '"+mv_par08+"' AND '"+mv_par09+"' "
_sQuery += "   AND SZB.ZB_MOTIND  <> '006' "
_sQuery += " ORDER BY SZB.ZB_CODIGO"
DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), cTmpAlias, .F., .T.)
TCSetField (cTmpAlias, "ZB_DATA",  "D")




for _ix:=1 to mv_par05
	
	_cCliente := ZB_CLIENTE
	_cLojClie := ZB_LOJA
	_cAtivoFx := ZB_AFIXO
	
	If li>=60
		li := 01
		
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
		
		li:=li+2
	EndIf
	
	(cTmpAlias)->(DBGoTop())
	_cVend :=(cTmpAlias)->A1_VEND
		
	Do While !(cTmpAlias)->(Eof())
		
		
		incproc()
		
		If li>=60
			li := 01
			
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
			
			li++
		EndIf 
		
		If (cTmpAlias)->A1_VEND <> _cVend
			li++
		Endif
			
		_cDocSaida := 	U_DocSaida((cTmpAlias)->ZB_CLIENTE,(cTmpAlias)->ZB_LOJA,  mv_par06,mv_par07, )

		if mv_par10 == 1 .or. (!Empty(_cDocSaida) .and. mv_par01 == 2)
		
			@ li, 002 PSAY (cTmpAlias)->ZB_CODIGO
			@ li, 011 PSAY (cTmpAlias)->ZB_CLIENTE+"-"+(cTmpAlias)->ZB_LOJA
			@ li, 022 PSAY (cTmpAlias)->A1_NOME
			@ li, 068 PSAY (cTmpAlias)->A1_VEND
			
			_nTotInd := U_TotIndeni((cTmpAlias)->ZB_CLIENTE)
			_nVlrInd := U_VlrIndeni((cTmpAlias)->ZB_CLIENTE)
			
			@ li, 080 PSAY transform(_nTotInd, "999")
			@ li, 092 PSAY transform(_nVlrInd, "9,999,999.99")
			
			//@ li, 110 PSAY DocSaida(mv_par06,mv_par07, (cTmpAlias)->ZB_CLIENTE,(cTmpAlias)->ZB_LOJA )
			@ li, 110 PSAY _cDocSaida
			
			
			
		Endif
		
		li++
		
		
		_cVend := (cTmpAlias)->A1_VEND
		(cTmpAlias)->(DbSkip())
		
	enddo
	
	
	li := 80
	
next _ix


(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_FLUSH()

Return










//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _ValidPerg()

local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}

//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3  GRPSXG
AADD(_aRegs,{cPerg, "01", "Codigo de                    ?", "",  "",	  "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",	 "",	 "",              "",              "",              "",  "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
AADD(_aRegs,{cPerg, "02", "Codigo ate                   ?", "",	 "",	  "mv_ch2", "C", 06, 0,  0,     "G", "",   "mv_par02", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",     "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",  "", ""})
AADD(_aRegs,{cPerg, "03", "Data de                      ?", "",	 "", 	  "mv_ch3", "D", 08, 0,  0,     "G", "",   "mv_par03", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",	 "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
AADD(_aRegs,{cPerg, "04", "Data ate                     ?", "",	 "",	  "mv_ch4", "D", 08, 0,  0,     "G", "",   "mv_par04", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",	 "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
AADD(_aRegs,{cPerg, "05", "Numero de vias               ?", "",	 "",	  "mv_ch5", "N", 02, 0,  0,     "G", "",   "mv_par05", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",	 "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
AADD(_aRegs,{cPerg, "06", "Emissao NF de                ?", "",	 "",	  "mv_ch6", "D", 08, 0,  0,     "G", "",   "mv_par06", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",	 "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
AADD(_aRegs,{cPerg, "07", "Emissao NF ate               ?", "",	 "",	  "mv_ch7", "D", 08, 0,  0,     "G", "",   "mv_par07", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",	 "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
AADD(_aRegs,{cPerg, "08", "Vendedor  de                 ?", "",	 "",	  "mv_ch8", "C", 06, 0,  0,     "G", "",   "mv_par08", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",	 "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
AADD(_aRegs,{cPerg, "09", "Vendedor ate                 ?", "",	 "",	  "mv_ch9", "C", 06, 0,  0,     "G", "",   "mv_par09", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",	 "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
AADD(_aRegs,{cPerg, "10", "Apenas com Notas             ?", "",	 "",	  "mv_cha", "N", 01, 0,  1,     "G", "",   "mv_par10", "Todos"            ,			  "",	            "",	 "",	 "", "Somente com Notas",		  "",			  	 "",	 "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
		RecLock ("SX1", .T.)
	else
		RecLock ("SX1", .F.)
	endif
	For _j := 1 to FCount ()
		
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut (_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock()
	
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
Do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock ("SX1", .F.)
		dbdelete ()
		msunlock ()
	EndIf
	DbSkip()
EndDo

restarea(_aArea)

Return

