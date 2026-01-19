#include "RWMAKE.CH"
#include "TOPCONN.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ m460fim  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Fev/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto de Entrada apos geracao da NF Saida                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Ajustes na nota fiscal apos a sua gravacao                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 27/08/04 ³ Alexandre     ³ Acerto das despesas - nao faz o rateio das ³±±
±±³   		 ³					  ³ despesas nos ítens que são bonificação.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function M460FIM()
/* COMENTADO, POIS ESTES AJUSTES JÁ ESTÃO CONTEMPLADOS NO SF2460I

Local _aAmb     := U_SalvaAmb()
Local nDescLok  := 0
Local _aArea    := GetArea()

//Devido ao problema de arredondamento
//despesas acessorias

_cNumnf   := SF2->F2_DOC
_cSernf   := SF2->F2_SERIE
_nDespesa := SF2->F2_DESPESA 
_cCli     := SF2->F2_CLIENTE
_cLoj     := SF2->F2_LOJA
_nValFat  := SF2->F2_VALFAT
_xCtrBon  := SF2->F2_CTRBONI
_nTotal   := 0
_lAjusta  := .F.

_nDesBoni := 0
_nTotitem := 0

_nDespite := 0
_nBoniite := 0

_aCF      := {}
_aVCont   := {}
_nTDespBon:= 0
  
  
  
//LACO DE AJUSTE DE PRODUTOS BONIFICADOS

If !Empty(_xCtrBon)

	_nTotBoni := 0
	DbSelectArea("SD2")
	DbOrderNickName("_FBD2CF")
	DbSeek(xFilial("SD2")+_cNumnf+_cSernf)
	Do While !Eof() .and. xFilial("SD2") == SD2->D2_FILIAL .And. _cNumnf == SD2->D2_DOC .And. _cSernf == SD2->D2_SERIE
		
		If alltrim(SD2->D2_CF) == "5910" //Bonificacao - Zera a Despesa
		
		   //Acumula o total das despesas bonificadas antes de zerar para gravar a diferenca nos titulos
		   _nTDespBon := _nTDespBon + SD2->D2_DESPESA
		
			RecLock("SD2",.F.)
			SD2->D2_CUSTO1  -= SD2->D2_DESPESA
			SD2->D2_DESPESA := 0
			MsUnlock("SD2")
			
			_nTotBoni += SD2->D2_TOTAL
	   		_nDesBoni += SD2->D2_DESCON
	   	
			DbSelectArea("SD2")
			DbSkip()
			Loop
			
		EndIf
		                        
		_nTotal += SD2->D2_TOTAL
		_nTotitem += 1
		DbSelectArea("SD2")
		DbSkip()
		
	EndDo
	
	If _nTotBoni > 0
	
	   // somente se existir bonificacao para a nota fiscal
	   DbSelectArea("SD2")
		DbOrderNickName("_FBD2CF")
		DbSeek(xFilial("SD2")+_cNumnf+_cSernf)
		Do While !Eof() .and. xFilial("SD2") == D2_FILIAL .And. _cNumnf == D2_DOC .And. _cSernf == D2_SERIE
		   
		   If alltrim(SD2->D2_CF) == "5910"
		      _lChoice := _DscCli(SD2->D2_CLIENTE,SD2->D2_LOJA,;
	 	                          fBuscaCpo("SA1",1,xFilial("SA1")+SD2->D2_CLIENTE+SD2->D2_LOJA,"A1_GRPVEN"),;
		                          SD2->D2_COD,;
		                          fBuscaCpo("SB1",1,xFilial("SB1")+SD2->D2_COD,"B1_GRUPO"),;
		                          fBuscaCpo("SB1",1,xFilial("SB1")+SD2->D2_COD,"B1_SUBGPO"))
		   EndIf

			If alltrim(SD2->D2_CF) == "5910"	.And. !(_lChoice) // bonificacao - zera o desconto

			   RecLock("SF2",.F.)
			   SF2->F2_VALMERC += SD2->D2_DESCON
			   SF2->F2_VALBRUT += SD2->D2_DESCON
			   MsUnlock("SF2")
			   
			   RecLock("SD2",.F.)
			   SD2->D2_TOTAL += SD2->D2_DESCON   
			   SD2->D2_VALBRUT += SD2->D2_DESCON   
			   SD2->D2_PRCVEN := ROUND(SD2->D2_TOTAL / SD2->D2_QUANT,2)
			   SD2->D2_DESCON := 0      // DEFINIR TAMBEM O VALOR UNITARIO D2_PRCVEN        
			   MsunLock("SD2")                        
			   

			   
			   DbSelectArea("SD2")
				DbSkip()
				Loop
			EndIf

		   _nPerc := SD2->D2_TOTAL / _nTotal
		   
			RecLock("SD2",.F.)
			SD2->D2_CUSTO1  := SD2->D2_CUSTO1 - SD2->D2_DESPESA + Round(_nDespesa * _nPerc,2)
			SD2->D2_DESPESA := Round(_nDespesa * _nPerc,2)
	        SD2->D2_DESCON  := SD2->D2_DESCON + round(_nDesBoni / _nTotitem ,4)
			MsUnlock("SD2")
			             
			
			
			_nDespite := _nDespite + SD2->D2_DESPESA
			_nBoniite := _nBoniite + SD2->D2_DESCON
		
			DbSelectArea("SD2")
			DbSkip()
		
		EndDo
	
		If _nDespesa <> _nDespite
			_nDife := (_nDespesa - _nDespite)
	
			Do While xFilial("SD2")+_cNumnf+_cSernf <> D2_FILIAL+D2_DOC+D2_SERIE .or. alltrim(SD2->D2_CF) == '5910'
				dbskip(-1)
			EndDo
		   
			// acerta diferenca no SD2
			Dbselectarea("SD2")
			reclock("SD2",.F.)
			SD2->D2_CUSTO1  -= SD2->D2_DESPESA + Round(_nDespesa * _nPerc,2)
			SD2->D2_DESPESA := (SD2->D2_DESPESA + _nDife)
			msunlock("SD2")
			
		endif
	
		// existe diferencas no arquivo entre SC5 e SF2 por isso regravo
		If alltrim(SD2->D2_CF) != "5910"
			dbselectarea("SF2")
			reclock("SF2",.F.)
			SF2->F2_DESCONT := SC5->C5_DESCONT
		   msunlock("SF2")
		EndIf
	              
		_nBonific := SF2->F2_DESCONT
	
		If _nBonific <> _nBoniite
		
	   	If _nBoniite > _nBonific
		      _nDife := (_nBoniite - _nBonific)
		   Else    
		      _nDife := (_nBonific - _nBoniite)      
		   EndIf   
	    	
			DbSelectArea("SD2")	
		   DbSeek(xFilial("SD2")+_cNumnf+_cSernf)
		
			// acerta diferenca no SD2
			DbSelectArea("SD2")
			RecLock("SD2",.F.)
		   If _nBoniite > _nBonific
			   SD2->D2_DESCON := IIF((SD2->D2_DESCON - _nDife) < 0, 0, (SD2->D2_DESCON - _nDife))
			Else
			   SD2->D2_DESCON := (SD2->D2_DESCON + _nDife)
		   EndIf		   
			MSUNLOCK("SD2")
			
		endif
	
		// tem bonificacao regrava SF3
		_aAreaSF3 := SF3->(GetArea())
		DbSelectArea("SF3")
		DbOrderNickName("F3NFISCAL")
		DbSeek(xFilial("SF3")+_cNumnf+_cSernf,.f.)
		Do While xFilial("SF3")+_cNumnf+_cSernf == SF3->F3_FILIAL + SF3->F3_NFISCAL + SF3->F3_SERIE .and. !EOF()
			
			RecLock("SF3",.F.)
			If alltrim(SF3->F3_CFO) == '5910'
				SF3->F3_VALCONT  := _nTotBoni
				SF3->F3_OUTRICM  := _nTotBoni
				SF3->F3_DESPESA  := 0
			Else
				SF3->F3_VALCONT  := _nTotal + _nDespesa
				SF3->F3_OUTRICM  := _nTotal + _nDespesa
				SF3->F3_DESPESA  := _nDespesa
			EndIf
			Msunlock("SF3")
			
			DbSelectArea("SF3")
			DbSkip()
		EndDo
		RestArea(_aAreaSF3)
		
	EndIf
	
	// grava o valor do titulo + despesa acessoria referente a bonificacao
	If _nTDespBon > 0
	   DbSelectArea("SE1")
	   DbSetOrder(1)
	   If DbSeek(xFilial("SE1")+_cSerNf+_cNumnf)
	      reclock("SE1",.F.)
	   	SE1->E1_VALOR  := (SE1->E1_VALOR  + _nTDespBon)
	   	SE1->E1_SALDO  := (SE1->E1_SALDO  + _nTDespBon)
	   	SE1->E1_VLCRUZ := (SE1->E1_VLCRUZ + _nTDespBon)
	   	msunlock("SE1")
	   EndIf
	   
	   DbSelectArea("SF2")
	   RecLock("SF2",.F.)
	   SF2->F2_VALFAT  := (SF2->F2_VALFAT  + _nTDespBon)
		SF2->F2_VALMERC := (SF2->F2_VALMERC + nDescLok)
	   MsUnlock("SF2")
	   
	EndIf
	
	//AJUSTA A DIFERENÇA EM CENTAVOS NOS LIVROS FISCAIS
	If _nTDespBon == 0 .And. _nTotBoni == 0 .And. _nDespesa > 0
	      
	   _nTotVal := _nDespesa + _nTotal
	      
	   _aAreaSF3 := GetArea()
	   
	   //AJUSTA OS LIVROS FISCAIS - NAO ESTA FAZENDO POIS ESTA CORRETO
	   DbSelectArea("SF3")
	   Dbsetorder(6)
	   DbSeek(xFilial("SF3")+_cNumnf+_cSernf)
	   Do While !EOF() .And. xFilial("SF3")+_cNumnf+_cSernf == SF3->F3_FILIAL+SF3->F3_NFISCAL+SF3->F3_SERIE
	 	      
	      If SF3->F3_VALCONT > _nTotal
	 	      RecLock("SF3",.F.)
	         SF3->F3_VALCONT := _nTotVal
	         SF3->F3_OUTRICM := _nTotVal
	         MsUnlock("SF3")
	      EndIf
	         
	      If _nDespesa > 0
	         RecLock("SF3",.F.)
	         SF3->F3_DESPESA := _nDespesa
	         MsUnlock("SF3")
	      EndIf
	        
	      DbSelectArea("SF3")
	      DbSkip()
	         
	   EndDo
	   
	   RestArea(_aAreaSF3)
	
	EndIf

EndIf
  
RestArea(_aArea)

U_SalvaAmb(_aAmb)

//ajuste das despesas/desconto da SD2 para a SFT
_aArea:= GetArea()
_aAmb:= U_SalvaAmb()
_aSD2:= SD2->(GetArea())

dbSelectArea("SD2")
dbSetOrder(3)
dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
Do While !SD2->(EOF()) .AND. xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA == SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA
	AjustaFT(SD2->D2_SERIE, SD2->D2_DOC, SD2->D2_CLIENTE, SD2->D2_LOJA, SD2->D2_ITEM)
	SD2->(DBSkip())
EndDo
RestArea(_aSD2)
RestArea(_aArea)
U_SalvaAmb(_aAmb)
*/
return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³_DscCli   ºAutor  ³Jose Vergani        º Data ³  10/17/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que retorna o desconto do cliente                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _DscCli(_cCodCli, _cLojCli, _cCodGrp, _cCodPrd, _cGrupo, _cSubGp)

