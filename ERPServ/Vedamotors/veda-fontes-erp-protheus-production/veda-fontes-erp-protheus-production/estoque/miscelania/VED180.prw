#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED180    บAutor  ณFabricio Cargnin    บ Data ณ  09/05/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRecalculo do custo standard e tabela standard               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED180()
**********************
Local cTextoPad := "Este programa tem como objetivo gerar a tabela de pre็os e recalcular o custo standard   "+chr(13)+chr(10)+" do cadastro de produtos conforme parโmetros informados pelo usuแrio" + Chr(10) + Chr(13)+ Chr(10) + Chr(13)

oMainWnd:ReadClientCoords()
oDlgInvent := MSDialog():New(050,100,300,630,OemToAnsi("Recแlculo do Custo Standard"),,,.F.,,,,,oMainWnd,.T.,,,.F.)

oPnlTela := TPanel():New(1,1,cTextoPad,oDlgInvent,,.T.,.F.,,,1,1,,)
oPnlTela:Align := CONTROL_ALIGN_ALLCLIENT

oPnlBottom := TPanel():New(1,1,,oPnlTela,,.T.,.T.,,,20,20,,)
oPnlBottom:Align := CONTROL_ALIGN_BOTTOM

oPnlClient := TPanel():New(1,1,cTextoPad,oPnlTela,,.T.,.F.,,,1,1,,)
oPnlClient:Align := CONTROL_ALIGN_ALLCLIENT

TButton():New(07,115,"Processar"   ,oPnlBottom,{|| fProcReq()},80,12,,,,.T.)
TButton():New(07,215,"Fechar"   ,oPnlBottom,{|| oDlgInvent:End()},30,12,,,,.T.)

Activate MSDialog oDlgInvent Centered

Return


Static Function fProcReq()
**************************
Local cPerg:="VED180"

fAjusSX1(cPerg)

If Pergunte(cPerg,.T.)
	MsgRun("Aguarde, recalculando  Custo Standard ...",,{|| fProcessa()})
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED180    บAutor  ณFabricio Cargnin    บ Data ณ  09/05/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera็ใo da tabela de pre็os                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function  fProcessa()
****************************
Local nItensProc:=0
Local cQuery1	:=""
Local cQuery2	:=""
Local cWhere	:=""
Local lRet		:=.T.

Private cItem:="0001"

If Empty(mv_par07).or. Empty(mv_par06)
	Alert("Parโmetros de Tabela e Tabela Backup sใo obrigat๓rios. Revise os parโmetros antes de continuar.")
	Return
Endif

DA0->(DBSetOrder(1))

If DA0->(DBSeek(xFilial("DA0")+mv_par07))
	Alert("Tabela de c๓pia "+mv_par07+" jแ cadastrada! Informe um c๓digo de tabela que ainda nใo exista na base de dados.")
	Return
Endif

If !DA0->(DBSeek(xFilial("DA0")+mv_par06))
	If Aviso("Tabela nใo Localizada","A tabela origem nใo foi localizada. Desta forma o sistema apenas vai gerar a tabela  "+mv_par06+". Continua o processamento?" ,{"Sim","Nใo"})<>1
		Return
	Endif
Endif


cQuery1:=" SELECT B1_COD, B1_DESC, B1_CUSTD FROM "+RetSqlTab("SB1")
cQuery2:=" SELECT COUNT(*) REGS FROM "+RetSqlTab("SB1")


cWhere :=" WHERE "+RetSqlFil("SB1")+" AND "
cWhere +=" B1_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' AND "
cWhere +=" B1_GRUPO BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' AND "
cWhere +=" B1_TIPO IN  "+FormatIn(Alltrim(mv_par05),";")+" AND "
cWhere +=" B1_MSBLQL<>'1' AND "
cWhere += RetSqlDel("SB1")

If Select("TMP2") <> 0
	TMP2->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery2+cWhere),"TMP2",.T.,.F.)

If TMP2->REGS>0
	nItensProc:=TMP2->REGS
Else
	Alert("Nใo foram localizados produtos para os parโmetros especificados. Revise os parโmetros antes de continuar.")
	Return
Endif

If Select("TMP2") <> 0
	TMP2->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery1+cWhere),"TMP2",.T.,.F.)

