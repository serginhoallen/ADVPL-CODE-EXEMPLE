#include "rwmake.ch"

User Function FINA200()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FINA200  ³ Autor ³ Evandro Mugnol        ³ Data ³ 26.01.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto Entrada para alterar o conteudo dos campos lidos     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Divibom                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

_cAlias := Alias()

If cBanco == "001"                 
	//20140130 - Banco passou a mandar valor de multa separado, foi agrupado ao juros
   nJuros  := nJuros + nValcc +  nMulta
   nMulta  := 0
   nValcc  := 0
Endif

DbSelectArea(_cAlias)            


                        
//função que modifica o numero do idCnab, quando for fornecedor Andreazza.
User Function DW_IDCNAB()

Local cIdCnab := SE1->E1_IDCNAB
_lAltIdCnab := FBuscaCpo("SA1",1,xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA, "A1_IDCNAB") == '2' // Se igual 1 - IDCNAB , 2 - Numero Título

If _lAltIdCnab
	//MsgInfo("Executa tratativa Variavel: Idcnab foi alterado de " + cIdCnab + " para " + SE1->E1_NUM+SE1->E1_PARCELA ) 
	Reclock("SE1",.F.)
		SE1->E1_IDCNAB := SE1->E1_NUM+Left(SE1->E1_PARCELA,1)
	MsUnlock()
	cIdCnab := SE1->E1_IDCNAB
Endif

Return cIdCnab
