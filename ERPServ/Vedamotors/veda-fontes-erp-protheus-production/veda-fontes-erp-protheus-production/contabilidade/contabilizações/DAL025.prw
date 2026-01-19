#include "rwmake.ch"

User Function DAL025

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDAL025 บ Autor ณ Salvador da Silva     บ Data ณ  27/02/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Descontabilizacao do financeiro                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafin                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Private cFilde  := "  "
Private cFilate := "ZZ"
Private cLote   := "008850"
Private dDataI  := CTOD("")
Private dDataF  := CTOD("")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Solicita parametros iniciais                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

@ 000,000 TO 180,340 DIALOG oDlg1 TITLE "Desmarca Geracao da Contab.(FINANCEIRO)"
@ 010,010 SAY "Lote: "
@ 010,040 GET cLote Picture "@!" Size 40,10
@ 025,010 SAY "Data Inicial: "
@ 025,040 GET dDataI SIZE 40,10
@ 040,010 SAY "Data final: "
@ 040,040 GET dDataF SIZE 40,10
@ 055,010 SAY "Filial de: "
@ 055,040 GET cFilde F3 "XM0" SIZE 10,10
@ 070,010 SAY "Filial ate: "
@ 070,040 GET cFilate F3 "XM0" SIZE 10,10

@ 065,090 BMPBUTTON TYPE 1 ACTION Ok()
@ 065,120 BMPBUTTON TYPE 2 ACTION Close(oDlg1)

ACTIVATE DIALOG oDlg1 CENTERED

Return

Static Function Ok()

Processa ({|| Proc01()},"Desmarcando Financeiro")
Processa ({|| Proc03()},"Removendo Lancto.Contabil")
MsgBox("Descontabiliza็ao realizada com sucesso!!","Informacao","INFO")
Close(oDlg1)

Return

Static function Proc01()

cQry := ""
cQry += "UPDATE " + RetSqlName("SE1") + " SET E1_LA = 'N' "
cQry += "WHERE D_E_L_E_T_ <> '*' "
cQry += "AND E1_EMISSAO BETWEEN '" + DTOS(dDataI) + "' AND '" + DTOS(dDataF) + "' " 
cQry += "AND E1_MSFIL BETWEEN '" + cFilde + "' AND '" + cFilate + "' " 
TCSQLExec(cQry)

cQry := ""
cQry += "UPDATE " + RetSqlName("SE2") + " SET E2_LA = 'N' "
cQry += "WHERE D_E_L_E_T_ <> '*' "
cQry += "AND E2_VENCREA BETWEEN '" + DTOS(dDataI) + "' AND '" + DTOS(dDataF) + "' " 
cQry += "AND E2_MSFIL BETWEEN '" + cFilde + "' AND '" + cFilate + "' " 
TCSQLExec(cQry)

cQry := ""
cQry += "UPDATE " + RetSqlName("SE5") + " SET E5_LA = 'N' "
cQry += "WHERE D_E_L_E_T_ <> '*' "
cQry += "AND E5_DATA BETWEEN '" + DTOS(dDataI) + "' AND '" + DTOS(dDataF) + "' " 
cQry += "AND E5_FILORIG BETWEEN '" + cFilde + "' AND '" + cFilate + "' " 
TCSQLExec(cQry)

Return

Static Function Proc03()

cQry := ""
cQry += "UPDATE " + RetSqlName("CT2") + " SET D_E_L_E_T_ = '*' "
cQry += "WHERE D_E_L_E_T_ <> '*' "
cQry += "AND CT2_LOTE = '" + cLote + "' " 
cQry += "AND CT2_FILORI BETWEEN '" + cFilde + "' AND '" + cFilate + "' " 
cQry += "AND CT2_DATA BETWEEN '" + DTOS(dDataI) + "' AND '" + DTOS(dDataF) + "' "
TCSQLExec(cQry)

Return
