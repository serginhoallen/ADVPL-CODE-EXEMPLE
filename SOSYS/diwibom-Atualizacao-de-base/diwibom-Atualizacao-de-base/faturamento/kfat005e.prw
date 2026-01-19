#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

User Function KFAT005E()        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT005E ³ Autor ³ Silvio Cazela         ³ Data ³ 18.03.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para Pesquisa da Indenizacao .                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Out/2003  ³ Eleandro      ³Conversao para ap7                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

cAlias 	:= Alias()
cOldOrder:= IndexKey(1)
cCampo	:= space(40)
aItens	:= {"01-Cliente+Loja+Data+Tipo+Conservadora+Produto",;
				 "02-Produto+Cliente+Loja",;
				 "03-Data + Cliente + Loja"}
cCombo 	:= aItens[1]

@ 000,000 to 140,350 DIALOG oDlg Title "Pesquisa de Indenizacao Liberada"
@ 010,005 COMBOBOX cCombo ITEMS aItens SIZE 165,44

@ 030,005 GET cCampo SIZE 165,10
@ 055,120 BMPBUTTON TYPE 1 ACTION Acha()
@ 055,147 BMPBUTTON TYPE 2 ACTION Close(oDlg)
Activate Dialog oDlg Centered

Return(.t.)

*-----------------------------------------------------------------------------------------*
Static Function Acha()
*-----------------------------------------------------------------------------------------*
nOrd:=val(subs(cCombo,2,1))

If nOrd==1
	cChaveInd 	:= "GCLIENTE+GLOJA+dtos(GDATA)+GTIPO+GCONSERV+GPRODUTO"
Elseif nOrd==2
	cChaveInd 	:= "GPRODUTO+GCLIENTE+GLOJA"
Else //3
	cChaveInd 	:= "dtos(GDATA)+GCLIENTE+GLOJA"
Endif

If cChaveInd <> cOldOrder
	cArqInd	 	:= CriaTrab(NIL,.f.)
	IndRegua("TMP",cArqInd,cChaveInd,,,"Selecionando Registros...")
	SysRefresh()
Endif

If !Empty(cCampo)
	DbSeek(trim(cCampo))
Endif

Close(oDlg)
Return .t.
