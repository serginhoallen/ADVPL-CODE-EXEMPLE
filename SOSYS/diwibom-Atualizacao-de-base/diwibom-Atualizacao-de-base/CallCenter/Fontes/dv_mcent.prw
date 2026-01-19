#INCLUDE "TOPCONN.CH"
#include "rwmake.ch"

User Function DV_MCENT()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ DV_MCENT ³ Autor ³ Eleandro Casagrande   ³ Data ³ Mar/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Transferencia dados para central telefonica                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

@ 100,000 TO 350,540 DIALOG oDlg TITLE "Exportacao de dados central telefonica"
@ 010,005 TO 060,265
@ 035,035 SAY "Esta rotina permite gerar arquivos para central telefonica"
@ 070,025 BUTTON "_Exportar  Clientes/Forneced ... "  SIZE 80,20 ACTION U_DV_ECENT()
@ 070,175 BUTTON "_Abandonar"                         SIZE 70,20 ACTION U_DV_ESAIR()
ACTIVATE DIALOG oDlg Centered

return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DV_ECENT ³ Autor ³  Eleandro Casagrande  ³ Data ³  Ago/2004  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de exportacao dos dados                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DV_ECENT                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DV_ECENT()

If !MsgBox("Exporta dados para central telefonica ?","Aviso","YESNO")
	Return(.F.)
EndIf

_xFIM    := chr(13)+chr(10)

cLin     := ""
nHdl  := fcreate('\CENTRAL\SA1.TXT')

DbSelectArea("SA1")
cQuery := "SELECT A1_NOME, A1_END, A1_MUN, A1_CEP, A1_CONTATO, A1_EMAIL, A1_TEL"
cQuery := cQuery + "FROM " + RetSqlName('SA1') + " A1 "
cQuery := cQuery + "WHERE A1.A1_FILIAL   = '" + xFilial('SA1') + "' "
cQuery := cQuery + "AND   A1.D_E_L_E_T_ <> '*' "
cQuery := cQuery + "ORDER BY A1_NOME"
		
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "CLI"

DbSelectArea("CLI")
Processa ({|| Geraarq()},"Processando...")
dbgotop()
		
do while ! eof ()
			
	incproc("Processando Clientes...")

	cLin := left ( a1_nome , 40 )
	cLin := cLin + space(01)
	cLin := cLin + left ( a1_end , 40 )
	cLin := cLin + space(01)
	cLin := cLin + left ( a1_mun , 15 )
	cLin := cLin + space(01)
	cLin := cLin + left ( a1_cep , 08 )
	cLin := cLin + space(01)
	cLin := cLin + space(15) 
	cLin := cLin + space(01)
	cLin := cLin + left ( a1_contato , 15 )
	cLin := cLin + space(01)
	cLin := cLin + space(01)
	cLin := cLin + space(01)
	cLin := cLin + left ( a1_email , 20 )
	cLin := cLin + space(01)
	cLin := cLin + left ( a1_tel , 20 )
	cLin := cLin + space(01)
	
	cLin := cLin + _xFIM
				
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
				
	dbskip()
			
enddo
		
DbCloseArea()
fclose(nHdl)



cLin     := ""
nHdl  := fcreate('\CENTRAL\SA2.TXT')

DbSelectArea("SA2")
cQuery := "SELECT A2_NOME, A2_END, A2_MUN, A2_CEP, A2_CONTATO, A2_EMAIL, A2_TEL"
cQuery := cQuery + "FROM " + RetSqlName('SA2') + " A2 "
cQuery := cQuery + "WHERE A2.A2_FILIAL   = '" + xFilial('SA2') + "' "
cQuery := cQuery + "AND   A2.D_E_L_E_T_ <> '*' "
cQuery := cQuery + "ORDER BY A2_NOME"
		
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "FOR"

DbSelectArea("FOR")            
Processa ({|| Geraarq()},"Processando...")
dbgotop()
		
do while ! eof ()
			
	incproc("Processando Fornecedores...")

	cLin := left ( a2_nome , 40 )
	cLin := cLin + space(01)
	cLin := cLin + left ( a2_end , 40 )
	cLin := cLin + space(01)
	cLin := cLin + left ( a2_mun , 15 )
	cLin := cLin + space(01)
	cLin := cLin + left ( a2_cep , 08 )
	cLin := cLin + space(01)
	cLin := cLin + space(15) 
	cLin := cLin + space(01)
	cLin := cLin + left ( a2_contato , 15 )
	cLin := cLin + space(01)
	cLin := cLin + space(01)
	cLin := cLin + space(01)
	cLin := cLin + left ( a2_email , 20 )
	cLin := cLin + space(01)
	cLin := cLin + left ( a2_tel , 20 )
	cLin := cLin + space(01)
	
	cLin := cLin + _xFIM
				
	fwrite(nHdl,cLin,Len(cLin))   // Grava a linha no arquivo
				
	dbskip()
			
enddo

DbCloseArea()
fclose(nHdl)

return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DV_ESAIR ³ Autor ³  Eleandro Casagrande  ³ Data ³  Mar/2004  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de compactacao dos dados                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DV_ESAIR                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DV_ESAIR()

Close(oDlg)

Return



*************************
Static Function Geraarq
*************************
procregua(reccount())

return