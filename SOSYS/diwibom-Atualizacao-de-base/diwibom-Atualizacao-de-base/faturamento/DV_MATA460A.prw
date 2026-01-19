#include "rwmake.ch"
#Include "totvs.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO6     ºAutor  ³Microsiga           º Data ³  07/18/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

user function DV_MATA460A()

MATA460A()  
Reprocessa()
          
Return    

user function DV_MTPED460()

MATA460A()  
Reprocessa()
          
Return

user function DV_MTCAR460()
                            
MATA460B() 
Reprocessa()              

//20220131 - Marchi - Customização para arredondamento do valor do ICMS nas notas com DIFERIMENTO
AtuSFTDif()


Return 


Static Function Reprocessa()
/* 20130718
Reprocessamento para ajustar no fiscal as notas que sofreram alteracao de valor em funcao do 1.99
*/                                                                                               
//20130718 

//msgalert("Reprocessa")      
		U_GravaSX1("MTA930    ", "01", DATE() )
		U_GravaSX1("MTA930    ", "02", DATE() )
		U_GravaSX1("MTA930    ", "03", 2 )  //PEGA PELO PRESEL SAIDASP2   
		U_GravaSX1("MTA930    ", "06", "   " )
		U_GravaSX1("MTA930    ", "07", "ZZZ" )
		U_GravaSX1("MTA930    ", "08", "      " )
		U_GravaSX1("MTA930    ", "09", "ZZZZZZ" )
		U_GravaSX1("MTA930    ", "10", "  " )
		U_GravaSX1("MTA930    ", "11", "ZZ" )
		U_GravaSX1("MTA930    ", "12", "  " )
		U_GravaSX1("MTA930    ", "13", "ZZ" )
		//U_GravaSX1("MTA930    ", "14", 2 )
		U_GravaSX1("MTA930    ", "15", 2 )
	
		MATA930()
										
			xNumnot := Posicione("SX5",1,"  "+"01"+"0  ","X5_DESCRI")

		PutMv("MV_ULNFE",xNumnot) 
return                   

/*--------------------------------------------------------------------------------------------------*
| Func:  AtuSFTDif()                                                     									|
| Autor: Valmor Marchi                                              											|
| Data:  05/05/2020                                                   										|
| Desc:  Atualiza o valor do ICMS Diferido na tabela SFT (livros Fiscais)									|
| Alterações .:  /                                                            							|
*--------------------------------------------------------------------------------------------------*/
Static Function AtuSFTDif()
	Local _sQuery := ""

	_sQuery := "SELECT FT_VALICM, (FT_VOPDIF - FT_ICMSDIF) NOVO_ICMS, R_E_C_N_O_ RECNO "
	_sQuery += "  FROM "+RetSqlName("SFT")+" SFT	"
	_sQuery += " WHERE " + RetSqlCond("SFT") +"  "
	_sQuery += "   AND FT_ICMSDIF > 0				"
	_sQuery += "	AND FT_EMISSAO = '"+DTOS(Date())+"' "
	_sQuery += " ORDER BY FT_NFISCAL					"
	DbUseArea(.T.,"TOPCONN",TCGenQry(,,_sQuery),"_QRYSFT",.F.,.T.)

	while _QRYSFT->(!EOF())
		DbSelectArea("SFT")
		DbGoTo( _QRYSFT->RECNO )
		If RecLock("SFT", .F.)
			SFT->FT_VALICM := _QRYSFT->NOVO_ICMS
			MsUnlock()
		EndIf
		_QRYSFT->(DbSkip())
	end
	_QRYSFT->(DbCloseArea())

	_sQrySF3 := "SELECT F3_NFISCAL, R_E_C_N_O_ RECNO   "
	_sQrySF3 += "  FROM "+RetSqlName("SF3")+" SF3	"
	_sQrySF3 += "  WHERE "+RetSqlCond("SF3")+" "
	_sQrySF3 += "	 AND F3_ICMSDIF > 0			  "
	_sQrySF3 += "	 AND F3_EMISSAO  = '"+DTOS(Date())+"' "	"
	DbUseArea(.T.,"TOPCONN",TCGenQry(,,_sQrySF3),"_QRYSF3",.F.,.T.)

	while _QRYSF3->(!EOF())

		_sQrySFT := "SELECT SUM(FT_VALICM) VLR_ICMS	 "
		_sQrySFT += "  FROM "+RetSqlName("SFT")+" SFT "
		_sQrySFT += " WHERE "+rETsQLcOND("SFT")+"	"
		_sQrySFT += "   AND FT_ICMSDIF > 0			 "
		_sQrySFT += "	AND FT_NFISCAL = '"+_QRYSF3->F3_NFISCAL+"' "
		DbUseArea(.T.,"TOPCONN",TCGenQry(,,_sQrySFT),"_QRYSFT1",.F.,.T.)

		If _QRYSFT1->(!EOF())
			DbSelectArea("SF3")
			DbGoTo( _QRYSF3->RECNO )
			If RecLock("SF3", .F.)
				SF3->F3_VALICM := _QRYSFT1->VLR_ICMS
				SF3->F3_REPROC := "N"
				MsUnlock()
			EndIf
		EndIf
		
		_QRYSFT1->(DbCloseArea())
		_QRYSF3->(DbSkip())
	end
	_QRYSF3->(DbCloseArea())


Return

                           