Begin  Transaction
MsgRun("Aguarde, realizando backup da tabela...",,{|| lRet:=fBackupTab()})
End Transaction

If lRet
	
	Processa( {|| fProcItens(nItensProc) }, "Aguarde...", "Carregando recalculando custos...",.F.)
	oDlgInvent:End()
	
Endif
'

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED180    บAutor  ณFabricio Cargnin    บ Data ณ  09/05/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera็ใo dos itens da tabela de pre็os                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fProcItens(nItensProc)
**************************************
Local nCusto:=0
Local cTabNew	:=mv_par07

ProcRegua(nItensProc)

fCriaDA0(mv_par06)

While TMP2->(!Eof())
	
	IncProc("Processando Produto: "+TMP2->B1_COD)
	
	SG1->(DBSetOrder(1))
	If SG1->(DBSeek(xFilial("SG1")+TMP2->B1_COD))
		nCusto:=VDMaPrcPla(TMP2->B1_COD,"ITENS               ","VED180")
	Else
		nCusto:=TMP2->B1_CUSTD
	Endif
	
	fCriaDA1(mv_par06,TMP2->B1_COD,nCusto,1)
	
	TMP2->(DBSkip())
End

Aviso("Processamento Encerrado","Processamento encerrado, foram atualizados "+Transf(nItensProc,"@E 99,999,999")+" produtos na Tabela "+cTabNew ,{"OK"})

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDM330   บAutor  ณFabricio Cargnin    บ Data ณ  11/21/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInclusใo perguntas                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fAjusSX1(cPerg)
*******************************
Local aArea := GetArea()

