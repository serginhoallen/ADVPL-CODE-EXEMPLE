#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

User Function CONVB1

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CONVB5    º Autor ³ Adriano            º Data ³  01/04/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP5 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if MsgBox("Esta rotina ira atualizar B1_CUSTD baseado na tabela --> STD.   Continuar?","AP6","YESNO")
   Processa({|| RunCont() },"PROCESSANDO REGISTRO...")
endif   

Return

Static Function RunCont
***********************

cQry := ""
cQry += "SELECT COUNT(*) AS TOT FROM DA1010 WHERE DA1_CODTAB = 'STD' AND D_E_L_E_T_ <> '*' "
if Select("QRY") <> 0
	dbSelectArea("QRY")
	dbCloseArea("QRY")
Endif
TCQUERY cQry NEW ALIAS "QRY"
nTotReg := QRY->TOT
DbCloseArea("QRY")

cQry := ""
cQry += "SELECT DA1_CODPRO, DA1_PRCVEN "
cQry += "FROM DA1010 WHERE DA1_CODTAB = 'STD' AND D_E_L_E_T_ <> '*' "
if Select("QRY") <> 0
	dbSelectArea("QRY")
	dbCloseArea("QRY")
Endif
TCQUERY cQry NEW ALIAS "QRY"

ProcRegua(nTotReg)
While !Eof()
	IncProc("Produto: " + QRY->DA1_CODPRO)
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbGoTop()
	If dbSeek(xFilial("SB1")+QRY->DA1_CODPRO)
		RecLock("SB1",.F.)
		SB1->B1_CUSTD := QRY->DA1_PRCVEN
		MsUnLock("SB1")
	Endif
	dbSelectArea("QRY")
	dbSkip()
End

MsgBox("Atualizacao de B1_CUSTD efetuada com sucesso.","AP6","INFO")
Return
