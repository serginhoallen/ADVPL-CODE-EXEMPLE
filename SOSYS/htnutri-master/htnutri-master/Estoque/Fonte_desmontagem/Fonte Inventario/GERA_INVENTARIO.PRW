#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GERASB7  º Autor ³ AP6 IDE            º Data ³  09/12/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gera inventario de acordo com o SB2, colocando todos os    º±±
±±º          ³ produtos e locais com quantidade zero.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function GERASB7()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


Private cString := "SB7"

pergunte("GERASB7",.T.)

dbSelectArea("SB7")
dbSetOrder(1) //B7_FILIAL+DTOS(B7_DATA)+B7_COD+B7_LOCAL+B7_LOCALIZ+B7_NUMSERI+B7_LOTECTL+B7_NUMLOTE+B7_CONTAGE

dbSelectArea("SB1")
dbSetOrder(1) //
                
dbSelectArea("SB2")
dbSetOrder(1) //B2_FILIAL+B2_COD+B2_LOCAL
dbgotop()
                
While !SB2->(eof())
	
	sb1->(dbseek(xFilial("SB1")+sb2->b2_cod))
	If sb1->b1_tipo = 'PA'
	 	SB2->(dbskip())
  		loop	
	Endif
	
  	If !xFilial("SB2") $ "01,21"
	 	SB2->(dbskip())
  		loop
 	Endif
	
	If !SB7->(dbseek(xFilial("SB7")+dtos(ddatabase)+sb2->b2_cod+sb2->b2_local))
		
		SB7->(reclock("SB7",.t.))
		SB7->B7_FILIAL   := SB2->B2_filial
		SB7->B7_COD      := SB2->B2_COD
		SB7->B7_LOCAL    := SB2->B2_LOCAL
		//sb1->(dbseek(xFilial("SB1")+sb2->b2_cod))
		SB7->B7_TIPO     := SB1->B1_TIPO
		SB7->B7_DOC      := mv_par01     
		SB7->B7_QUANT    := 0
		SB7->B7_QTSEGUM  := 0
		SB7->B7_DATA     := ddatabase
		SB7->B7_STATUS   := "1"
		SB7->(msunlock())
		
	Endif
	
	SB2->(dbskip())
End
msgstop("Inventario Gerado !! ")

Return