Local _aAlias := GetArea()
Local _nRet   := 0
Local lRet    := .F.

DbSelectArea("SZ3")
DbSetOrder(2)
If DbSeek(xFilial("SZ3")+_cCodCli+_cLojCli)
	Do While !eof() .and. _cCodCli + _cLojCli == SZ3->Z3_CLIENTE+SZ3->Z3_LOJA .and. _nRet == 0
		If SZ3->Z3_INICIO <= dDataBase .and. SZ3->Z3_FIM >= dDataBase 
			If empty(SZ3->Z3_PRODUTO) .and. (SZ3->Z3_GRUPO == _cGrupo .or. SZ3->Z3_SUBGPO == _cSubGp)
				_nRet    := SZ3->Z3_VALOR				
				Exit
			ElseIf alltrim(_cCodPrd) == alltrim(SZ3->Z3_PRODUTO) .and. empty(SZ3->Z3_GRUPO) .and. empty(SZ3->Z3_SUBGPO)
				_nRet    := SZ3->Z3_VALOR
				Exit
			EndIf
		EndIf
		DbSelectArea("SZ3")
		DbSkip()
	EndDo
EndIf

DbSelectArea("SZ3")
DbSetOrder(3)
If _nRet == 0 .And. DbSeek(xFilial("SZ3")+_cCodGrp) .And. !empty(_cCodGrp)
	Do While !EOF() .And. _cCodGrp == SZ3->Z3_GRPCLI .And. _nRet == 0
		If SZ3->Z3_INICIO <= dDataBase .and. SZ3->Z3_FIM >= dDataBase 
			If alltrim(_cCodPrd) == alltrim(SZ3->Z3_PRODUTO) .and. empty(SZ3->Z3_GRUPO) .and. empty(SZ3->Z3_SUBGPO) 
				_nRet    := SZ3->Z3_VALOR
				Exit
			ElseIf empty(SZ3->Z3_PRODUTO) .And. (SZ3->Z3_GRUPO == _cGrupo .or. SZ3->Z3_SUBGPO == _cSubGp)
				_nRet    := SZ3->Z3_VALOR
				Exit
			EndIf
		EndIf
		DbSelectArea("SZ3")
		DbSkip()
	EndDo
EndIf

If _nRet > 0
	lRet := .T.
EndIf

RestArea(_aAlias)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaFT  ºAutor  ³Ezequiel Pianegonda º Data ³  16/07/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz o ajuste das despesas/desconto da SFT com base na SD2.  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaFT(cSerie, cNota, cCliFor, cLoja, cItem)
Local aArea:= GetArea()
Local aSFT:= SFT->(GetArea())
dbSelectArea("SFT")
dbSetOrder(1)
dbSeek(xFilial("SFT")+"S"+cSerie+cNota+cCliFor+cLoja+cItem)

If Found()
	RecLock("SFT", .F.)
	SFT->FT_DESPESA:= SD2->D2_DESPESA
	SFT->FT_DESCONT:= SD2->D2_DESCON
	MsUnLock()
EndIf
RestArea(aArea)
RestArea(aSFT)
Return