U_XPutSx1(cPerg,"01","Produto de"		,"","","mv_ch1","C",15,0,1,"G","","SB1"	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe o produto inicial"},{""},{""})
U_XPutSx1(cPerg,"02","Produto ate"		,"","","mv_ch2","C",15,0,1,"G","","SB1"	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe o produto final"},{""},{""})
U_XPutSx1(cPerg,"03","Grupo de   "		,"","","mv_ch3","C",04,0,1,"G","","SBM"	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o grupo inicial"},{""},{""})
U_XPutSx1(cPerg,"04","Grupo ate  "		,"","","mv_ch4","C",04,0,1,"G","","SBM"	,"","","mv_par04","","","","","","","","","","","","","","","","",{"Informe o grupo final  "},{""},{""})
U_XPutSx1(cPerg,"05","Tipos de produto" ,"","","mv_ch5","C",99,0,1,"G","",""	,"","","mv_par05","","","","","","","","","","","","","","","","",{"Informe os tipos de Produto  "},{""},{""})
U_XPutSx1(cPerg,"06","Tabela     "		,"","","mv_ch6","C",03,0,1,"G","","DA0"	,"","","mv_par06","","","","","","","","","","","","","","","","",{"Informe a tabela que serแ gerada  "},{""},{""})
U_XPutSx1(cPerg,"07","Tabela Backup (Copia) "	,"","","mv_ch7","C",03,0,1,"G","",""	,"","","mv_par07","","","","","","","","","","","","","","","","",{"Informe a tabela de backup (Copia)  "},{""},{""})

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED180    บAutor  ณFabricio Cargnin    บ Data ณ  09/05/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBackup  da tabela de pre็os                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fBackupTab()
****************************
Local cQueryUPD:= " UPDATE  "+RetSqlName("DA0")

cQueryUPD+= " SET     "
cQueryUPD+= " 	DA0_CODTAB='"+mv_par07+"',"
cQueryUPD+= " 	DA0_DATATE='"+DTOS(DDATABASE)+"'"
cQueryUPD+= " WHERE
cQueryUPD+= " 	DA0_FILIAL='"+xFilial("DA0")+"' AND "
cQueryUPD+= " 	DA0_CODTAB='"+mv_par06+"' AND "
cQueryUPD+= " 	D_E_L_E_T_<>'*' "

nStatus := 	TCSQLExec(cQueryUPD)

If (nStatus < 0)
	Alert("Erro no processamento do backup da tabela de pre็os (Passo 1)")
	DisarmTransaction()
	Return .F.
Endif

cQueryUPD:= " UPDATE  "+RetSqlName("DA1")
cQueryUPD+= " SET     "
cQueryUPD+= " 	DA1_CODTAB='"+mv_par07+"'"
cQueryUPD+= " WHERE
cQueryUPD+= " 	DA1_FILIAL='"+xFilial("DA0")+"' AND "
cQueryUPD+= " 	DA1_CODTAB='"+mv_par06+"' AND "
cQueryUPD+= " 	D_E_L_E_T_<>'*' "

nStatus := 	TCSQLExec(cQueryUPD)

If (nStatus < 0)
	Alert("Erro no processamento do backup da tabela de pre็os (Passo 2)")
	DisarmTransaction()
	Return .F.
Endif


Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED180    บAutor  ณFabricio Cargnin    บ Data ณ  09/05/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Criacao do cabe็alho da tabela de pre็os                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fCriaDA0(cCodTab)
*********************************


Reclock("DA0",.T.)
DA0->DA0_FILIAL	:=xFilial("DA0")
DA0->DA0_CODTAB	:=If(!Empty(cCodTab),cCodTab, CriaVar("DA0_CODTAB",.T.))
DA0->DA0_DESCRI	:="TABELA GERADA VED180"
DA0->DA0_DATDE	:=DDATABASE
DA0->DA0_HORADE	:=TIME()
DA0->DA0_DATATE	:=CriaVar("DA0_DATATE",.T.)
DA0->DA0_HORATE	:=CriaVar("DA0_HORATE",.T.)
DA0->DA0_ATIVO	:=CriaVar("DA0_ATIVO",.T.)
DA0->DA0_TPHORA	:=CriaVar("DA0_TPHORA",.T.)
DA0->DA0_STD	:="1"
DA0->DA0_PORTAL	:="2"

DA0->(MSUnlock())


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED180    บAutor  ณFabricio Cargnin    บ Data ณ  09/05/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Criacao dos itens    da tabela de pre็os                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fCriaDA1(cCodTab,cProduto,nCusto,nMoeda)
********************************************************

Reclock("DA1",.T.)

DA1->DA1_FILIAL	:=xFilial("DA1")
DA1->DA1_CODTAB	:=cCodTab
DA1->DA1_ITEM	:=cItem
DA1->DA1_CODPRO	:=cProduto
DA1->DA1_PRCVEN	:=nCusto
DA1->DA1_TPOPER	:=CriaVar("DA1_TPOPER",.T.)
DA1->DA1_QTDLOT	:=CriaVar("DA1_QTDLOT",.T.)
DA1->DA1_INDLOT	:=CriaVar("DA1_INDLOT",.T.)
DA1->DA1_MOEDA	:=nMoeda
DA1->DA1_DATVIG	:=DDATABASE
DA1->DA1_ATIVO	:="1"

DA1->(MSUnlock())
cItem:=Soma1(cItem)

SB1->(DBSetOrder(1))

If SB1->(DBSeek(xFilial("SB1")+cProduto))
	Reclock("SB1",.F.)
	SB1->B1_CUSTD:=nCusto
	SB1->B1_DATREF:=DDATABASE
	SB1->(MSUnlock())
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED180    บAutor  ณFabricio Cargnin    บ Data ณ  09/05/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cแlculo da tabela de pre็os                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function VDMaPrcPla(cProduto,cPlanilha,cPergAtu)
*******************************************************
Local aArray := {}
Local nX     := 0
Local nPos   := 0
Local nCusto :=0

Private cArqMemo   := cPlanilha
Private lDirecao   := .T.
Private nQualCusto := 1
Private cProg      := "R430"
PRIVATE lConsNeg:=.F.

Default cPergAtu:=""

Pergunte("MTC010",.F.)

If !Empty(cPlanilha)
	SB1->(dbSetOrder(1))
	If SB1->(MsSeek(xFilial("SB1")+cProduto))
		DBSelectArea("SB1")
		aArray   := MC010Forma("SB1",SB1->(RecNo()),98,,,.F.," ",cArqMemo,.T.)
	Endif
Endif

If ValType(aArray) == "A"
	nCusto:=aArray[1][6]   /// Rever
Endif

If !Empty(cPergAtu)
	Pergunte(cPergAtu,.F.)
Endif

Return(nCusto)


