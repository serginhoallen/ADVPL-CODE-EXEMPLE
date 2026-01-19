#include "rwmake.ch"
#include "tbiconn.ch"
#include "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณPRJ005 บ Autor ณ Leonardo J Koerich Jr  บ Data ณ  13/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Workflow Faturamento Diario                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafat                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function PRJ005

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local dDataini := ""
Local aCond:={},nTotal := 0, oProcess, cCond := ""

//Abre o HTML criado. Repare que o mesmo se encontra abaixo do RootPath
cProcess := "100000"
cStatus  := "100000"
oProcess := TWFProcess():New(cProcess,OemToAnsi("Faturamento Diario"))
oProcess:NewTask(cStatus,"\WORKFLOW\FATURAMENTO_DIARIO.HTM")
RastreiaWF(oProcess:fProcessID+"."+oProcess:fTaskID,cProcess,cStatus,"Iniciando Processo de Faturamento Diario","WorkFlow")
oProcess:cSubject := "Faturamento Diario"
oProcess:bReturn  := ""
oHTML := oProcess:oHTML

// ************* FATURAMENTO DIARIO
oHtml:ValByName("DATA",dDatabase)

cQry := ""
cQry += "SELECT SUM(D2_QUANT) AS QUANT, SUM(D2_TOTAL) AS TOTAL FROM "
cQry += RetSqlName("SD2") + " "
cQry += "WHERE D_E_L_E_T_ <> '*' AND D2_FILIAL = '" + xFilial("SD2") + "' "
cQry += "AND D2_EMISSAO = '" + DTOS(dDataBase) + "' "

If Select("QRY") <> 0
	dbSelectArea("QRY")
	dbCloseArea("QRY")
Endif

TCQUERY cQry NEW ALIAS "QRY"

oHtml:ValByName("QUANT",Transform(QRY->QUANT,"@E 99,999,999"))
oHtml:ValByName("VALOR",Transform(QRY->TOTAL,"@E 99,999,999.99"))
oHtml:ValByName("MEDIA",Transform(QRY->TOTAL/QRY->QUANT,"@E 99,999,999.99"))

// ************* FATURAMENTO ACUMULADO                     
dDataIni := Substr(DTOS(dDataBase),1,6) + "01"

cQry := ""
cQry += "SELECT SUM(D2_QUANT) AS QUANT, SUM(D2_TOTAL) AS TOTAL FROM "
cQry += RetSqlName("SD2") + " "
cQry += "WHERE D_E_L_E_T_ <> '*' AND D2_FILIAL = '" + xFilial("SD2") + "' "
cQry += "AND D2_EMISSAO BETWEEN '" + dDataini + "' AND '" + DTOS(dDataBase) + "' "

If Select("QRY") <> 0
	dbSelectArea("QRY")
	dbCloseArea("QRY")
Endif

TCQUERY cQry NEW ALIAS "QRY"

oHtml:ValByName("QUANTMES",Transform(QRY->QUANT,"@E 99,999,999"))
oHtml:ValByName("VALORMES",Transform(QRY->TOTAL,"@E 99,999,999.99"))
oHtml:ValByName("MEDIAMES",Transform(QRY->TOTAL/QRY->QUANT,"@E 99,999,999.99"))

// ************* PEDIDOS EM ABERTO
cQry := ""
cQry += "SELECT SUM(C6_QTDVEN) AS QUANT, SUM(C6_VALOR) AS TOTAL FROM "
cQry += RetSqlName("SC6") + " SC6," + RetSqlName("SC5") + " SC5 "
cQry += "WHERE SC5.D_E_L_E_T_ <> '*' AND SC6.D_E_L_E_T_ <> '*' "
cQry += "AND C5_FILIAL = '" + xFilial("SC5") + "' AND C6_FILIAL = '" + xFilial("SC6") + "' "
cQry += "AND C5_EMISSAO = '" + DTOS(dDataBase) + "' "
cQry += "AND C6_NUM = C5_NUM "
cQry += "AND C6_NOTA = ' ' "

If Select("QRY") <> 0
	dbSelectArea("QRY")
	dbCloseArea("QRY")
Endif

TCQUERY cQry NEW ALIAS "QRY"

oHtml:ValByName("QUANTFAT",Transform(QRY->QUANT,"@E 99,999,999"))
oHtml:ValByName("VALORFAT",Transform(QRY->TOTAL,"@E 99,999,999.99"))
oHtml:ValByName("MEDIAFAT",Transform(QRY->TOTAL/QRY->QUANT,"@E 99,999,999.99"))

// ************* PEDIDOS EM ABERTO MES
cQry := ""
cQry += "SELECT SUM(C6_QTDVEN) AS QUANT, SUM(C6_VALOR) AS TOTAL FROM "
cQry += RetSqlName("SC6") + " SC6," + RetSqlName("SC5") + " SC5 "
cQry += "WHERE SC5.D_E_L_E_T_ <> '*' AND SC6.D_E_L_E_T_ <> '*' "
cQry += "AND C5_FILIAL = '" + xFilial("SC5") + "' AND C6_FILIAL = '" + xFilial("SC6") + "' "
cQry += "AND C5_EMISSAO BETWEEN '" + dDataini + "' AND '" + DTOS(dDataBase) + "' "
cQry += "AND C6_NUM = C5_NUM "
cQry += "AND C6_NOTA = ' ' "

If Select("QRY") <> 0
	dbSelectArea("QRY")
	dbCloseArea("QRY")
Endif

TCQUERY cQry NEW ALIAS "QRY"

oHtml:ValByName("QUANTFATMES",Transform(QRY->QUANT,"@E 99,999,999"))
oHtml:ValByName("VALORFATMES",Transform(QRY->TOTAL,"@E 99,999,999.99"))
oHtml:ValByName("MEDIAFATMES",Transform(QRY->TOTAL/QRY->QUANT,"@E 99,999,999.99"))

oProcess:cTo := GetMv("MV_FATEM")
Conout("Enviado email de Faturamento Diario.")
RastreiaWF(oProcess:fProcessID+'.'+oProcess:fTaskID,oProcess:fProcCode,'100000','Processo de Faturmaneto iniciado!')
oProcess:Start() 
oProcess:Finish()

U_VDGRAVLG("PRJ005",GetMv("MV_FATEM"),"Faturamento Diario" ,"","I")


MsgBox("E-Mail enviado com sucesso!!!","Informacao","INFO")

Return
	