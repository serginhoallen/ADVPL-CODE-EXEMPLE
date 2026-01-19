#include "rwmake.ch"

User Function MT100AGR()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT100AGR ³ Autor ³ Evandro Mugnol        ³ Data ³ 15.03.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto Entrada para acerto da situacao tributaria           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

_cAlias    := Alias()

DbSelectArea("SD1")
_nRecSD1   := Recno()
_nDbOrSD1  := DbSetOrder()

DbSelectArea("SD1")
DbSetOrder(1)
DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
Do While !Eof() .And. SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA == xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
   DbSelectArea("SF4")
   DbSetOrder(1)
   DbSeek(xFilial("SF4")+SD1->D1_TES)

   DbSelectArea("SB1")
   DbSetOrder(1)
   DbSeek(xFilial("SB1")+SD1->D1_COD)

   DbSelectArea("SD1")        // Vare os itens da NFE
   RecLock("SD1",.F.)
   SD1->D1_CLASFIS :=Substr(SB1->B1_ORIGEM,1,1)+SF4->F4_SITTRIB                                                            
   MsUnlock()

	//20150702 - grava a amarração do produto 
	if !Empty(SD1->D1_CODPRF)
		DbSelectArea("SA5")
		DbSetOrder(1)
		//A5_FILIAL+A5_FORNECE+A5_LOJA+A5_PRODUTO
		If DbSeek(xFilial("SA5")+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_COD)
			_lGrava := .F.
			
			if !Empty(SD1->D1_CODPRF) 
				_lGrava := .T.	
			Endif
			
			If !Empty(SD1->D1_CODPRF)  .and. !Empty(SA5->A5_CODPRF) .and. Alltrim(SD1->D1_CODPRF) <> Alltrim(SA5->A5_CODPRF)
				If MsgYesNo("Deseja alterar código de produto do fornecedor? "+CHR(10)+"Código atual: "+alltrim(SA5->A5_CODPRF)+CHR(10)+" Codigo Novo: "+Alltrim(SD1->D1_CODPRF), "Alterar Cod. Fornecedor")
					_lGrava := .T.
				Endif
			Endif 
			
			If _lGrava 
				Reclock("SA5",.F.)
					SA5->A5_CODPRF := SD1->D1_CODPRF
				MsUnlock()
			Endif
			
		Endif
	
	Endif

	
   DbSelectArea("SD1")
   DbSkip()
Enddo

DbSelectArea("SD1")
DbSetOrder(_nDbOrSD1)
DbGoTo(_nRecSD1)

DbSelectArea(_cAlias)

Return
