#include "rwmake.ch"
#include "topconn.ch"
#include "protheus.ch"
#include "tbiconn.ch"
#include "tbicode.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MY010INC  ºAutor  ³Carlos Galimberti   º Data ³  08/23/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada apos a confirmacao do cadastro de produtosº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA010                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT010INC()

aArea := GetArea()
aSB1  := SB1->( GetArea())

if inclui
	
	cFiltro := "SELECT ISNULL(MAX(CONVERT(FLOAT,B1_COD))+1,0) SB1SEQ "
	cFiltro += "  FROM "+	RetSqlName("SB1")
	cFiltro += " WHERE B1_FILIAL = '"+xFilial("SB1")+"'"
	cFiltro += " AND LEFT(B1_COD,4) = '"+ SB1->B1_GRUPO +"'"
	cFiltro += " AND D_E_L_E_T_ <> '*' "
	cFiltro := ChangeQuery(cFiltro)
	
	IF Select("TRBSB1") <> 0
		TRBSB1->( DBCloseArea("TRBSB1"))
	ENDIF
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cFiltro), "TRBSB1", .F., .T.)
	TCSetField("TRBSB1","N","SB1SEQ",15,0)
	
	
	IF  TRBSB1->SB1SEQ == 0
		cProd :=  SB1->B1_GRUPO +  "00001"
	Else
		cProd :=  STRZERO(TRBSB1->SB1SEQ,GetMv("MV_XTAMPRO",,5) )
	Endif
	
	RecLock("SB1",.F.)
	SB1->B1_COD :=  cProd
	
	/* Diego Bueno - 18/04/2016 - ao copiar produtos, limpar os campos de liberacao fiscal e contabil */	
//	if lCopia

		SB1->B1_XLIBCTB := "N"
		SB1->B1_XLIBFIS := IIF(SB1->B1_GRUPO=='8000' .Or. SB1->B1_UM == 'SV','N','S')                                                 
		SB1->B1_XCLACTB := " "
		SB1->B1_MSBLQL  := "1" // Bloqueado
		SB1->B1_CONTA   := " " // Bloqueado		
	
//	endif	
	
	MsUnlock()
	
	TRBSB1->( DBCloseArea() )
	
endif

/** Diego Bueno - 04/02/2016 - Inutilizado pois a amarracao ser por Grupo de Produto X Grupo de Centro de Custos *****

if GETMV("MV_MT010IN",,.F.) // uasda para alimentar o cadastro da tabela sz5 que amarra cc x conta contabil x produto  -- Rafael Siqueira 29-09-15
	
	_ccodprodut := sb1->b1_cod
	
	dbSelectArea("CTT")
	dbSetOrder(1)
	
	CTT->(dbgotop())
	
	while ! CTT->(eof())
		
		if CTT->CTT_BLOQ == '2' .and. CTT->CTT_CLASSE == '2' .and. empty(alltrim(CTT->CTT_DTEXSF)) .and. empty(alltrim(Posicione("SZ5",2,xFilial("SZ5")+_ccodprodut+CTT->CTT_CUSTO,"Z5_COD")))
			reclock("SZ5",.T.)
			
			SZ5->Z5_COD    := _ccodprodut
			SZ5->Z5_CC     := CTT->CTT_CUSTO
			SZ5->Z5_DESCPRO:= SUBSTR(SB1->B1_DESC,1,50)
			SZ5->Z5_DESCCC := CTT->CTT_DESC01 
			SZ5->Z5_GRPPROD:= SB1->B1_GRUPO
			SZ5->Z5_DESGRP := POSICIONE("SBM",1,xFilial("SBM")+SB1->B1_GRUPO,"BM_DESC")
			
			msunlock()
		endif
		
		CTT->(dbskip())
	enddo
	
endif  
*/

RestArea(aSB1)
RestArea(aArea)
Return nil


