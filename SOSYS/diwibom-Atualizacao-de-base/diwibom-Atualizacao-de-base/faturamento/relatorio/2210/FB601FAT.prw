#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#include "protheus.ch"
#include "totvs.ch"
#include "tbiconn.ch"
#include "restful.ch"
#Include "XMLXFUN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณFB601FAT  ณ Autor ณEzequiel Pianegonda   ณ Dataณ 04/02/2012 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Relatorio Gerencial Divibom                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUtilizacaoณ Especifico para Divibom                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤdeฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณObservacaoณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿

Este fonte foi adaptado para ser enviado por worflow.
ษ necessแrio manter os scripts para limpeza de arquivos na pasta
"C:\TOTVS\SCRIPTS\workflow.bat"
"C:\TOTVS\SCRIPTS\workflow_delete.bat"
A chamada dele ้ feita via schedule do windows no script "C:\TOTVS\SCRIPTS\FB601FAT.bat"
*/ 


///////////////////////////FONTES CORRETO NO RELATORIO GERENCIAL NOVO/////////////////////////
User Function FB601FAT()

cString  := "SBM"
titulo   := "Relatorio Gerencial Diwibom (NOVO)"
cDesc1   := "Este programa ira emitir relatorio gerencial por vendedor conforme "
cDesc2   := "os parametros estabelecidos                                        "
cDesc3   := "Especifico para a distribuidora Diwibom."
tamanho  := "G"
lWork	 := .F. //20210209 Klaus
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }

If Select("SX2") == 0 //20210209 Inicio Klaus
	lWork := .T.
	RPCSetType(3)
	PREPARE ENVIRONMENT EMPRESA '01' FILIAL "00" MODULO "SIGAFAT" USER "Job" PASSWORD "d1w1b00m"
EndIf //20210209 Fim Klaus

cPerg    := "FB601FAT"
nTipo    := 0
cCancel  := "*** Cancelado Pelo Operador ***"
lAbortPrint := .F.
oText    := " "
cbcont   := 0
cbtext   := space(10)
li       := 80
m_pag    := 1
nomeprog := wnrel :="FB601FAT"
nLastKey := 0
_aArqTrb := {}
//_ValidPerg()
Pergunte(cPerg,.F.)

//Envia controle para a funcao SETPRINT
If !(lWork) //20210209 Klaus
wnrel := SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)
EndIf

If !(lWork) //20210209 Klaus
	If nLastKey==27
		Return
	Endif
endIf //20210209 Klaus

if(lWork)//20210209 Inicio Klaus
	wnrel :="FB601FAT"
	aReturn := {"Zebrado", 1, "Administra็ใo", 2, 1, "FB601FAT", "", 1} 
endif//20210209 Fim Klaus

SetDefault(aReturn,cString,,.T.)

If !(lWork) //20210209 Klaus
	If nLastKey==27
		Return
	EndIf
endIf //20210209 Klaus

If (lWork) //20210209 Klaus
	MV_PAR01 := "      "
	MV_PAR02 := "ZZZZZZ"
	MV_PAR03 := FIRSTDAY(DATE()) //CTOD("01/02/2021") //primeiro dia do m๊s
	MV_PAR04 := DATE() //CTOD("10/02/2021") //dia atual
	MV_PAR05 := 30
	
	if time() < '22:44:00'
		MV_PAR06 := 1 //2 para reais
	else
		MV_PAR06 := 2 //2 para reais
	endif

	MV_PAR07 := 1
	MV_PAR08 := 1
EndIf//20210209 Fim Klaus


_qtddias := (mv_par04 - mv_par03 ) //se a diferenca de dias entre as data for maior que 31 a mascara sera sem decimais
//_qtddias := 9 
//AJUSTA O TITULO DO RELATORIO PARA FICAR MAIS CLARO
//QUNADO FOR LITROS APARECE NO TITULO E ASSIM POR DIANTE
If mv_par06 == 1 .And. _qtddias <= 31
   titulo := "Relatorio Gerencial Diwibom (NOVO) - Litros"
ElseIf mv_par06 == 2 .And. _qtddias <= 31
   titulo := "Relatorio Gerencial Diwibom (NOVO) - Reais"
ElseIf mv_par06 == 1 .And. _qtddias > 31
   titulo := "Relatorio Gerencial Diwibom (NOVO) - Anual - Litros"
Else
   titulo := "Relatorio Gerencial Diwibom (NOVO) - Anual - Reais"
EndIf

//If SUBSTR(DTOS(mv_par03),5,2)  != SUBSTR(DTOS(mv_par04),5,2) //SUBSTR(DTOS(mv_par03),5,2)  == SUBSTR(DTOS(mv_par04),5,2)
//	cMesAnoI := SUBSTR(DTOS(mv_par03),5,2) + LEFT(DTOS(mv_par03),4)
//	cMesAnoF := "12" + LEFT(DTOS(mv_par03),4)
	
//	cMesAnoI2 := "01" + LEFT(DTOS(mv_par04),4)
//	cMesAnoF2 := SUBSTR(DTOS(mv_par04),5,2) + LEFT(DTOS(mv_par04),4)
//Else
	cMesAnoI := SUBSTR(DTOS(mv_par03),5,2) + LEFT(DTOS(mv_par03),4)
	cMesAnoF := SUBSTR(DTOS(mv_par04),5,2) + LEFT(DTOS(mv_par04),4)
	
	cMesAnoI2 := SUBSTR(DTOS(mv_par03),5,2) + LEFT(DTOS(mv_par03),4)
	cMesAnoF2 := SUBSTR(DTOS(mv_par04),5,2) + LEFT(DTOS(mv_par04),4)
//EndIf

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

//-----------------------------------------------------
//Conforme a configuracao apresenta layouts diferentes
If _qtdDias > 31 .Or. ALLTRIM(cMesAnoI) != ALLTRIM(cMesAnoI2)
   RptStatus({|| RptDetail_Year() })
Else
  if(lWork)
   RptDetail()
   else
   RptStatus({|| RptDetail() })
   endIf
EndIf

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

If (lWork) //20210209 Klaus //c:\temp\fb601fat.##r

		cCommand := ""
		cPath := ""
		lWait := .F.
		WinExec("C:\TOTVS\SCRIPTS\workflow.bat")
		cPath := "C:\TOTVS\SCRIPTS\"
		//WaitRunSrv( @cCommand , @lWait , @cPath)
		//U_TSendMail("klaus.samuel@dwtti.com.br",Nil, titulo + " Perํodo: " + DTOC(MV_PAR03) + " เ " + DTOC(MV_PAR04),titulo  + " Perํodo: " + DTOC(MV_PAR03) + " เ " + DTOC(MV_PAR04),Nil, "\temp\fb601fat.txt")
		U_TSendMail("ti@diwibom.com.br;amanda@diwibom.com.br;sergio.kuhn@diwibom.com.br;marcelo.andreollo@dwtti.com.br",Nil, titulo + " Perํodo: " + DTOC(MV_PAR03) + " เ " + DTOC(MV_PAR04),titulo  + " Perํodo: " + DTOC(MV_PAR03) + " เ " + DTOC(MV_PAR04),Nil, "\temp\fb601fat.txt")		
//;
		WinExec("C:\TOTVS\SCRIPTS\workflow_delete.bat")
		//WaitRun( @cCommand , @lWait , @cPath)

EndIf//20210209 Fim Klaus

If (lWork)
RESET ENVIRONMENT
endIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_GEREN  บAutor  ณMicrosiga           บ Data ณ  07/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RptDetail()

Local nTotNUtl   := 0
Local nTotDias   := 0
Local nTotNUtlHj := 0
Local nDiaAtu    := 0
Local nPercDias  := 0
Local cAlias     := ""
Local cAlias2    := ""
Local cAliasTmp1 := ""
Local cAliasTmp2 := ""
Local cAliasTmp3 := ""
Local cAliasTmp4 := ""
Local cAliasTmp5 := ""
Local cAliasTmp6 := ""
Local cAliasTmp7 := ""
Local cAliasTmp8 := ""
Local cAliasTmp9 := ""
Local cAliasTmpA := ""
Local cAliasTmpB := ""
Local cAliasTmpC := ""
Local cAliasTmpD := ""
Local cAliasTmpE := ""
Local cAliasTmpF := ""
Local _aAreaTmp  := {}
Local _aArea1    := {}
Local _aArea2    := {}
Local _aArea3    := {}
Local _aArea4    := {}
Local _aArea5    := {}
Local _aArea6    := {}
Local _aArea7    := {}
Local _aArea8    := {}
Local _aArea9    := {}
Local _aAreaA    := {}
Local _aAreaB    := {}
Local _aAreaC    := {}
Local _aAreaD    := {}
Local _aAreaE    := {}
Local _aAreaF    := {}
Local cAliasTrb  := GetNextAlias()
Local _cCodVend  := "######"

// Cria arquivo temporario
u_ArqTrb ("Cria", cAliasTrb, {{"TRB_CODROT"  ,"C",03,0},;    // Codigo da rota
										{"TRB_OBJ001"  ,"N",14,2},;    // Objetivo do grupo 0001
										{"TRB_OBJ002"  ,"N",14,2},;    // Objetivo do grupo 0002
										{"TRB_OBJ003"  ,"N",14,2},;    // Objetivo do grupo 0003
										{"TRB_OBJ006"  ,"N",14,2},;    // Objetivo do grupo 0006
										{"TRB_OBJTOT"  ,"N",14,2},;    // Total dos objetivos
										{"TRB_REA001"  ,"N",14,2},;    // Realizado do grupo 0001 Qtde
										{"TRB_REA002"  ,"N",14,2},;    // Realizado do grupo 0002 Qtde
										{"TRB_REA003"  ,"N",14,2},;    // Realizado do grupo 0003 Qtde
										{"TRB_REA006"  ,"N",14,2},;    // Realizado do grupo 0006 Qtde
										{"TRB_REATOT"  ,"N",14,2},;    // Total do realizado Qtde
										{"TRB_VLRTOT"  ,"N",14,2},;    // Total do realizado Valor
										{"TRB_VAR001"  ,"N",14,2},;    // Variacao do grupo 0001
										{"TRB_VAR002"  ,"N",14,2},;    // Variacao do grupo 0002
										{"TRB_VAR003"  ,"N",14,2},;    // Variacao do grupo 0003
										{"TRB_VAR006"  ,"N",14,2},;    // Variacao do grupo 0006
										{"TRB_VARTOT"  ,"N",14,2},;    // Total da variacao
										{"TRB_TEN001"  ,"N",14,2},;    // Tendencia do grupo 0001
										{"TRB_TEN002"  ,"N",14,2},;    // Tendencia do grupo 0002
										{"TRB_TEN003"  ,"N",14,2},;    // Tendencia do grupo 0003
										{"TRB_TEN006"  ,"N",14,2},;    // Tendencia do grupo 0006
										{"TRB_TENTOT"  ,"N",14,2},;    // Total Tendencia
										{"TRB_POTEN1"  ,"N",14,2},;    // Clientes com potencial 1
										{"TRB_POTEN2"  ,"N",14,2},;    // Clientes com potencial 2
										{"TRB_POTEN3"  ,"N",14,2},;    // Clientes com potencial 3
										{"TRB_POTEN4"  ,"N",14,2},;    // Clientes com potencial 4
										{"TRB_POTEN5"  ,"N",14,2},;    // Clientes com potencial 5
										{"TRB_POTTOT"  ,"N",14,2},;    // Total do potencial
										{"TRB_FATCLI"  ,"N",14,2},;    // Faturamento por cliente
										{"TRB_NRCONS"  ,"N",14,2},;    // Numero de conservadoras
										{"TRB_PECONS"  ,"N",08,2},;    // Percentual
										{"TRB_FTCONS"  ,"N",14,2},;    // Faturamento da conservadora
										{"TRB_CLSCOM"  ,"N",14,2},;    // Clientes sem comprar
										{"TRB_PESCOM"  ,"N",08,2},;    // Percentual
										{"TRB_VLRIND"  ,"N",14,2},;    // Valor da Indenizacao
										{"TRB_PERIND"  ,"N",08,2},;    // Percentual da Indenizacao
										{"TRB_LTRDEV"  ,"N",14,2},;    // Litros da Devolucao
										{"TRB_VLRDEV"  ,"N",14,2},;    // Valor da Devolucao
										{"TRB_PERDEV"  ,"N",10,2},;    // Percentual
										{"TRB_TITDEV"  ,"N",14,2},;    // Total de titulos em atraso
										{"TRB_VALTIT"  ,"N",14,2},;    // Valor total de titulos em atraso
										{"TRB_NRVISI"  ,"N",06,0},;    // Numero de visitas
										{"TRB_NRPEDI"  ,"N",06,0},;    // Numero de pedidos
										{"TRB_ABERTO"  ,"N",06,0},;    // Numero de clientes abertos
										{"TRB_FECHAD"  ,"N",06,0}},;   // Numero de clientes fechados
										{"TRB_CODROT"},;
										_aArqTrb)

	//{"TRB_POTENN"  ,"N",14,2},;    // Clientes com potencial CN
	//{"TRB_POTENV"  ,"N",14,2},;    // Clientes com potencial VIP
										
//----------------------------------------------------------
// CALCULA O TEMPO DECORRIDO CONFORME A DATA QUE O USUARIO
// ESTIVER LOGADO NO SISTEMA
//----------------------------------------------------------
_aArea := GetArea()
cAlias := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT COUNT(SZG.ZG_DATA) AS DIASN "
_sQuery += "   FROM "+RetSQLName("SZG")+" SZG "
_sQuery += "  WHERE SZG.D_E_L_E_T_ = '' "
_sQuery += "    AND SZG.ZG_FILIAL  = '"+xFilial("SZG")+"' "
_sQuery += "    AND SZG.ZG_DATA BETWEEN "+DTOS(FIRSTDAY(DDATABASE))+" AND "+DTOS(LASTDAY(DDATABASE))+" "
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAlias,.F.,.F.)
If !(cAlias)->(Eof())
	nTotNUtl := (cAlias)->DIASN
EndIf
(cAlias)->(DbCloseArea())
RestArea(_aArea)

nTotDias := VAL(LEFT(DTOC(LASTDAY(dDataBase)),2)) //TOTAL DE DIAS DO MES
nTotDias -= nTotNUtl                              //TOTAL DE DIAS DO MES - DIAS NAO UTEIS

_aArea := GetArea()
cAlias2 := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT COUNT(SZG.ZG_DATA) AS DIASN "
_sQuery += "   FROM "+RetSQLName("SZG")+" SZG "
_sQuery += "  WHERE SZG.D_E_L_E_T_ = '' "
_sQuery += "    AND SZG.ZG_FILIAL  = '"+xFilial("SZG")+"' "
_sQuery += "    AND SZG.ZG_DATA BETWEEN "+DTOS(FIRSTDAY(DDATABASE))+" AND "+DTOS(DDATABASE)+" "
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAlias2,.F.,.F.)
If !(cAlias2)->(Eof())
	nTotNUtlHj := (cAlias2)->DIASN
EndIf
(cAlias2)->(DbCloseArea())
RestArea(_aArea)

nDiaAtu := DAY(dDataBase)  //DIA EM QUE O RELATORIO ESTA SENDO GERADO
nDiaAtu -= nTotNUtlHj      //DIA EM QUE O RELATORIO ESTA SENDO GERADO - DIAS NAO UTEIS

//QUANDO O RELATORIO FOR GERADO EM FINAIS DE SEMANA NAO RETIRA UM DIA
If UPPER(CDOW(ddatabase)) != "SATURDAY" .Or. UPPER(CDOW(ddatabase)) != "SUNDAY"
   nDiaAtu --                 //RETIRADO UM DIA POIS QUANDO O RELATORIO ษ GERADO NAO HOUVE FATURAMENTO
EndIf

nPercDias := ROUND((((nDiaAtu)/(nTotDias))*100),0) //VARIAVEL QUE CONTROLA O PERCENTUAL DE TEMPO DECORRIDO PARA POSTERIORES CALCULOS

// ------------------------------------------------------------
// ALIMENTA O ARQUIVO TEMPORARIO COM AS INFORMACOES DO SISTEMA
// ------------------------------------------------------------
cAliasTmp1 := GetNextAlias()
_sQuery    := ""
_sQuery += " SELECT A3.A3_COD, "
_sQuery += "        A3.A3_NOME "
_sQuery += "   FROM "+RetSQLName("SA3")+" A3 "
_sQuery += "  WHERE A3.A3_FILIAL  = '" + xfilial("SA3") + "' "
_sQuery += "    AND A3.D_E_L_E_T_ = '' "
_sQuery += "    AND A3.A3_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += " ORDER BY A3.A3_COD"
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp1,.F.,.F.)
Do While !(cAliasTmp1)->(Eof())
	
	// INCLUI OS OBJETIVOS/METAS DO VENDEDOR_____________________________________________________________________
	cAliasTmp2 := GetNextAlias()
	_sQuery    := ""
	_sQuery += " SELECT A3.A3_COD, "
	_sQuery += "        A3.A3_NOME, "
	_sQuery += "        ZN.ZN_MESANO, "
	_sQuery += "        ZN.ZN_GRUPO, "
	_sQuery += "        SUM(ZN.ZN_TOTAL) AS META "
	_sQuery += "   FROM "+RetSQLName("SA3")+" A3, "
	_sQuery += "        "+RetSQLName("SZN")+" ZN  "
	_sQuery += "  WHERE A3.A3_FILIAL  = '" + xfilial("SA3") + "' "
	_sQuery += "    AND ZN.ZN_FILIAL  = '" + xfilial("SZN") + "' "
	_sQuery += "    AND A3.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZN.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZN.ZN_VENDE   = A3.A3_COD "
	_sQuery += "    AND ZN.ZN_GRUPO BETWEEN '0001' AND '0007' "
	_sQuery += "    AND ZN.ZN_VENDE   = '"+(cAliasTmp1)->a3_cod+ "' "
	_sQuery += "    AND (( ZN.ZN_MESANO BETWEEN '" + cMesAnoI + "' AND '" + cMesAnoF + "') OR "
	_sQuery += "         ( ZN.ZN_MESANO BETWEEN '" + cMesAnoI2 + "' AND '" + cMesAnoF2 + "')) "
	_sQuery += " GROUP BY A3.A3_COD, "
	_sQuery += "          A3.A3_NOME, "
	_sQuery += "          ZN.ZN_MESANO, "
	_sQuery += "          ZN.ZN_GRUPO "
	_sQuery += " ORDER BY A3.A3_COD "
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp2,.F.,.F.)
	Do While !(cAliasTmp2)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
			reclock(cAliasTrb,.F.)
		Else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		EndIf
		
		Do Case
			Case (cAliasTmp2)->zn_grupo == "0001" //IMPULSE
				(cAliasTrb)->TRB_OBJ001 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0002" //TAKE HOME
				(cAliasTrb)->TRB_OBJ002 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0003" //SCOOPING
				(cAliasTrb)->TRB_OBJ003 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0004" //SECA
				(cAliasTrb)->TRB_OBJ003 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0005" //COBERTURA KARO
				(cAliasTrb)->TRB_OBJ006 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0006" //CARTEDOR
				(cAliasTrb)->TRB_OBJ002 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0007" //MULTIPACK
				(cAliasTrb)->TRB_OBJ006 += (cAliasTmp2)->meta
		EndCase
		(cAliasTrb)->TRB_OBJTOT := (cAliasTrb)->TRB_OBJ001+;
		(cAliasTrb)->TRB_OBJ002+;
		(cAliasTrb)->TRB_OBJ003+;
		(cAliasTrb)->TRB_OBJ006
		
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp2)->(DbSkip())
		
	EndDo
	(cAliasTmp2)->(DbCloseArea())
	
	//20230606 - Troca_Segunda_Unidade
	
	// INCLUI O REALIZADO DO VENDEDOR_____________________________________________________________________
	cAliasTmp3 := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT F2.F2_VEND1, "
	_sQuery += "        D2.D2_GRUPO, "
	//Troca_Segunda_Unidade 
	//_sQuery += "SUM(D2.D2_QTSEGUM) AS LITROS, " 
	_sQuery += "SUM(ROUND(D2.D2_QUANT*B1.B1_DCONV,3)) AS LITROS, " 
	_sQuery += "        SUM(D2.D2_TOTAL) AS VALOR "
	_sQuery += "   FROM "+RetSqlName("SD2")+" D2, "
	_sQuery += "        "+RetSqlName("SF4")+" F4, "
	_sQuery += "        "+RetSqlName("SF2")+" F2, "
	_sQuery += "        "+RetSqlName("SB1")+" B1 "
	_sQuery += "  WHERE D2_FILIAL      = '"+xFilial("SD2") + "' "
	_sQuery += "    AND D2.D2_GRUPO    BETWEEN '0001' AND '0007' "
	_sQuery += "    AND D2_EMISSAO     BETWEEN '" + DTOS(MV_PAR03) + "' AND '"+DTOS(MV_PAR04)+"' "
	_sQuery += "    AND D2.D2_LOCAL    = '01' "
	_sQuery += "    AND D2.D2_TIPO     = 'N' "
	_sQuery += "    AND F2_FILIAL      = '"+xFilial("SF2")+"' "
	_sQuery += "    AND F2.F2_VEND1    = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND D2_DOC         = F2_DOC"
	_sQuery += "    AND D2_SERIE       = F2_SERIE"
	_sQuery += "    AND D2_CLIENTE     = F2_CLIENTE"
	_sQuery += "    AND D2_LOJA        = F2_LOJA"
	_sQuery += "    AND F4_FILIAL      = '"+xFilial("SF4")+"' "
	_sQuery += "    AND F4_CODIGO      = D2_TES"
	_sQuery += "    AND D2_COD         = B1_COD"

	If mv_par07 == 1
		_sQuery += "    AND F4.F4_CALCLIT  = 'S' "
	Else
		_sQuery += "    AND F4.F4_DUPLIC  = 'S' "
	Endif
	_sQuery += "    AND D2.D_E_L_E_T_  = '' "
	_sQuery += "    AND F2.D_E_L_E_T_  = '' "
	_sQuery += "    AND F4.D_E_L_E_T_  = '' "
	_sQuery += " GROUP BY F2.F2_VEND1, "
	_sQuery += "       D2.D2_GRUPO "
	_sQuery += " ORDER BY F2.F2_VEND1, "
	_sQuery += "       D2.D2_GRUPO "
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp3,.F.,.F.)
	Do While !(cAliasTmp3)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
			RECLOCK(cAliasTrb,.F.)
		Else
			RECLOCK(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		EndIf
		
		Do Case
			Case (cAliasTmp3)->d2_grupo == "0001" //IMPULSE
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA001 += (cAliasTmp3)->litros
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA001 += (cAliasTmp3)->valor
				EndIf
				
			Case (cAliasTmp3)->d2_grupo == "0002" //TAKE HOME
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA002 += (cAliasTmp3)->litros
				Elseif mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA002 += (cAliasTmp3)->valor
				EndIf
				
			Case (cAliasTmp3)->d2_grupo == "0003" //SCOOPING
				if mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA003 += (cAliasTmp3)->litros
				elseif mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA003 += (cAliasTmp3)->valor
				endif
				
			Case (cAliasTmp3)->d2_grupo == "0004" //SECA
				if mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA003 += (cAliasTmp3)->litros
				elseif mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA003 += (cAliasTmp3)->valor
				endif

				//If mv_par06 == 2 // valor
				//	(cAliasTrb)->TRB_REA003 += (cAliasTmp3)->valor
				//EndIf
				
			Case (cAliasTmp3)->d2_grupo == "0005" //COBERTURA KARO
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA006 += (cAliasTmp3)->litros
				ElseIf mv_par06 == 2 // valor
					(cAliasTrb)->TRB_REA006 += (cAliasTmp3)->valor
				EndIf
				
			Case (cAliasTmp3)->d2_grupo == "0006" //CARTE DOR
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA002 += (cAliasTmp3)->litros
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA002 += (cAliasTmp3)->valor
				EndIf
				
			Case (cAliasTmp3)->d2_grupo == "0007" //MULTIPACK
				If mv_par06 == 1      // litros
					//(cAliasTrb)->TRB_REA006 += (cAliasTmp3)->litros 20170704 divergencia nos valores
					(cAliasTrb)->TRB_REA002 += (cAliasTmp3)->litros // valor foi incluido no TAKEHOME
				ElseIf mv_par06 == 2  // valor
					//(cAliasTrb)->TRB_REA006 += (cAliasTmp3)->valor
					(cAliasTrb)->TRB_REA002 += (cAliasTmp3)->valor
				EndIf
		EndCase
		
		(cAliasTrb)->TRB_REATOT := (cAliasTrb)->TRB_REA001 +;
		(cAliasTrb)->TRB_REA002 +;
		(cAliasTrb)->TRB_REA003 +;
		(cAliasTrb)->TRB_REA006
		
		(cAliasTrb)->TRB_VLRTOT += (cAliasTmp3)->VALOR
		
		(cAliasTrb)->(msunlock())
		
		(cAliasTmp3)->(DbSkip())
	EndDo
	(cAliasTmp3)->(DbCloseArea())
	
	// INCLUI O NUMERO DE CONSERVADORAS_____________________________________________________________________
	cAliasTmp5 := GetNextAlias()
	_sQuery    := ""
	_sQuery += ""
	_sQuery += " SELECT A3.A3_COD, "
	_sQuery += "        COUNT(T9.T9_CLIENTE) AS TOTCONS "
	_sQuery += "   FROM "+RetSqlName("SA3")+" A3, "
	_sQuery += "        "+RetSqlName("ST9")+" T9, "
	_sQuery += "        "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	_sQuery += "    AND T9.T9_FILIAL  = '"+XFILIAL("ST9")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND A3.D_E_L_E_T_ = '' "
	_sQuery += "    AND T9.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND T9.T9_CLIENTE = A1.A1_COD  "
	_sQuery += "    AND T9.T9_LOJACLI = A1.A1_LOJA "
	_sQuery += "    AND A1.A1_VEND    = A3.A3_COD "
	_sQuery += "    AND T9.T9_CODFAMI = '000100' "   // FAMILIA DAS CONSERVADORAS
	_sQuery += "    AND T9.T9_CLIENTE <> '001839' "  // CLIENTE <> DIWIBOM
	_sQuery += "    AND T9.T9_SITBEM  = 'A' "        // SITUACAO DO BEM -> ATIVO
	_sQuery += "    AND A1.A1_POSFREG = 'S' "        // SITUACAO DO CLIENTE -> ATIVO
	_sQuery += "    AND A1.A1_MSBLQL  <> '1' "       // SITUACAO DO CLIENTE -> NAO BLOQUEADO
	_sQuery += "    AND A1.A1_VEND    = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += " GROUP BY A3.A3_COD "
	_sQuery += " ORDER BY A3.A3_COD "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp5,.f.,.f.)
	Do While !(cAliasTmp5)->(Eof())
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp5)->a3_cod))
		   reclock(cAliasTrb,.F.)
		Else
		   reclock(cAliastrb,.T.)
		   (cAliasTrb)->TRB_CODROT := (cAliasTmp5)->a3_cod
		EndIf
	   
	   (cAliasTrb)->TRB_NRCONS += (cAliasTmp5)->TOTCONS
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp5)->(DbSkip())
	EndDo
	(cAliasTmp5)->(DbCloseArea())
	
	// INCLUI O NUMERO DE CLIENTES SEM COMPRAR______________________________________________________________
	_dData := (ddatabase - mv_par05)
	cAliasTmp6 := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT A3.A3_COD, "
	_sQuery += "        COUNT(A1.A1_COD) AS NCOMPRA "
	_sQuery += "   FROM "+RetSqlName("SA3")+" A3, "
	_sQuery += "        "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND A3.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.A1_VEND    = A3.A3_COD "
	_sQuery += "    AND A1.A1_ULTCOM  <= '" +DTOS(_dData)+"' "
	_sQuery += "    AND A1.A1_ULTCOM  <> '' "
	_sQuery += "    AND A1.A1_POSFREG = 'S' "
	_sQuery += "    AND A1.A1_VEND = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += " GROUP BY A3.A3_COD "
	_sQuery += " ORDER BY A3.A3_COD "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp6,.f.,.f.)
	Do While !(cAliasTmp6)->(Eof())
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp6)->a3_cod))
			reclock(cAliasTrb,.F.)
		Else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp6)->a3_cod
		EndIf
		
		(cAliasTrb)->TRB_CLSCOM += (cAliasTmp6)->NCOMPRA
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp6)->(DbSkip())
	EndDo
	(cAliasTmp6)->(DbCloseArea())
	
	// INCLUI AS INDENIZACOES PAGAS___________________________________________________________________
	cAliasTmp7 := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT A3.A3_COD, "
	_sQuery += "        SUM(ZD.ZD_VALOR) AS VLRIND "
	_sQuery += "   FROM "+RetSqlName("SA3")+" A3, "
	_sQuery += "        "+RetSqlName("SZB")+" ZB, "
	_sQuery += "        "+RetSqlName("SZD")+" ZD, "
	_sQuery += "        "+RetSqlName("SA1")+" A1 "
	_sQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	_sQuery += "    AND ZB.ZB_FILIAL  = '"+XFILIAL("SZB")+"' "
	_sQuery += "    AND ZD.ZD_FILIAL  = '"+XFILIAL("SZD")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND A3.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZB.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZD.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.A1_COD     = ZD.ZD_CLIENTE "
	_sQuery += "    AND A1.A1_LOJA    = ZD.ZD_LOJA "
	_sQuery += "    AND A1.A1_VEND    = A3.A3_COD "
	_sQuery += "    AND ZB.ZB_CODIGO  = ZD.ZD_CODIGO "
	_sQuery += "    AND ZB.ZB_MOTIND BETWEEN '001' AND '005' "
	_sQuery += "    AND A1.A1_VEND    = '" + (cAliasTmp1)->a3_cod + "' "
	_sQuery += "    AND ZD.ZD_DTPGIND BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
	_sQuery += " GROUP BY A3.A3_COD "
	_sQuery += " ORDER BY A3.A3_COD "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp7,.f.,.f.)
	Do While !(cAliasTmp7)->(Eof())
	
	DbSelectArea(cAliasTrb)
	If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
	   Reclock(cAliasTrb,.F.)
	Else
	   Reclock(cAliasTrb,.T.)
	   (cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
	EndIf
	
	(cAliasTrb)->TRB_VLRIND += (cAliasTmp7)->vlrind
	
	(cAliasTrb)->(MsUnlock())
	
	(cAliasTmp7)->(DbSkip())
	EndDo
	(cAliasTmp7)->(DbCloseArea())
	
	// INCLUI INDENIZACOES PAGAS POR DEVOLUCAO VIA NOTA FISCAL DE ENTRADA___________________________
	cAliasTmp8 := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT A3.A3_COD, "
	_sQuery += "        SUM(D1.D1_TOTAL) AS VLRIND "
	_sQuery += "   FROM "+RetSqlName("SA3")+" A3, "
	_sQuery += "        "+RetSqlName("SD1")+" D1, "
	_sQuery += "        "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	_sQuery += "    AND D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND A3.D_E_L_E_T_ = '' "
	_sQuery += "    AND D1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
	_sQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA "
	_sQuery += "    AND A1.A1_VEND    = A3.A3_COD "
	_sQuery += "    AND D1.D1_TIPO    = 'D' "
	//_sQuery += "    AND D1.D1_TES     = '025' "
	_sQuery += "    AND D1.D1_TES     IN ("+GETMV("DW_FB601IN")+")"   //SOSYS-S้rgio Sim๕es 11/07/24
	_sQuery += "    AND A1.A1_VEND = '" + (cAliasTmp1)->a3_cod + "' "
	_sQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
	_sQuery += " GROUP BY A3.A3_COD "
	_sQuery += " ORDER BY A3.A3_COD "
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp8,.F.,.F.)
	Do While !(cAliasTmp8)->(Eof())
	
	DbSelectArea(cAliasTrb)
	If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
	   reclock(cAliasTrb,.F.)
	Else
	   reclock(cAliasTrb,.T.)
	   (cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
	EndIf
	
	(cAliasTrb)->TRB_VLRIND += (cAliasTmp8)->vlrind
	(cAliasTrb)->TRB_PERIND := ( (cAliasTrb)->TRB_VLRIND / (cAliasTrb)->TRB_VLRTOT ) * 100
	
	(cAliasTrb)->(MsUnlock())
	
	(cAliasTmp8)->(DbSkip())
	EndDo
	(cAliasTmp8)->(DbCloseArea())
	
	// INCLUI AS DEVOLUCOES____________________________________________________________________________
	// ABATE AS DEVOLUCOES DO QUE FOI REALIZADO________________________________________________________
	cAliasTmp9 := GetNextAlias()
	_sQuery    := ""
	_sQuery += " SELECT A1.A1_VEND, "
	_sQuery += "        D1.D1_GRUPO, "
	_sQuery += "        D1.D1_TES, "
	//Troca_Segunda_Unidade
	//_sQuery += "        SUM(D1.D1_QTSEGUM) AS LITROS, "
	_sQuery += "SUM(ROUND(D1.D1_QUANT*B1.B1_DCONV,3)) AS LITROS, " 
	_sQuery += "        SUM(D1.D1_TOTAL+D1.D1_DESPESA) AS VLRDEV " //SOSYS S้rgio CHAMADO #17520
	_sQuery += "   FROM "+RetSqlName("SD1")+" D1, "
	_sQuery += "        "+RetSqlName("SB1")+" B1, "
	_sQuery += "        "+RetSqlName("SA1")+" A1 " 
  //	_sQuery += "        "+RetSqlName("SD2")+" D2  "
	_sQuery += "  WHERE D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "
	_sQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	//_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SD2")+"' "
	_sQuery += "    AND D1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND B1.D_E_L_E_T_ = '' "  
	//_sQuery += "    AND D2.D_E_L_E_T_ = '' "    
	//_sQuery += "    AND D2.D2_CLIENTE = D1.D1_FORNECE " 
	//_sQuery += "    AND D2.D2_LOJA = D1.D1_LOJA "
	_sQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
	_sQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA " 
	//_sQuery += "    AND D1.D1_NFORI = D2.D2_DOC "
	_sQuery += "    AND D1.D1_TIPO    = 'D' "
	//_sQuery += "    AND D1.D1_CF      IN ('1411','1949') "
	//20150507 - foi definido deixar apenas devolu็a๕ de venda, pois 1949 pega tamb้m retorno de bonifica็ใo.
//	_sQuery += "    AND D1.D1_CF      IN ('1411')" //FUNCIONA COM/ OBS: 
	_sQuery += "    AND D1.D1_TES    IN ("+GETMV("DW_FB601LT")+")"
	_sQuery += "    AND D1.D1_COD     = B1.B1_COD "
	_sQuery += "    AND D1.D1_LOCAL   = '01' "
	_sQuery += "    AND A1.A1_VEND    = '" + (cAliasTmp1)->a3_cod + "' "
	If mv_par08 == 1
		_sQuery += "    AND D1.D1_DATORI BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"'"
	Else
		_sQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"'"
	Endif
	_sQuery += " GROUP BY A1.A1_VEND, "
	_sQuery += "          D1.D1_GRUPO, "
	_sQuery += "          D1.D1_TES "
	_sQuery += " ORDER BY A1.A1_VEND, "
	_sQuery += "          D1.D1_GRUPO, "
	_sQuery += "          D1.D1_TES "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp9,.f.,.f.)
	Do While !(cAliasTmp9)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
			reclock(cAliasTrb,.F.)
		Else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		EndIf
		
		Do Case
			Case (cAliasTmp9)->d1_grupo == "0001"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA001 -= (cAliasTmp9)->litros //20201001 Klaus descontado direto no sql
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA001 -= (cAliasTmp9)->vlrdev
				EndIf
				
			Case (cAliasTmp9)->d1_grupo == "0002"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA002 -= (cAliasTmp9)->litros //20201001 Klaus descontado direto no sql
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA002 -= (cAliasTmp9)->vlrdev
				EndIf
				
			Case (cAliasTmp9)->d1_grupo == "0003"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA003 -= (cAliasTmp9)->litros //20201001 Klaus descontado direto no sql
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA003 -= (cAliasTmp9)->vlrdev
				EndIf
				
			Case (cAliasTmp9)->d1_grupo == "0004"
				if mv_par06 == 2 // valor
					(cAliasTrb)->TRB_REA003 -= (cAliasTmp9)->vlrdev
				endif
				
			Case (cAliasTmp9)->d1_grupo == "0005"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA006 -= (cAliasTmp9)->litros //20201001 Klaus descontado direto no sql
				ElseIf mv_par06 == 2 // valor
					(cAliasTrb)->TRB_REA006 -= (cAliasTmp9)->vlrdev
				EndIf
				
			Case (cAliasTmp9)->d1_grupo == "0006"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA002 -= (cAliasTmp9)->litros //20201001 Klaus descontado direto no sql
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA002 -= (cAliasTmp9)->vlrdev
				EndIf
				
			Case (cAliasTmp9)->d1_grupo == "0007"
				If mv_par06 == 1      // litros
					//(cAliasTrb)->TRB_REA006 -= (cAliasTmp9)->litros  20170704
					(cAliasTrb)->TRB_REA002 -= (cAliasTmp9)->litros // valor incluido no TAKEHOME //20201001 Klaus descontado direto no sql
				ElseIf mv_par06 == 2  // valor
					//(cAliasTrb)->TRB_REA006 -= (cAliasTmp9)->vlrdev
					(cAliasTrb)->TRB_REA002 -= (cAliasTmp9)->vlrdev
				EndIf
		EndCase
		
		(cAliasTrb)->TRB_REATOT := (cAliasTrb)->TRB_REA001 +;
		(cAliasTrb)->TRB_REA002 +;
		(cAliasTrb)->TRB_REA003 +;
		(cAliasTrb)->TRB_REA006
		
		(cAliasTrb)->TRB_VLRTOT -= (cAliasTmp9)->vlrdev
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp9)->(DbSkip())
	EndDo
	(cAliasTmp9)->(DbCloseArea())
	
	// NO CALCULO DO PERCENTUAL DE DEVOLUCOES RETIRADO O TES 069 (CONFORME DECISAO DIA 09/05/08)
	cAliasTmpD := GetNextAlias()
	_sQuery    := ""
	_sQuery += " SELECT A1.A1_VEND, "
	_sQuery += "        D1.D1_GRUPO, "
	_sQuery += "        D1.D1_TES, "
	//Troca_Segunda_Unidade
	//_sQuery += "        SUM(D1.D1_QTSEGUM) AS LTRDEV, "
	_sQuery += "        SUM(ROUND(D1.D1_QUANT*B1.B1_DCONV,3)) AS LTRDEV, " 	
	_sQuery += "        SUM(D1.D1_TOTAL) AS VLRDEV "
	_sQuery += "   FROM "+RetSqlName("SD1")+" D1, "
	_sQuery += "        "+RetSqlName("SB1")+" B1, "
	_sQuery += "        "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "
	_sQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND D1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND B1.D_E_L_E_T_ = '' "
	_sQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
	_sQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA "
	_sQuery += "    AND D1.D1_TIPO    = 'D' "
	
	//20190208 - TESTE INCLUINDO 069 PARA VALIDAR INFORMACOES DOS ARQUIVOS DO DMS
	//_sQuery += "    AND D1.D1_TES     = '005' "
	//_sQuery += "    AND D1.D1_TES     IN ('005','069') "
	_sQuery += "    AND D1.D1_TES     IN ("+GETMV("DW_FB601LT")+")" //SOSYS-S้rgio Sim๕es 11/07/24
	_sQuery += "    AND D1.D1_COD     = B1.B1_COD "
	_sQuery += "    AND D1.D1_LOCAL   = '01' "
	_sQuery += "    AND A1.A1_VEND = '"+(cAliasTmp1)->a3_cod+"' "
	If mv_par08 == 1
		_sQuery += "    AND D1.D1_DATORI BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"'"
	Else
		_sQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"'"
	Endif
	_sQuery += " GROUP BY A1.A1_VEND, "
	_sQuery += "          D1.D1_GRUPO, "
	_sQuery += "          D1.D1_TES "
	_sQuery += " ORDER BY A1.A1_VEND, "
	_sQuery += "          D1.D1_GRUPO, "
	_sQuery += "          D1.D1_TES "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmpD,.f.,.f.)
	Do While !(cAliasTmpD)->(Eof())
	
	DbSelectArea(cAliasTrb)
	If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
	reclock(cAliasTrb,.F.)
	Else
	reclock(cAliasTrb,.T.)
	(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
	EndIf
	
	(cAliasTrb)->TRB_VLRDEV += (cAliasTmpD)->vlrdev
	(cAliasTrb)->TRB_LTRDEV += (cAliasTmpD)->ltrdev
	
	(cAliasTrb)->(MsUnlock())
	
	(cAliasTmpD)->(DbSkip())
	EndDo
	(cAliasTmpD)->(DbCloseArea())
	
	// INCLUI O NUMERO DE VISITAS DO ROTEIRO______________________________________
	/*
	cAliasTmpA := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT ZX.ZX_VEND, "
	_sQuery += "        SUM(ZX_CLIVIS) AS QTVIS, "
	_sQuery += "        SUM(ZX_CLIATE) AS QTPED "
	_sQuery += "   FROM "+RetSqlName("SZX")+" ZX "
	_sQuery += "  WHERE ZX.ZX_FILIAL  = '" + xFilial("SZX") + "' "
	_sQuery += "    AND ZX.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZX.ZX_VEND = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND ZX.ZX_DATA BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' "
	_sQuery += " GROUP BY ZX.ZX_VEND "
	_sQuery += " ORDER BY ZX.ZX_VEND "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmpA,.F.,.F.)
	Do While !(cAliasTmpA)->(Eof())
	
	DbSelectArea(cAliasTrb)
	If (cAliasTrb)->(dbseek((cAliasTmp1)->a3_cod))
	reclock(cAliasTrb,.F.)
	Else
	reclock(cAliasTrb,.T.)
	(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
	EndIf
	
	(cAliasTrb)->TRB_NRVISI += (cAliasTmpA)->qtvis
	(cAliasTrb)->TRB_NRPEDI += (cAliasTmpA)->qtped
	
	(cAliasTrb)->(MsUnlock())
	
	(cAliasTmpA)->(dbskip())
	EndDo
	(cAliasTmpA)->(DbCloseArea())
	*/
	
	// INCLUI OS POTENCIAIS DOS CLIENTES E SEUS TOTAIS_______________________________________________________
	cAliasTmp4 := GetNextAlias()
	_sQuery := ""	
	_sQuery += " SELECT SA3.A3_COD, "
	//_sQuery += "        (CASE WHEN SA1.A1_KPOTEN1 = '' THEN SA1.A1_KPOTEN2 ELSE SA1.A1_KPOTEN1 END) AS POTENCIAL, "
	//_sQuery += "        COUNT(CASE WHEN SA1.A1_KPOTEN1 = '' THEN SA1.A1_KPOTEN2 ELSE SA1.A1_KPOTEN1 END) AS NRCLI "
	_sQuery += "        (SA1.A1_KNVPOTE) AS POTENCIAL, "
	_sQuery += "        COUNT(SA1.A1_KNVPOTE) AS NRCLI "
	_sQuery += "   FROM "+RetSQLName("SA1")+" SA1, "
	_sQuery += "        "+RetSQLName("SA3")+" SA3  "
	_sQuery += "  WHERE SA1.A1_FILIAL   = '" + xfilial("SA1") + "' "
	_sQuery += "    AND SA3.A3_FILIAL   = '" + xfilial("SA3") + "' "
	_sQuery += "    AND SA1.D_E_L_E_T_  = '' "
	_sQuery += "    AND SA3.D_E_L_E_T_  = '' "
	_sQuery += "    AND SA1.A1_VEND     = SA3.A3_COD "
	_sQuery += "    AND SA1.A1_VEND     = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND (SA1.A1_POSFREG = 'S' "
	_sQuery += "    AND SA1.A1_DTCAD    <= '"+DTOS(MV_PAR04)+"' "
	_sQuery += "     OR SA1.A1_POSFREG  = 'N' "
	_sQuery += "    AND SA1.A1_DTCANC   > '"+DTOS(MV_PAR04)+"' ) "
	_sQuery += "    AND SA1.A1_MSBLQL   <> '1' "
	/*_sQuery += " GROUP BY SA3.A3_COD, "
	_sQuery += "          (CASE WHEN SA1.A1_KPOTEN1 = '' THEN SA1.A1_KPOTEN2 ELSE SA1.A1_KPOTEN1 END) "
	_sQuery += " ORDER BY SA3.A3_COD, "
	_sQuery += "          POTENCIAL "*/
	_sQuery += " GROUP BY SA3.A3_COD, "
	_sQuery += "          (SA1.A1_KNVPOTE) "
	_sQuery += " ORDER BY SA3.A3_COD, "
	_sQuery += "          SA1.A1_KNVPOTE "
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp4,.F.,.F.)
	Do While !(cAliasTmp4)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp4)->a3_cod))
			reclock(cAliasTrb,.F.)
		Else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp4)->a3_cod
		EndIf
		
		Do Case
			Case ALLTRIM((cAliasTmp4)->POTENCIAL) == "5"
				(cAliasTrb)->TRB_POTEN5  += (cAliasTmp4)->NRCLI
			Case ALLTRIM((cAliasTmp4)->POTENCIAL) == "4"
				(cAliasTrb)->TRB_POTEN4  += (cAliasTmp4)->NRCLI
			Case ALLTRIM((cAliasTmp4)->POTENCIAL) == "3"
				(cAliasTrb)->TRB_POTEN3  += (cAliasTmp4)->NRCLI
			Case ALLTRIM((cAliasTmp4)->POTENCIAL) == "2"
				(cAliasTrb)->TRB_POTEN2  += (cAliasTmp4)->NRCLI
			Case ALLTRIM((cAliasTmp4)->POTENCIAL) == "1"
				(cAliasTrb)->TRB_POTEN1  += (cAliasTmp4)->NRCLI
			/*Case ALLTRIM((cAliasTmp4)->POTENCIAL) == "CN"
				(cAliasTrb)->TRB_POTENN += (cAliasTmp4)->NRCLI
			Case ALLTRIM((cAliasTmp4)->POTENCIAL) == "VIP"
			   (cAliasTrb)->TRB_POTENV  += (cAliasTmp4)->NRCLI*/
		EndCase
		(cAliasTrb)->TRB_POTTOT := (cAliasTrb)->TRB_POTEN5 +;
											(cAliasTrb)->TRB_POTEN4 +;
											(cAliasTrb)->TRB_POTEN3 +;
											(cAliasTrb)->TRB_POTEN2 +;
											(cAliasTrb)->TRB_POTEN1/* +;
											(cAliasTrb)->TRB_POTENN +;
											(cAliasTrb)->TRB_POTENV*/
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp4)->(dbskip())
		
	EndDo
	(cAliasTmp4)->(DbCloseArea())
	
	
	// INCLUI O NUMERO DE CLIENTES ABERTOS NO PERIODO INFORMADO______________________________________________
	cAliasTmpB := GetNextAlias()
	_sQuery    := ""
	_sQuery += " SELECT A1.A1_VEND, "
	_sQuery += "        COUNT(A1.A1_COD) AS ABERTO "
	_sQuery += "   FROM "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE A1.A1_FILIAL  = '" + xfilial("SA1") + "' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.A1_VEND = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND A1.A1_DTCAD BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"'"
	_sQuery += "    AND A1.A1_DTCANC  = '' "
	_sQuery += " GROUP BY A1.A1_VEND "
	_sQuery += " ORDER BY A1.A1_VEND "	
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmpB,.F.,.F.)
	Do While !(cAliasTmpB)->(Eof())
	
	   DbSelectArea(cAliasTrb)
	   If (cAliasTrb)->(dbseek((cAliasTmpB)->a1_vend))
	      RECLOCK(cAliasTrb,.F.)
	   Else
	      RECLOCK(cAliasTrb,.T.)
	      (cAliasTrb)->TRB_CODROT := (cAliasTmpB)->a1_vend
	   EndIf
	   
	   (cAliasTrb)->TRB_ABERTO := (cAliasTmpB)->aberto
	
	   (cAliasTrb)->(MsUnlock())
	
	   (cAliasTmpB)->(DbSkip())
	EndDo
	(cAliasTmpB)->(DbCloseArea())
	
	// INCLUI O NUMERO DE CLIENTES FECHADOS NO PERIODO INFORMADO______________________________________________
	cAliasTmpC := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT A1.A1_VEND, "
	_sQuery += "        COUNT(A1.A1_COD) AS FECHADO "
	_sQuery += "   FROM "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE A1.A1_FILIAL  = '" + xfilial("SA1") + "' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.A1_VEND    = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND A1.A1_DTCANC  BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"'"
	_sQuery += " GROUP BY A1.A1_VEND "
	_sQuery += " ORDER BY A1.A1_VEND "
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmpC,.F.,.F.)
	Do While !(cAliasTmpC)->(Eof())
	
	   DbSelectArea(cAliasTrb)
	   If (cAliasTrb)->(DbSeek((cAliasTmpC)->a1_vend))
	      reclock(cAliasTrb,.F.)
	   Else
	      reclock(cAliasTrb,.T.)
	      (cAliasTrb)->TRB_CODROT := (cAliasTmpC)->a1_vend
	   Endif
	
	   (cAliasTrb)->TRB_FECHAD := (cAliasTmpC)->fechado
	
	   (cAliasTrb)->(MsUnlock())
	
	   (cAliasTmpC)->(DbSkip())
	EndDo
	(cAliasTmpC)->(DbCloseArea())
	
	// INCLUI OS TITULOS EM ABERTO DO VENDEDOR _______________________________________________________________
	cAliasTmpD := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT SA1.A1_VEND, "
	_sQuery += "        COUNT(SE1.E1_NUM) AS TITULOS, "
	_sQuery += "        SUM(SE1.E1_SALDO) AS VALOR "
	_sQuery += "   FROM "+RetSqlName("SA1")+" SA1, "
	_sQuery += "        "+RetSqlName("SE1")+" SE1 "
	_sQuery += "  WHERE SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
	_sQuery += "    AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "    AND SA1.A1_VEND    = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND SE1.D_E_L_E_T_ = '' 
	_sQuery += "    AND SE1.E1_FILIAL  = '"+xfilial("SE1")+"' "
	_sQuery += "    AND SE1.E1_CLIENTE = SA1.A1_COD "
	_sQuery += "    AND SE1.E1_LOJA    = SA1.A1_LOJA "
	_sQuery += "    AND SE1.E1_SALDO   > 0 "
	_sQuery += "    AND SE1.E1_VENCTO  < '"+DTOS(MV_PAR04)+"'
	_sQuery += "    AND SE1.E1_TIPO    IN ('NF ','CH ') "
	_sQuery += " GROUP BY SA1.A1_VEND "
	_sQuery += " ORDER BY SA1.A1_VEND "	
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmpD,.F.,.F.)	
	Do While !(cAliasTmpD)->(Eof())
	
	   DbSelectArea(cAliasTrb)
	   If (cAliasTrb)->(DbSeek((cAliasTmpD)->a1_vend))
	      reclock(cAliasTrb,.F.)
	   Else
	      reclock(cAliasTrb,.T.)
	      (cAliasTrb)->TRB_CODROT := (cAliasTmpD)->a1_vend
	   Endif
	
	   (cAliasTrb)->TRB_TITDEV := (cAliasTmpD)->TITULOS
	   (cAliasTrb)->TRB_VALTIT := (cAliasTmpD)->VALOR
	
	   (cAliasTrb)->(MsUnlock())
	
	   (cAliasTmpD)->(DbSkip())
	EndDo
	(cAliasTmpD)->(DbCloseArea())
	
	(cAliasTmp1)->(DbSkip())
	
EndDo
(cAliasTmp1)->(DbCloseArea())

//--------------------------------------------------------
// REALIZA O CALCULO DAS VARIACOES NO ARQUIVO TEMPORARIO
// NAO TIRAR ESTE CODIGO DESTE LOCAL POIS OS NUMEROS
// SERAO ALTERADOS
//--------------------------------------------------------
DbSelectArea(cAliasTrb)
(cAliasTrb)->(DbGoTop())
Do While !(cAliasTrb)->(EOF())
	
	If _cCodVend != (cAliasTrb)->TRB_CODROT
		RecLock(cAliasTrb,.F.)
		_cCodVend := (cAliasTrb)->TRB_CODROT
	EndIf
	
	(cAliasTrb)->TRB_VAR001 := ( (cAliasTrb)->TRB_REA001 / (cAliasTrb)->TRB_OBJ001 ) * 100 //VARIACAO DO  GRUPO  0001
	(cAliasTrb)->TRB_VAR002 := ( (cAliasTrb)->TRB_REA002 / (cAliasTrb)->TRB_OBJ002 ) * 100 //VARIACAO DOS GRUPOS 0002+0006
	(cAliasTrb)->TRB_VAR003 := ( (cAliasTrb)->TRB_REA003 / (cAliasTrb)->TRB_OBJ003 ) * 100 //VARIACAO DOS GRUPOS 0003+0004
	(cAliasTrb)->TRB_VAR006 := ( (cAliasTrb)->TRB_REA006 / (cAliasTrb)->TRB_OBJ006 ) * 100 //VARIACAO DOS GRUPOS 0005+0007
	(cAliasTrb)->TRB_VARTOT := ( (cAliasTrb)->TRB_REATOT / (cAliasTrb)->TRB_OBJTOT ) * 100 //TOTAL DAS VARIACOES
	
	//CALCULO DAS TENDENCIAS
	(cAliasTrb)->TRB_TEN001 := ( (cAliasTrb)->TRB_REA001 / nDiaAtu ) * nTotDias //TENDENCIA DO GRUPO 001
	(cAliasTrb)->TRB_TEN002 := ( (cAliasTrb)->TRB_REA002 / nDiaAtu ) * nTotDias //TENDENCIA DOS GRUPOS 0002+0006
	(cAliasTrb)->TRB_TEN003 := ( (cAliasTrb)->TRB_REA003 / nDiaAtu ) * nTotDias //TENDENCIA DOS GRUPOS 0003+0004
	(cAliasTrb)->TRB_TEN006 := ( (cAliasTrb)->TRB_REA006 / nDiaAtu ) * nTotDias //TENDENCIA DOS GRUPOS 0005+0007
	(cAliasTrb)->TRB_TENTOT := ( (cAliasTrb)->TRB_REATOT / nDiaAtu ) * nTotDias //TOTAL DAS TENDENCIAS
	
	//CALCULO FATURAMENTO POR CLIENTE
	(cAliasTrb)->TRB_FATCLI := ((cAliasTrb)->TRB_REATOT / (cAliasTrb)->TRB_POTTOT)
   
   //CALCULO CONSERVADORAS
   (cAliasTrb)->TRB_PECONS := ((cAliasTrb)->TRB_NRCONS / (cAliasTrb)->TRB_POTTOT )
	(cAliasTrb)->TRB_FTCONS := ((cAliasTrb)->TRB_REATOT / (cAliasTrb)->TRB_NRCONS )
      	
	//CALCULO CLIENTES SEM COMPRA
	(cAliasTrb)->TRB_PESCOM := (((cAliasTrb)->TRB_CLSCOM / (cAliasTrb)->TRB_POTTOT ) * 100)
	
	//CALCULO PERCENTUAL DE DEVOLUCOES
	If mv_par06 == 1
	   (cAliasTrb)->TRB_PERDEV := ( (cAliasTrb)->TRB_LTRDEV / (cAliasTrb)->TRB_REATOT ) * 100
	Else
	   (cAliasTrb)->TRB_PERDEV := ( (cAliasTrb)->TRB_VLRDEV / (cAliasTrb)->TRB_REATOT ) * 100
	EndIf
	
	//CALCULO DO PERCENTUAL DE INDENIZACOES
	(cAliasTrb)->TRB_PERIND := ( (cAliasTrb)->TRB_VLRIND / (cAliasTrb)->TRB_VLRTOT ) * 100
	
	MsUnlock(cAliasTrb)
	
	(cAliasTrb)->(DbSkip())
EndDo

// ------------------------------------------------------------------------------------------------
// inicio da impressao
// ------------------------------------------------------------------------------------------------
//                   1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2
//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
cabec1 := "ROTA [                 O B J E T I V O                 LITROS ] [                R E A L I Z A D O             REAIS ] [            V A R I A C A O %          ] [                   T E N D E N C I A                   ]"
cabec2 := "     [      IMPULSE     TAKE-HOME    SCOOP+SECA         TOTAL ] [   IMPULSE     TAKE-HOME    SCOOP+SECA        TOTAL ] [ IMPULSE  TAKEHOME   SCO+SEC     TOTAL ] [      IMPULSE     TAKE-HOME     SCOO+SECA         TOTAL]"

_Vez:=1
tot_obj001 := 0
tot_obj002 := 0
tot_obj003 := 0
tot_obj006 := 0
tot_objtot := 0
tot_rea001 := 0
tot_rea002 := 0
tot_rea003 := 0
tot_rea006 := 0
tot_reatot := 0
tot_vlrtot := 0
tot_var001 := 0
tot_var002 := 0
tot_var003 := 0
tot_var006 := 0
tot_vartot := 0
tot_ten001 := 0
tot_ten002 := 0
tot_ten003 := 0
tot_ten006 := 0
tot_tentot := 0
//tot_nrcons := 0

DbSelectArea(cAliasTrb)
(cAliasTrb)->(dbgotop())

if(!lWork)
SETREGUA(LASTREC())
endIf

DbSelectArea(cAliasTrb)
(cAliasTrb)->(DbGoTop())
Do While !(cAliasTrb)->(eof())
	
	if(!lWork)
	INCREGUA()
	endIf
	
	If li>70
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	EndIf
	
	If _Vez == 1
		@ li, 000 PSAY "Periodo de " + dtoc(mv_par03) + " ate " + dtoc(mv_par04)
      li+=1   
      //_Vez := 1
	  	_Vez := 2
	EndIf
	
	//CODIGO DA ROTA
	@ li, 000 PSAY (cAliasTrb)->TRB_CODROT     PICTURE "@!"
	
	//QUADRO -> OBJETIVOS/METAS
	@ li, 005 PSAY (cAliasTrb)->TRB_OBJ001     PICTURE "@E 999,999,999.99" 
	@ li, 019 PSAY (cAliasTrb)->TRB_OBJ002     PICTURE "@E 999,999,999.99"
	@ li, 033 PSAY (cAliasTrb)->TRB_OBJ003     PICTURE "@E 999,999,999.99"
	@ li, 047 PSAY (cAliasTrb)->TRB_OBJTOT     PICTURE "@E 999,999,999.99"
	
	//QUADRO -> REALIZADO
	@ li, 061 PSAY (cAliasTrb)->TRB_REA001     PICTURE "@E 999,999,999.99"
	@ li, 075 PSAY (cAliasTrb)->TRB_REA002     PICTURE "@E 999,999,999.99"
	@ li, 089 PSAY (cAliasTrb)->TRB_REA003     PICTURE "@E 999,999,999.99"
	@ li, 103 PSAY (cAliasTrb)->TRB_REATOT     PICTURE "@E 999,999,999.99"
	
	//QUADRO -> VARIACAO
	@ li, 120 PSAY (cAliasTrb)->TRB_VAR001     PICTURE "@E 99999.99"
	@ li, 128 PSAY "%"
	@ li, 130 PSAY (cAliasTrb)->TRB_VAR002     PICTURE "@E 99999.99"
	@ li, 138 PSAY "%"
	@ li, 140 PSAY (cAliasTrb)->TRB_VAR003     PICTURE "@E 99999.99"
	@ li, 148 PSAY "%"
	@ li, 150 PSAY (cAliasTrb)->TRB_VARTOT     PICTURE "@E 99999.99"
	@ li, 158 PSAY "%"
	
	//QUADRO -> TENDENCIA
	@ li, 161 PSAY (cAliasTrb)->TRB_TEN001     PICTURE "@E 999,999,999.99"
	@ li, 175 PSAY (cAliasTrb)->TRB_TEN002     PICTURE "@E 999,999,999.99"
	@ li, 189 PSAY (cAliasTrb)->TRB_TEN003     PICTURE "@E 999,999,999.99"
	@ li, 203 PSAY (cAliasTrb)->TRB_TENTOT     PICTURE "@E 999,999,999.99"
	
	// totais objetivos
	tot_obj001 += (cAliasTrb)->TRB_OBJ001
	tot_obj002 += (cAliasTrb)->TRB_OBJ002
	tot_obj003 += (cAliasTrb)->TRB_OBJ003
	tot_obj006 += (cAliasTrb)->TRB_OBJ006
	tot_objtot += (cAliasTrb)->TRB_OBJTOT
	
	// totais realizados
	tot_rea001 += (cAliasTrb)->TRB_REA001
	tot_rea002 += (cAliasTrb)->TRB_REA002
	tot_rea003 += (cAliasTrb)->TRB_REA003
	tot_rea006 += (cAliasTrb)->TRB_REA006
	tot_reatot += (cAliasTrb)->TRB_REATOT
	tot_vlrtot += (cAliasTrb)->TRB_VLRTOT
	
	//totais das variacoes
	tot_var001 += (cAliasTrb)->TRB_VAR001
	tot_var002 += (cAliasTrb)->TRB_VAR002
	tot_var003 += (cAliasTrb)->TRB_VAR003
	tot_var006 += (cAliasTrb)->TRB_VAR006
	tot_vartot += (cAliasTrb)->TRB_VARTOT
	
	//totais das estimativas
	tot_ten001 += (cAliasTrb)->TRB_TEN001
	tot_ten002 += (cAliasTrb)->TRB_TEN002
	tot_ten003 += (cAliasTrb)->TRB_TEN003
	tot_ten006 += (cAliasTrb)->TRB_TEN006
	tot_tentot += (cAliasTrb)->TRB_TENTOT
	
	li++
	
	(cAliasTrb)->(DbSkip())
	
EndDo

li+=1

//totais dos objetivos
@ li, 005 PSAY TOT_OBJ001  PICTURE "@E 999,999,999.99"
@ li, 019 PSAY TOT_OBJ002  PICTURE "@E 999,999,999.99"
@ li, 033 PSAY TOT_OBJ003  PICTURE "@E 999,999,999.99"
@ li, 047 PSAY TOT_OBJTOT  PICTURE "@E 999,999,999.99"

//totais realizados
@ li, 061 PSAY TOT_REA001  PICTURE "@E 999,999,999.99"
@ li, 075 PSAY TOT_REA002  PICTURE "@E 999,999,999.99"
@ li, 089 PSAY TOT_REA003  PICTURE "@E 999,999,999.99"
@ li, 103 PSAY TOT_REATOT  PICTURE "@E 999,999,999.99"

//totais percentuais de variacao litros
@ li, 120 PSAY ((TOT_REA001/TOT_OBJ001)*100) PICTURE "@E 99999.99"
@ li, 128 PSAY "%"
@ li, 130 PSAY ((TOT_REA002/TOT_OBJ002)*100) PICTURE "@E 99999.99" 
@ li, 138 PSAY "%"
@ li, 140 PSAY ((TOT_REA003/TOT_OBJ003)*100) PICTURE "@E 99999.99"
@ li, 148 PSAY "%"
@ li, 150 PSAY ((TOT_REATOT/TOT_OBJTOT)*100) PICTURE "@E 99999.99"
@ li, 158 PSAY "%"

//totais das estimativas
@ li, 161 PSAY TOT_TEN001 PICTURE "@E 999,999,999.99"
@ li, 175 PSAY TOT_TEN002 PICTURE "@E 999,999,999.99"
@ li, 189 PSAY TOT_TEN003 PICTURE "@E 999,999,999.99"
@ li, 203 PSAY TOT_TENTOT PICTURE "@E 999,999,999.99"

li+=1
@ li, 080 PSAY " ---------> TEMPO  DECORRIDO "+cValToCHar(nPercDias)+"% <--------- " 
li++
li++
@ li, 000 PSAY "______________________________________________________________________________________________________________________________________________________________________________________________________________________________"
li++
//                       1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2
//              0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
@ li, 000 PSAY "ROTA [ VISAO GERENCIAL  POTENCIAL CLIENTES ] [ CLIENTES CLIENTES ] [ FATURAMENTO  CONSERV.   MED.   FATURAMENTO   N.CLIENTES   ( % ) ] [ TITULOS           VALOR ] [  DEVOLUCOES      ( % ) ] [ INDENIZACOES       ( % ) ]    "
li++
//                       1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2
//              0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
If mv_par06 == 1
   //@ li, 000 PSAY "     [   A    B    C    D   CN  VIP  TOTAL ] [  ABERTOS FECHADOS ] [ POR CLIENTE                    POR CONSERV.  S/ COMPRAR         ] [  ATRASO                 ] [      LITROS            ] [                          ]    "
   //@ li, 000 PSAY "     [   P    G    S    B            TOTAL ] [  ABERTOS FECHADOS ] [ POR CLIENTE                    POR CONSERV.  S/ COMPRAR         ] [  ATRASO                 ] [      LITROS            ] [                          ]    "
   @ li, 000 PSAY "     [   1    2    3    4    5       TOTAL ] [  ABERTOS FECHADOS ] [ POR CLIENTE                    POR CONSERV.  S/ COMPRAR         ] [  ATRASO                 ] [      LITROS            ] [                          ]    "
Else
   //@ li, 000 PSAY "     [   A    B    C    D   CN  VIP  TOTAL ] [  ABERTOS FECHADOS ] [ POR CLIENTE                    POR CONSERV.  S/ COMPRAR         ] [  ATRASO                 ] [       VALOR            ] [                          ]    "
   //@ li, 000 PSAY "     [   P    G    S    B            TOTAL ] [  ABERTOS FECHADOS ] [ POR CLIENTE                    POR CONSERV.  S/ COMPRAR         ] [  ATRASO                 ] [       VALOR            ] [                          ]    "
   @ li, 000 PSAY "     [   1    2    3    4    5       TOTAL ] [  ABERTOS FECHADOS ] [ POR CLIENTE                    POR CONSERV.  S/ COMPRAR         ] [  ATRASO                 ] [       VALOR            ] [                          ]    "
EndIf
li++
@ li, 000 PSAY "______________________________________________________________________________________________________________________________________________________________________________________________________________________________"
li++

tot_poten1  := 0
tot_poten2  := 0
tot_poten3  := 0
tot_poten4  := 0
tot_poten5  := 0
tot_potenv  := 0
tot_pottot  := 0
tot_nrcons  := 0
tot_ftcons  := 0
tot_clscom  := 0
tot_titdev  := 0
tot_valtit  := 0
tot_vlrdev  := 0
tot_nrpedi  := 0
tot_nrvisi  := 0
tot_aberto  := 0
tot_fechad  := 0
tot_fclien  := 0
tot_totave  := 0
tot_vlrdev  := 0
tot_perdev  := 0
tot_ltrdev  := 0
tot_vlrind  := 0

nCont  := 0
_nTM01 := 0
_nTM02 := 0
_Vez   := 1

//u_ShowTrb(cAliasTrb)

DbSelectArea(cAliasTrb)
(cAliasTrb)->(DbGoTop())

if(!lWork)
SetRegua(LASTREC())
endIf

DbSelectArea(cAliasTrb)
(cAliasTrb)->(DbGoTop())
Do While ! (cAliasTrb)->(EOF())
	
	if(!lWork)
	INCREGUA("Impressao parte 2...")	
	endIf
	
	@ li, 000 PSAY (cAliasTrb)->TRB_CODROT  PICTURE "@!"
	
	//QUADRO -> CLASSIFICACAO DE POTENCIAIS
	@ li, 006 PSAY (cAliasTrb)->TRB_POTEN1     PICTURE "@E 9999"
	@ li, 011 PSAY (cAliasTrb)->TRB_POTEN2     PICTURE "@E 9999"
	@ li, 016 PSAY (cAliasTrb)->TRB_POTEN3     PICTURE "@E 9999"
	@ li, 021 PSAY (cAliasTrb)->TRB_POTEN4     PICTURE "@E 9999"
	@ li, 026 PSAY (cAliasTrb)->TRB_POTEN5     PICTURE "@E 9999"
	//20151022 - altera็ใo para os novos potencias
	//@ li, 026 PSAY (cAliasTrb)->TRB_POTENN     PICTURE "@E 9999"
	//@ li, 031 PSAY (cAliasTrb)->TRB_POTENV     PICTURE "@E 9999"
	@ li, 038 PSAY (cAliasTrb)->TRB_POTTOT     PICTURE "@E 9999"
	
	//TOTAIS DOS POTENCIAIS
	tot_poten1  += (cAliasTrb)->TRB_POTEN1
	tot_poten2  += (cAliasTrb)->TRB_POTEN2
	tot_poten3  += (cAliasTrb)->TRB_POTEN3
	tot_poten4  += (cAliasTrb)->TRB_POTEN4
	tot_poten5  += (cAliasTrb)->TRB_POTEN5
	//tot_potenn  += (cAliasTrb)->TRB_POTENN
	//tot_potenv  += (cAliasTrb)->TRB_POTENV
	tot_pottot  += (cAliasTrb)->TRB_POTTOT
	
	//QUADRO -> TOTAL DE CLIENTES ABERTOS E FECHADOS
	@ li, 049 PSAY (cAliasTrb)->TRB_ABERTO  PICTURE "@E 999999"
	@ li, 058 PSAY (cAliasTrb)->TRB_FECHAD  PICTURE "@E 999999"
	
	//TOTAIS DE CLIENTES ABERTOS E FECHADOS
	tot_aberto += (cAliasTrb)->TRB_ABERTO
	tot_fechad += (cAliasTrb)->TRB_FECHAD
	
	//QUADRO FATURAMENTO POR CLIENTE
	@ li, 071 PSAY (cAliasTrb)->TRB_FATCLI PICTURE "@E 99,999.99"
	
	//TOTAL DE FATURAMENTO POR CLIENTE
	tot_fclien += (cAliasTrb)->TRB_FATCLI
	
	//QUADRO DE CONSERVADORAS
	@ li, 083 PSAY (cAliasTrb)->TRB_NRCONS  PICTURE "@E 9999999"      //TOTAL DE CONSERVADORAS
	@ li, 091 PSAY (cAliasTrb)->TRB_PECONS  PICTURE "@E 999.99"       //PERCENTUAL DE CONSERVADORAS POR CLIENTE
   @ li, 100 PSAY (cAliasTrb)->TRB_FTCONS  PICTURE "@E 9,999,999.99" //FATURAMENTO POR CONSERVADORA
	@ li, 118 PSAY (cAliasTrb)->TRB_CLSCOM  PICTURE "@E 999999"       //CLIENTES SEM COMPRA
   @ li, 126 PSAY (cAliasTrb)->TRB_PESCOM  PICTURE "@E 999.99"       //PERCENTUAL DE CLIENTES SEM COMPRA
   	
	//TOTAL DE CONSERVADORAS
	tot_nrcons += (cAliasTrb)->TRB_NRCONS
	tot_ftcons += (cAliasTrb)->TRB_FTCONS
	tot_clscom += (cAliasTrb)->TRB_CLSCOM
		
	//QUADRO DE TITULOS
	@ li, 137 PSAY (cAliasTrb)->TRB_TITDEV  PICTURE "@E 9999999"        //TOTAL DE TITULOS EM ATRASO
	@ li, 146 PSAY (cAliasTrb)->TRB_VALTIT  PICTURE "@E 999,999,999.99" //VALOR TOTAL DOS TITULOS EM ATRASO
	
	//TOTAL DOS TITULOS
	tot_titdev += (cAliasTrb)->TRB_TITDEV
	tot_valtit += (cAliasTrb)->TRB_VALTIT
	
	//QUADRO DE DEVOLUCOES
	If mv_par06 == 1
	   @ li, 164 PSAY (cAliasTrb)->TRB_LTRDEV  PICTURE "@E 9,999,999.99"
	Else
	   @ li, 164 PSAY (cAliasTrb)->TRB_VLRDEV  PICTURE "@E 9,999,999.99"
	EndIf
	@ li, 180 PSAY (cAliasTrb)->TRB_PERDEV  PICTURE "@E 9,999.99"
	
	//TOTAL DE DEVOLUCOES
	If mv_par06 == 1
	   tot_ltrdev += (cAliasTrb)->TRB_LTRDEV
	Else
	   tot_vlrdev += (cAliasTrb)->TRB_VLRDEV
	EndIf
	tot_perdev += (cAliasTrb)->TRB_PERDEV
	
	//QUADRO DE INDENIZACOES
	@ li, 192 PSAY (cAliasTrb)->TRB_VLRIND  picture "@E 9,999,999.99"
	@ li, 209 PSAY (cAliasTrb)->TRB_PERIND  picture "@E 999.99"
	
	//TOTAL DE INDENIZACOES
	tot_vlrind += (cAliasTrb)->TRB_VLRIND
	
	tot_totave++
	nCont++
	li++
	
	(cAliasTrb)->(DbSkip())
	
EndDo
li++

//IMPRESSAO DOS TOTAIS DOS POTENCIAIS DE CLIENTES
@ li, 006 PSAY TOT_POTEN1   PICTURE "@E 9999"
@ li, 011 PSAY TOT_POTEN2   PICTURE "@E 9999"
@ li, 016 PSAY TOT_POTEN3   PICTURE "@E 9999"
@ li, 021 PSAY TOT_POTEN4   PICTURE "@E 9999"
@ li, 026 PSAY TOT_POTEN5   PICTURE "@E 9999"

//@ li, 026 PSAY TOT_POTENN   PICTURE "@E 9999"
//@ li, 031 PSAY TOT_POTENV   PICTURE "@E 9999"
@ li, 038 PSAY TOT_POTTOT   PICTURE "@E 9999"

//IMPRESSAO DOS TOTAIS DE CLIENTES FECHADOS E ABERTOS
@ li, 049 PSAY TOT_ABERTO   PICTURE "@E 999999"
@ li, 058 PSAY TOT_FECHAD   PICTURE "@E 999999"

//IMPRESSAO DOS TOTAIS DE FATURAMENTO POR CLIENTE
@ li, 071 PSAY (TOT_FCLIEN/TOT_TOTAVE)          PICTURE "@E 99,999.99"

//IMPRESSAO DOS TOTAIS DE CONSERVADORAS
@ li, 083 PSAY TOT_NRCONS                       PICTURE "@E 9999999"
@ li, 091 PSAY (TOT_NRCONS/TOT_POTTOT)          PICTURE "@E 999.99"
@ li, 100 PSAY (TOT_FTCONS/nCont)               PICTURE "@E 9,999,999.99"
@ li, 118 PSAY TOT_CLSCOM                       PICTURE "@E 999999"
@ li, 126 PSAY ((TOT_CLSCOM/TOT_POTTOT)*100)    PICTURE "@E 999.99"

//IMPRESSAO DOS TOTAIS DE TITULOS
@ li, 137 PSAY TOT_TITDEV                       PICTURE "@E 9999999"
@ li, 146 PSAY TOT_VALTIT                       PICTURE "@E 999,999,999.99"

//IMPRESSAO DOS TOTAIS DE DEVOLUCAO
If mv_par06 == 1
	@ li, 164 PSAY TOT_LTRDEV                    PICTURE "@E 9,999,999.99"
	@ li, 180 PSAY ((TOT_LTRDEV/TOT_REATOT)*100) PICTURE "@E 9,999.99"
Else
   @ li, 164 PSAY TOT_VLRDEV                    PICTURE "@E 9,999,999.99"
   @ li, 180 PSAY ((TOT_VLRDEV/TOT_REATOT)*100) PICTURE "@E 9,999.99"
EndIf

//IMPRESSAO DOS TOTAIS DE INDENIZACOES
@ li, 192 PSAY TOT_VLRIND                       PICTURE "@E 9,999,999.99"
@ li, 209 PSAY ((TOT_VLRIND/TOT_VLRTOT)*100)    PICTURE "@E 999.99"

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

Set Device To Screen

Set Printer To

If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_GEREN  บAutor  ณMicrosiga           บ Data ณ  07/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RptDetail_Year()

Local nTotNUtl   := 0
Local nTotDias   := 0
Local nTotNUtlHj := 0
Local nDiaAtu    := 0
Local nPercDias  := 0
Local cJan       := ""
Local cFev       := ""
Local cMar       := ""
Local cAbr       := ""
Local cMai       := ""
Local cJun       := ""
Local cJul       := ""
Local cAgo       := ""
Local cSet       := ""
Local cOut       := ""
Local cNov       := ""
Local cDez       := ""
Local _sIn       := ""
Local cAlias     := ""
Local cAlias2    := ""
Local cAliasTmp1 := ""
Local cAliasTmp2 := ""
Local cAliasTmp3 := ""
Local cAliasTmp4 := ""
Local cAliasTmp5 := ""
Local cAliasTmp6 := ""
Local cAliasTmp7 := ""
Local cAliasTmp8 := ""
Local cAliasTmp9 := ""
Local cAliasTmpA := ""
Local cAliasTmpB := ""
Local cAliasTmpC := ""
Local cAliasTmpD := ""
Local cAliasTmpE := ""
Local cAliasTmpF := ""
Local _aAreaTmp  := {}
Local _aArea1    := {}
Local _aArea2    := {}
Local _aArea3    := {}
Local _aArea4    := {}
Local _aArea5    := {}
Local _aArea6    := {}
Local _aArea7    := {}
Local _aArea8    := {}
Local _aArea9    := {}
Local _aAreaA    := {}
Local _aAreaB    := {}
Local _aAreaC    := {}
Local _aAreaD    := {}
Local _aAreaE    := {}
Local _aAreaF    := {}
Local cAliasTrb  := GetNextAlias()
Local _cCodVend  := "######"

// Cria arquivo temporario
u_ArqTrb ("Cria", cAliasTrb, {{"TRB_CODROT"  ,"C",03,0},;    // Codigo da rota
										{"TRB_OBJ001"  ,"N",14,2},;    // Objetivo do grupo 0001
										{"TRB_OBJ002"  ,"N",14,2},;    // Objetivo do grupo 0002
										{"TRB_OBJ003"  ,"N",14,2},;    // Objetivo do grupo 0003
										{"TRB_OBJ006"  ,"N",14,2},;    // Objetivo do grupo 0006
										{"TRB_OBJTOT"  ,"N",14,2},;    // Total dos objetivos
										{"TRB_REA001"  ,"N",14,2},;    // Realizado do grupo 0001 Qtde
										{"TRB_REA002"  ,"N",14,2},;    // Realizado do grupo 0002 Qtde
										{"TRB_REA003"  ,"N",14,2},;    // Realizado do grupo 0003 Qtde
										{"TRB_REA006"  ,"N",14,2},;    // Realizado do grupo 0006 Qtde
										{"TRB_REATOT"  ,"N",14,2},;    // Total do realizado Qtde
										{"TRB_VLRTOT"  ,"N",14,2},;    // Total do realizado Valor
										{"TRB_VAR001"  ,"N",14,2},;    // Variacao do grupo 0001
										{"TRB_VAR002"  ,"N",14,2},;    // Variacao do grupo 0002
										{"TRB_VAR003"  ,"N",14,2},;    // Variacao do grupo 0003
										{"TRB_VAR006"  ,"N",14,2},;    // Variacao do grupo 0006
										{"TRB_VARTOT"  ,"N",14,2},;    // Total da variacao
										{"TRB_TEN001"  ,"N",14,2},;    // Tendencia do grupo 0001
										{"TRB_TEN002"  ,"N",14,2},;    // Tendencia do grupo 0002
										{"TRB_TEN003"  ,"N",14,2},;    // Tendencia do grupo 0003
										{"TRB_TEN006"  ,"N",14,2},;    // Tendencia do grupo 0006
										{"TRB_TENTOT"  ,"N",14,2},;    // Total Tendencia
										{"TRB_POTEN1"  ,"N",14,2},;    // Clientes com potencial 1
										{"TRB_POTEN2"  ,"N",14,2},;    // Clientes com potencial 2
										{"TRB_POTEN3"  ,"N",14,2},;    // Clientes com potencial 3
										{"TRB_POTEN4"  ,"N",14,2},;    // Clientes com potencial 4
										{"TRB_POTEN5"  ,"N",14,2},;    // Clientes com potencial 5
										{"TRB_POTTOT"  ,"N",14,2},;    // Total do potencial
										{"TRB_FATCLI"  ,"N",14,2},;    // Faturamento por cliente
										{"TRB_NRCONS"  ,"N",14,2},;    // Numero de conservadoras
										{"TRB_PECONS"  ,"N",08,2},;    // Percentual
										{"TRB_FTCONS"  ,"N",14,2},;    // Faturamento da conservadora
										{"TRB_CLSCOM"  ,"N",14,2},;    // Clientes sem comprar
										{"TRB_PESCOM"  ,"N",08,2},;    // Percentual
										{"TRB_VLRIND"  ,"N",14,2},;    // Valor da Indenizacao
										{"TRB_PERIND"  ,"N",08,2},;    // Percentual da Indenizacao
										{"TRB_LTRDEV"  ,"N",14,2},;    // Litros da Devolucao
										{"TRB_VLRDEV"  ,"N",14,2},;    // Valor da Devolucao
										{"TRB_PERDEV"  ,"N",10,2},;    // Percentual
										{"TRB_TITDEV"  ,"N",14,2},;    // Total de titulos em atraso
										{"TRB_VALTIT"  ,"N",14,2},;    // Valor total de titulos em atraso
										{"TRB_NRVISI"  ,"N",06,0},;    // Numero de visitas
										{"TRB_NRPEDI"  ,"N",06,0},;    // Numero de pedidos
										{"TRB_ABERTO"  ,"N",06,0},;    // Numero de clientes abertos
										{"TRB_FECHAD"  ,"N",06,0}},;   // Numero de clientes fechados
										{"TRB_CODROT"},;
										_aArqTrb)

										//{"TRB_POTENN"  ,"N",14,2},;    // Clientes com potencial CN
										//{"TRB_POTENV"  ,"N",14,2},;    // Clientes com potencial VIP
//PREPARA A CLAUSULA IN PARA A PESQUISA DAS METAS E OBJETIVOS
If ALLTRIM(cMesAnoI) == ALLTRIM(cMesAnoI2)
   cJan := '01'+RIGHT(ALLTRIM(cMesAnoI),4)+";"
   cFev := '02'+RIGHT(ALLTRIM(cMesAnoI),4)+";"
   cMar := '03'+RIGHT(ALLTRIM(cMesAnoI),4)+";"
   cAbr := '04'+RIGHT(ALLTRIM(cMesAnoI),4)+";"
   cMai := '05'+RIGHT(ALLTRIM(cMesAnoI),4)+";"
   cJun := '06'+RIGHT(ALLTRIM(cMesAnoI),4)+";"
   cJul := '07'+RIGHT(ALLTRIM(cMesAnoI),4)+";"
   cAgo := '08'+RIGHT(ALLTRIM(cMesAnoI),4)+";"
   cSet := '09'+RIGHT(ALLTRIM(cMesAnoI),4)+";"
   cOut := '10'+RIGHT(ALLTRIM(cMesAnoI),4)+";"
   cNov := '11'+RIGHT(ALLTRIM(cMesAnoI),4)+";"
   cDez := '12'+RIGHT(ALLTRIM(cMesAnoI),4)+";"   
   _sIn := cJan+cFev+cMar+cAbr+cMai+cJun+cJul+cAgo+cSet+cOut+cNov+cDez      
Else
   MsgAlert("O Intervalo Selecionado ้ Maior Que 1 (UM) Ano.    "+CHR(10)+CHR(13)+;
            "Haverแ Distor็๕es Nos Valores De Metas e Objetivos."+CHR(10)+CHR(13)+;
            "Verifique Os Parโmetros")
   RETURN
EndIf

// ------------------------------------------------------------
// ALIMENTA O ARQUIVO TEMPORARIO COM AS INFORMACOES DO SISTEMA
// ------------------------------------------------------------
cAliasTmp1 := GetNextAlias()
_sQuery    := ""
_sQuery += " SELECT A3.A3_COD, "
_sQuery += "        A3.A3_NOME "
_sQuery += "   FROM "+RetSQLName("SA3")+" A3 "
_sQuery += "  WHERE A3.A3_FILIAL  = '" + xfilial("SA3") + "' "
_sQuery += "    AND A3.D_E_L_E_T_ = '' "
_sQuery += "    AND A3.A3_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += " ORDER BY A3.A3_COD"
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp1,.F.,.F.)
Do While !(cAliasTmp1)->(Eof())
	
	// INCLUI OS OBJETIVOS/METAS DO VENDEDOR_____________________________________________________________________
	cAliasTmp2 := GetNextAlias()
	_sQuery    := ""
	_sQuery += " SELECT A3.A3_COD, "
	_sQuery += "        A3.A3_NOME, "
	_sQuery += "        ZN.ZN_MESANO, "
	_sQuery += "        ZN.ZN_GRUPO, "
	_sQuery += "        SUM(ZN.ZN_TOTAL) AS META "
	_sQuery += "   FROM "+RetSQLName("SA3")+" A3, "
	_sQuery += "        "+RetSQLName("SZN")+" ZN  "
	_sQuery += "  WHERE A3.A3_FILIAL  = '" + xfilial("SA3") + "' "
	_sQuery += "    AND ZN.ZN_FILIAL  = '" + xfilial("SZN") + "' "
	_sQuery += "    AND A3.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZN.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZN.ZN_VENDE   = A3.A3_COD "
	_sQuery += "    AND ZN.ZN_GRUPO BETWEEN '0001' AND '0007' "
	_sQuery += "    AND ZN.ZN_VENDE   = '"+(cAliasTmp1)->a3_cod+ "' "
	//_sQuery += "    AND (( ZN.ZN_MESANO BETWEEN '" + cMesAnoI + "' AND '" + cMesAnoF + "') OR "
	//_sQuery += "         ( ZN.ZN_MESANO BETWEEN '" + cMesAnoI2 + "' AND '" + cMesAnoF2 + "')) "
//	_sQuery += "   AND ZN.ZN_MESANO IN "+FORMATIN(_sIn, ";")
	_sQuery += "   AND SUBSTRING(ZN.ZN_MESANO,3,4) = '"+SubString(cMesAnoI,3,4)+"'
	_sQuery += "   AND SUBSTRING(ZN.ZN_MESANO,1,2) BETWEEN '"+SubString(cMesAnoI,1,2)+"' and '"+SubString(cMesAnoF,1,2)+"' 
	_sQuery += " GROUP BY A3.A3_COD, "
	_sQuery += "          A3.A3_NOME, "
	_sQuery += "          ZN.ZN_MESANO, "
	_sQuery += "          ZN.ZN_GRUPO "
	_sQuery += " ORDER BY A3.A3_COD "
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp2,.F.,.F.)
	Do While !(cAliasTmp2)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
			reclock(cAliasTrb,.F.)
		Else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		EndIf
		
		Do Case
			Case (cAliasTmp2)->zn_grupo == "0001" //IMPULSE
				(cAliasTrb)->TRB_OBJ001 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0002" //TAKE HOME
				(cAliasTrb)->TRB_OBJ002 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0003" //SCOOPING
				(cAliasTrb)->TRB_OBJ003 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0004" //SECA
				(cAliasTrb)->TRB_OBJ003 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0005" //COBERTURA KARO
				(cAliasTrb)->TRB_OBJ006 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0006" //CARTEDOR
				(cAliasTrb)->TRB_OBJ002 += (cAliasTmp2)->meta
			Case (cAliasTmp2)->zn_grupo == "0007" //MULTIPACK
				(cAliasTrb)->TRB_OBJ006 += (cAliasTmp2)->meta
		EndCase
		(cAliasTrb)->TRB_OBJTOT := (cAliasTrb)->TRB_OBJ001+;
		(cAliasTrb)->TRB_OBJ002+;
		(cAliasTrb)->TRB_OBJ003+;
		(cAliasTrb)->TRB_OBJ006
		
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp2)->(DbSkip())
		
	EndDo
	(cAliasTmp2)->(DbCloseArea())
	
	// INCLUI O REALIZADO DO VENDEDOR_____________________________________________________________________
	cAliasTmp3 := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT F2.F2_VEND1, "
	_sQuery += "        D2.D2_GRUPO, "
	//Troca_Segunda_Unidade 
	//_sQuery += "        SUM(D2.D2_QTSEGUM) AS LITROS, "
	_sQuery += "SUM(ROUND(D2.D2_QUANT*B1.B1_DCONV,3)) AS LITROS, " 
	_sQuery += "        SUM(D2.D2_TOTAL) AS VALOR "
	_sQuery += "   FROM "+RetSqlName("SD2")+" D2, "
	_sQuery += "        "+RetSqlName("SF4")+" F4, "
	_sQuery += "        "+RetSqlName("SF2")+" F2, "
	_sQuery += "        "+RetSqlName("SB1")+" B1 "
	_sQuery += "  WHERE D2_FILIAL      = '"+xFilial("SD2") + "' "
	_sQuery += "    AND D2.D2_GRUPO    BETWEEN '0001' AND '0007' "
	_sQuery += "    AND D2_EMISSAO     BETWEEN '" + DTOS(MV_PAR03) + "' AND '"+DTOS(MV_PAR04)+"' "
	_sQuery += "    AND D2.D2_LOCAL    = '01' "
	_sQuery += "    AND D2.D2_TIPO     = 'N' "
	_sQuery += "    AND F2_FILIAL      = '"+xFilial("SF2")+"' "
	_sQuery += "    AND F2.F2_VEND1    = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND D2_DOC         = F2_DOC"
	_sQuery += "    AND D2_SERIE       = F2_SERIE"
	_sQuery += "    AND D2_CLIENTE     = F2_CLIENTE"
	_sQuery += "    AND D2_LOJA        = F2_LOJA"
	_sQuery += "    AND F4_FILIAL      = '"+xFilial("SF4")+"' "
	_sQuery += "    AND F4_CODIGO      = D2_TES"
	_sQuery += "    AND D2_COD         = B1_COD"	
	If mv_par07 == 1
		_sQuery += "    AND F4.F4_CALCLIT  = 'S' "
	Else
		_sQuery += "    AND F4.F4_DUPLIC  = 'S' "	
	Endif
	_sQuery += "    AND D2.D_E_L_E_T_  = '' "
	_sQuery += "    AND F2.D_E_L_E_T_  = '' "
	_sQuery += "    AND F4.D_E_L_E_T_  = '' "
	_sQuery += " GROUP BY F2.F2_VEND1, "
	_sQuery += "       D2.D2_GRUPO "
	_sQuery += " ORDER BY F2.F2_VEND1, "
	_sQuery += "       D2.D2_GRUPO "
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp3,.F.,.F.)
	Do While !(cAliasTmp3)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
			RECLOCK(cAliasTrb,.F.)
		Else
			RECLOCK(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		EndIf
		
		Do Case
			Case (cAliasTmp3)->d2_grupo == "0001" //IMPULSE
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA001 += (cAliasTmp3)->litros
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA001 += (cAliasTmp3)->valor
				EndIf
				
			Case (cAliasTmp3)->d2_grupo == "0002" //TAKE HOME
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA002 += (cAliasTmp3)->litros
				Elseif mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA002 += (cAliasTmp3)->valor
				EndIf
				
			Case (cAliasTmp3)->d2_grupo == "0003" //SCOOPING
				if mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA003 += (cAliasTmp3)->litros
				elseif mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA003 += (cAliasTmp3)->valor
				endif
				
			Case (cAliasTmp3)->d2_grupo == "0004" //SECA
				If mv_par06 == 2 // valor
					(cAliasTrb)->TRB_REA003 += (cAliasTmp3)->valor
				EndIf
				
			Case (cAliasTmp3)->d2_grupo == "0005" //COBERTURA KARO
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA006 += (cAliasTmp3)->litros
				ElseIf mv_par06 == 2 // valor
					(cAliasTrb)->TRB_REA006 += (cAliasTmp3)->valor
				EndIf
				
			Case (cAliasTmp3)->d2_grupo == "0006" //CARTE DOR
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA002 += (cAliasTmp3)->litros
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA002 += (cAliasTmp3)->valor
				EndIf
				
			Case (cAliasTmp3)->d2_grupo == "0007" //MULTIPACK
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA006 += (cAliasTmp3)->litros
					
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA006 += (cAliasTmp3)->valor
					
				EndIf
		EndCase
		
		(cAliasTrb)->TRB_REATOT := (cAliasTrb)->TRB_REA001 +;
		(cAliasTrb)->TRB_REA002 +;
		(cAliasTrb)->TRB_REA003 +;
		(cAliasTrb)->TRB_REA006
		
		(cAliasTrb)->TRB_VLRTOT += (cAliasTmp3)->VALOR
		
		(cAliasTrb)->(msunlock())
		
		(cAliasTmp3)->(DbSkip())
	EndDo
	(cAliasTmp3)->(DbCloseArea())
	
	// INCLUI O NUMERO DE CONSERVADORAS_____________________________________________________________________
	cAliasTmp5 := GetNextAlias()
	_sQuery    := ""
	_sQuery += ""
	_sQuery += " SELECT A3.A3_COD, "
	_sQuery += "        COUNT(T9.T9_CLIENTE) AS TOTCONS "
	_sQuery += "   FROM "+RetSqlName("SA3")+" A3, "
	_sQuery += "        "+RetSqlName("ST9")+" T9, "
	_sQuery += "        "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	_sQuery += "    AND T9.T9_FILIAL  = '"+XFILIAL("ST9")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND A3.D_E_L_E_T_ = '' "
	_sQuery += "    AND T9.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND T9.T9_CLIENTE = A1.A1_COD  "
	_sQuery += "    AND T9.T9_LOJACLI = A1.A1_LOJA "
	_sQuery += "    AND A1.A1_VEND    = A3.A3_COD "
	_sQuery += "    AND T9.T9_CODFAMI = '000100' "   // FAMILIA DAS CONSERVADORAS
	_sQuery += "    AND T9.T9_CLIENTE <> '001839' "  // CLIENTE <> DIWIBOM
	_sQuery += "    AND T9.T9_SITBEM  = 'A' "        // SITUACAO DO BEM -> ATIVO
	_sQuery += "    AND A1.A1_POSFREG = 'S' "        // SITUACAO DO CLIENTE -> ATIVO
	_sQuery += "    AND A1.A1_MSBLQL  <> '1' "       // SITUACAO DO CLIENTE -> NAO BLOQUEADO
	_sQuery += "    AND A1.A1_VEND    = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += " GROUP BY A3.A3_COD "
	_sQuery += " ORDER BY A3.A3_COD "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp5,.f.,.f.)
	Do While !(cAliasTmp5)->(Eof())
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp5)->a3_cod))
		   reclock(cAliasTrb,.F.)
		Else
		   reclock(cAliastrb,.T.)
		   (cAliasTrb)->TRB_CODROT := (cAliasTmp5)->a3_cod
		EndIf
	   
	   (cAliasTrb)->TRB_NRCONS += (cAliasTmp5)->TOTCONS
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp5)->(DbSkip())
	EndDo
	(cAliasTmp5)->(DbCloseArea())
	
	// INCLUI O NUMERO DE CLIENTES SEM COMPRAR______________________________________________________________
	_dData := (ddatabase - mv_par05)
	cAliasTmp6 := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT A3.A3_COD, "
	_sQuery += "        COUNT(A1.A1_COD) AS NCOMPRA "
	_sQuery += "   FROM "+RetSqlName("SA3")+" A3, "
	_sQuery += "        "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND A3.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.A1_VEND    = A3.A3_COD "
	_sQuery += "    AND A1.A1_ULTCOM  <= '" +DTOS(_dData)+"' "
	_sQuery += "    AND A1.A1_ULTCOM  <> '' "
	_sQuery += "    AND A1.A1_POSFREG = 'S' "
	_sQuery += "    AND A1.A1_VEND = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += " GROUP BY A3.A3_COD "
	_sQuery += " ORDER BY A3.A3_COD "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp6,.f.,.f.)
	Do While !(cAliasTmp6)->(Eof())
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp6)->a3_cod))
			reclock(cAliasTrb,.F.)
		Else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp6)->a3_cod
		EndIf
		
		(cAliasTrb)->TRB_CLSCOM += (cAliasTmp6)->NCOMPRA
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp6)->(DbSkip())
	EndDo
	(cAliasTmp6)->(DbCloseArea())
	
	// INCLUI AS INDENIZACOES PAGAS___________________________________________________________________
	cAliasTmp7 := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT A3.A3_COD, "
	_sQuery += "        SUM(ZD.ZD_VALOR) AS VLRIND "
	_sQuery += "   FROM "+RetSqlName("SA3")+" A3, "
	_sQuery += "        "+RetSqlName("SZB")+" ZB, "
	_sQuery += "        "+RetSqlName("SZD")+" ZD, "
	_sQuery += "        "+RetSqlName("SA1")+" A1 "
	_sQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	_sQuery += "    AND ZB.ZB_FILIAL  = '"+XFILIAL("SZB")+"' "
	_sQuery += "    AND ZD.ZD_FILIAL  = '"+XFILIAL("SZD")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND A3.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZB.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZD.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.A1_COD     = ZD.ZD_CLIENTE "
	_sQuery += "    AND A1.A1_LOJA    = ZD.ZD_LOJA "
	_sQuery += "    AND A1.A1_VEND    = A3.A3_COD "
	_sQuery += "    AND ZB.ZB_CODIGO  = ZD.ZD_CODIGO "
	_sQuery += "    AND ZB.ZB_MOTIND BETWEEN '001' AND '005' "
	_sQuery += "    AND A1.A1_VEND    = '" + (cAliasTmp1)->a3_cod + "' "
	_sQuery += "    AND ZD.ZD_DTPGIND BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
	_sQuery += " GROUP BY A3.A3_COD "
	_sQuery += " ORDER BY A3.A3_COD "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp7,.f.,.f.)
	Do While !(cAliasTmp7)->(Eof())
	
	DbSelectArea(cAliasTrb)
	If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
	   Reclock(cAliasTrb,.F.)
	Else
	   Reclock(cAliasTrb,.T.)
	   (cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
	EndIf
	
	(cAliasTrb)->TRB_VLRIND += (cAliasTmp7)->vlrind
	
	(cAliasTrb)->(MsUnlock())
	
	(cAliasTmp7)->(DbSkip())
	EndDo
	(cAliasTmp7)->(DbCloseArea())
	
	// INCLUI INDENIZACOES PAGAS POR DEVOLUCAO VIA NOTA FISCAL DE ENTRADA___________________________
	cAliasTmp8 := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT A3.A3_COD, "
	_sQuery += "        SUM(D1.D1_TOTAL) AS VLRIND "
	_sQuery += "   FROM "+RetSqlName("SA3")+" A3, "
	_sQuery += "        "+RetSqlName("SD1")+" D1, "
	_sQuery += "        "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	_sQuery += "    AND D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND A3.D_E_L_E_T_ = '' "
	_sQuery += "    AND D1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND D1.D1_FORNECE = A1.A1_COD " //sosys
	_sQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA "
	_sQuery += "    AND A1.A1_VEND    = A3.A3_COD " //sosys 
	_sQuery += "    AND D1.D1_TIPO    = 'D' "
	//_sQuery += "    AND D1.D1_TES     = '025' "
	_sQuery += "    AND D1.D1_TES    IN ("+GETMV("DW_FB601IN")+")"  //SOSYS-S้rgio Sim๕es 11/07/24
	_sQuery += "    AND A1.A1_VEND = '" + (cAliasTmp1)->a3_cod + "' "
	_sQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
	_sQuery += " GROUP BY A3.A3_COD "
	_sQuery += " ORDER BY A3.A3_COD "
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp8,.F.,.F.)
	Do While !(cAliasTmp8)->(Eof())
	
	DbSelectArea(cAliasTrb)
	If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
	   reclock(cAliasTrb,.F.)
	Else
	   reclock(cAliasTrb,.T.)
	   (cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
	EndIf
	
	(cAliasTrb)->TRB_VLRIND += (cAliasTmp8)->vlrind
	(cAliasTrb)->TRB_PERIND := ( (cAliasTrb)->TRB_VLRIND / (cAliasTrb)->TRB_VLRTOT ) * 100
	
	(cAliasTrb)->(MsUnlock())
	
	(cAliasTmp8)->(DbSkip())
	EndDo
	(cAliasTmp8)->(DbCloseArea())
	
	// INCLUI AS DEVOLUCOES____________________________________________________________________________
	// ABATE AS DEVOLUCOES DO QUE FOI REALIZADO________________________________________________________
	cAliasTmp9 := GetNextAlias()
	_sQuery    := ""
	_sQuery += " SELECT A1.A1_VEND, "
	_sQuery += "        D1.D1_GRUPO, "
	_sQuery += "        D1.D1_TES, "
	//Troca_Segunda_Unidade 
	//_sQuery += "        SUM(D1.D1_QTSEGUM) AS LITROS, "
	_sQuery += "SUM(ROUND(D1.D1_QUANT*B1.B1_DCONV,3)) AS LITROS, " 
	_sQuery += "        SUM(D1.D1_TOTAL) AS VLRDEV "
	_sQuery += "   FROM "+RetSqlName("SD1")+" D1, "
	_sQuery += "        "+RetSqlName("SB1")+" B1, "
	_sQuery += "        "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "
	_sQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND D1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND B1.D_E_L_E_T_ = '' "
	_sQuery += "    AND D1.D1_FORNECE = A1.A1_COD "// sosys
	_sQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA "
	_sQuery += "    AND D1.D1_TIPO    = 'D' "
	//_sQuery += "    AND D1.D1_CF      IN ('1411','1949') "
	//_sQuery += "    AND D1.D1_CF      IN ('1411,1202') "//
	_sQuery += "    AND D1.D1_TES    IN ("+GETMV("DW_FB601LT")+")"
	_sQuery += "    AND D1.D1_COD     = B1.B1_COD "
	_sQuery += "    AND D1.D1_LOCAL   = '01' "
	_sQuery += "    AND A1.A1_VEND    = '" + (cAliasTmp1)->a3_cod + "' "
	If mv_par08 == 1
		_sQuery += "    AND D1.D1_DATORI BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"'"
	Else
		_sQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"'"
	Endif
	_sQuery += " GROUP BY A1.A1_VEND, "
	_sQuery += "          D1.D1_GRUPO, "
	_sQuery += "          D1.D1_TES "
	_sQuery += " ORDER BY A1.A1_VEND, "
	_sQuery += "          D1.D1_GRUPO, "
	_sQuery += "          D1.D1_TES "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp9,.f.,.f.)
	Do While !(cAliasTmp9)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
			reclock(cAliasTrb,.F.)
		Else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
		EndIf
		
		Do Case
			Case (cAliasTmp9)->d1_grupo == "0001"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA001 -= (cAliasTmp9)->litros
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA001 -= (cAliasTmp9)->vlrdev
				EndIf
				
			Case (cAliasTmp9)->d1_grupo == "0002"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA002 -= (cAliasTmp9)->litros
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA002 -= (cAliasTmp9)->vlrdev
				EndIf
				
			Case (cAliasTmp9)->d1_grupo == "0003"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA003 -= (cAliasTmp9)->litros
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA003 -= (cAliasTmp9)->vlrdev
				EndIf
				
			Case (cAliasTmp9)->d1_grupo == "0004"
				if mv_par06 == 2 // valor
					(cAliasTrb)->TRB_REA003 -= (cAliasTmp9)->vlrdev
				endif
				
			Case (cAliasTmp9)->d1_grupo == "0005"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA006 -= (cAliasTmp9)->litros
				ElseIf mv_par06 == 2 // valor
					(cAliasTrb)->TRB_REA006 -= (cAliasTmp9)->vlrdev
				EndIf
				
			Case (cAliasTmp9)->d1_grupo == "0006"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA002 -= (cAliasTmp9)->litros
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA002 -= (cAliasTmp9)->vlrdev
				EndIf
				
			Case (cAliasTmp9)->d1_grupo == "0007"
				If mv_par06 == 1      // litros
					(cAliasTrb)->TRB_REA006 -= (cAliasTmp9)->litros
					
				ElseIf mv_par06 == 2  // valor
					(cAliasTrb)->TRB_REA006 -= (cAliasTmp9)->vlrdev
					
				EndIf
		EndCase
		
		(cAliasTrb)->TRB_REATOT := (cAliasTrb)->TRB_REA001 +;
		(cAliasTrb)->TRB_REA002 +;
		(cAliasTrb)->TRB_REA003 +;
		(cAliasTrb)->TRB_REA006
		
		(cAliasTrb)->TRB_VLRTOT -= (cAliasTmp9)->vlrdev
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp9)->(DbSkip())
	EndDo
	(cAliasTmp9)->(DbCloseArea())
	
	// NO CALCULO DO PERCENTUAL DE DEVOLUCOES RETIRADO O TES 069 (CONFORME DECISAO DIA 09/05/08)
	cAliasTmpD := GetNextAlias()
	_sQuery    := ""
	_sQuery += " SELECT A1.A1_VEND, "
	_sQuery += "        D1.D1_GRUPO, "
	_sQuery += "        D1.D1_TES, "
	//Troca_Segunda_Unidade
	//_sQuery += "        SUM(D1.D1_QTSEGUM) AS LTRDEV, "
	_sQuery += "        SUM(ROUND(D1.D1_QUANT*B1.B1_DCONV,3)) AS LTRDEV, " 	
	_sQuery += "        SUM(D1.D1_TOTAL) AS VLRDEV "
	_sQuery += "   FROM "+RetSqlName("SD1")+" D1, "
	_sQuery += "        "+RetSqlName("SB1")+" B1, "
	_sQuery += "        "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "
	_sQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND D1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND B1.D_E_L_E_T_ = '' "
	_sQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
	_sQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA "
	_sQuery += "    AND D1.D1_TIPO    = 'D' "
	//20190208 - TESTE INCLUINDO 069 PARA VALIDAR INFORMACOES DOS ARQUIVOS DO DMS
	//_sQuery += "    AND D1.D1_TES     = '005' "
	_sQuery += "    AND D1.D1_TES    IN ("+GETMV("DW_FB601LT")+")" //SOSYS-S้rgio Sim๕es 11/07/24
	
	_sQuery += "    AND D1.D1_COD     = B1.B1_COD "
	_sQuery += "    AND D1.D1_LOCAL   = '01' "
	_sQuery += "    AND A1.A1_VEND = '"+(cAliasTmp1)->a3_cod+"' "
	If mv_par08 == 1
		_sQuery += "    AND D1.D1_DATORI BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"'"
	Else
		_sQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"'"
	Endif
	_sQuery += " GROUP BY A1.A1_VEND, "
	_sQuery += "          D1.D1_GRUPO, "
	_sQuery += "          D1.D1_TES "
	_sQuery += " ORDER BY A1.A1_VEND, "
	_sQuery += "          D1.D1_GRUPO, "
	_sQuery += "          D1.D1_TES "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmpD,.f.,.f.)
	Do While !(cAliasTmpD)->(Eof())
	
	DbSelectArea(cAliasTrb)
	If (cAliasTrb)->(DbSeek((cAliasTmp1)->a3_cod))
	reclock(cAliasTrb,.F.)
	Else
	reclock(cAliasTrb,.T.)
	(cAliasTrb)->TRB_CODROT := (cAliasTmp1)->a3_cod
	EndIf
	
	(cAliasTrb)->TRB_VLRDEV += (cAliasTmpD)->vlrdev
	(cAliasTrb)->TRB_LTRDEV += (cAliasTmpD)->ltrdev
	
	(cAliasTrb)->(MsUnlock())
	
	(cAliasTmpD)->(DbSkip())
	EndDo
	(cAliasTmpD)->(DbCloseArea())
	
	// INCLUI OS POTENCIAIS DOS CLIENTES E SEUS TOTAIS_______________________________________________________
	cAliasTmp4 := GetNextAlias()
	_sQuery := ""	
	_sQuery += " SELECT SA3.A3_COD, "
	//_sQuery += "        (CASE WHEN SA1.A1_KPOTEN1 = '' THEN SA1.A1_KPOTEN2 ELSE SA1.A1_KPOTEN1 END) AS POTENCIAL, "
	//_sQuery += "        COUNT(CASE WHEN SA1.A1_KPOTEN1 = '' THEN SA1.A1_KPOTEN2 ELSE SA1.A1_KPOTEN1 END) AS NRCLI "
	_sQuery += "        (SA1.A1_KNVPOTE) AS POTENCIAL, "
	_sQuery += "        COUNT(SA1.A1_KNVPOTE) AS NRCLI "
	_sQuery += "   FROM "+RetSQLName("SA1")+" SA1, "
	_sQuery += "        "+RetSQLName("SA3")+" SA3  "
	_sQuery += "  WHERE SA1.A1_FILIAL   = '" + xfilial("SA1") + "' "
	_sQuery += "    AND SA3.A3_FILIAL   = '" + xfilial("SA3") + "' "
	_sQuery += "    AND SA1.D_E_L_E_T_  = '' "
	_sQuery += "    AND SA3.D_E_L_E_T_  = '' "
	_sQuery += "    AND SA1.A1_VEND     = SA3.A3_COD "
	_sQuery += "    AND SA1.A1_VEND     = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND (SA1.A1_POSFREG = 'S' "
	_sQuery += "    AND SA1.A1_DTCAD    <= '"+DTOS(MV_PAR04)+"' "
	_sQuery += "     OR SA1.A1_POSFREG  = 'N' "
	_sQuery += "    AND SA1.A1_DTCANC   > '"+DTOS(MV_PAR04)+"' ) "
	_sQuery += "    AND SA1.A1_MSBLQL   <> '1' "
	/*_sQuery += " GROUP BY SA3.A3_COD, "
	_sQuery += "          (CASE WHEN SA1.A1_KPOTEN1 = '' THEN SA1.A1_KPOTEN2 ELSE SA1.A1_KPOTEN1 END) "
	_sQuery += " ORDER BY SA3.A3_COD, "
	_sQuery += "          POTENCIAL "*/
	_sQuery += " GROUP BY SA3.A3_COD, "
	_sQuery += "          (SA1.A1_KNVPOTE) "
	_sQuery += " ORDER BY SA3.A3_COD, "
	_sQuery += "          SA1.A1_KNVPOTE "
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp4,.F.,.F.)
	Do While !(cAliasTmp4)->(Eof())
		
		DbSelectArea(cAliasTrb)
		If (cAliasTrb)->(DbSeek((cAliasTmp4)->a3_cod))
			reclock(cAliasTrb,.F.)
		Else
			reclock(cAliasTrb,.T.)
			(cAliasTrb)->TRB_CODROT := (cAliasTmp4)->a3_cod
		EndIf
		
		Do Case
			Case ALLTRIM((cAliasTmp4)->POTENCIAL) == "5"
				(cAliasTrb)->TRB_POTEN5  += (cAliasTmp4)->NRCLI
			Case ALLTRIM((cAliasTmp4)->POTENCIAL) == "4"
				(cAliasTrb)->TRB_POTEN4  += (cAliasTmp4)->NRCLI
			Case ALLTRIM((cAliasTmp4)->POTENCIAL) == "3"
				(cAliasTrb)->TRB_POTEN3  += (cAliasTmp4)->NRCLI
			Case ALLTRIM((cAliasTmp4)->POTENCIAL) == "2"
				(cAliasTrb)->TRB_POTEN2  += (cAliasTmp4)->NRCLI
			Case ALLTRIM((cAliasTmp4)->POTENCIAL) == "1"
				(cAliasTrb)->TRB_POTEN1  += (cAliasTmp4)->NRCLI
			/*Case ALLTRIM((cAliasTmp4)->POTENCIAL) == "CN"
				(cAliasTrb)->TRB_POTENN += (cAliasTmp4)->NRCLI
			Case ALLTRIM((cAliasTmp4)->POTENCIAL) == "VIP"
			   (cAliasTrb)->TRB_POTENV  += (cAliasTmp4)->NRCLI*/
		EndCase
		(cAliasTrb)->TRB_POTTOT := (cAliasTrb)->TRB_POTEN5 +;
									(cAliasTrb)->TRB_POTEN4 +;
									(cAliasTrb)->TRB_POTEN3 +;
									(cAliasTrb)->TRB_POTEN2 +;
									(cAliasTrb)->TRB_POTEN1 /* +;
									(cAliasTrb)->TRB_POTENN +;
									(cAliasTrb)->TRB_POTENV*/
		
		(cAliasTrb)->(MsUnlock())
		
		(cAliasTmp4)->(dbskip())
		
	EndDo
	(cAliasTmp4)->(DbCloseArea())
	
	
	// INCLUI O NUMERO DE CLIENTES ABERTOS NO PERIODO INFORMADO______________________________________________
	cAliasTmpB := GetNextAlias()
	_sQuery    := ""
	_sQuery += " SELECT A1.A1_VEND, "
	_sQuery += "        COUNT(A1.A1_COD) AS ABERTO "
	_sQuery += "   FROM "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE A1.A1_FILIAL  = '" + xfilial("SA1") + "' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.A1_VEND = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND A1.A1_DTCAD BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"'"
	_sQuery += "    AND A1.A1_DTCANC  = '' "
	_sQuery += " GROUP BY A1.A1_VEND "
	_sQuery += " ORDER BY A1.A1_VEND "	
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmpB,.F.,.F.)
	Do While !(cAliasTmpB)->(Eof())
	
	   DbSelectArea(cAliasTrb)
	   If (cAliasTrb)->(dbseek((cAliasTmpB)->a1_vend))
	      RECLOCK(cAliasTrb,.F.)
	   Else
	      RECLOCK(cAliasTrb,.T.)
	      (cAliasTrb)->TRB_CODROT := (cAliasTmpB)->a1_vend
	   EndIf
	   
	   (cAliasTrb)->TRB_ABERTO := (cAliasTmpB)->aberto
	
	   (cAliasTrb)->(MsUnlock())
	
	   (cAliasTmpB)->(DbSkip())
	EndDo
	(cAliasTmpB)->(DbCloseArea())
	
	// INCLUI O NUMERO DE CLIENTES FECHADOS NO PERIODO INFORMADO______________________________________________
	cAliasTmpC := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT A1.A1_VEND, "
	_sQuery += "        COUNT(A1.A1_COD) AS FECHADO "
	_sQuery += "   FROM "+RetSqlName("SA1")+" A1  "
	_sQuery += "  WHERE A1.A1_FILIAL  = '" + xfilial("SA1") + "' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.A1_VEND    = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND A1.A1_DTCANC  BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"'"
	_sQuery += " GROUP BY A1.A1_VEND "
	_sQuery += " ORDER BY A1.A1_VEND "
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmpC,.F.,.F.)
	Do While !(cAliasTmpC)->(Eof())
	
	   DbSelectArea(cAliasTrb)
	   If (cAliasTrb)->(DbSeek((cAliasTmpC)->a1_vend))
	      reclock(cAliasTrb,.F.)
	   Else
	      reclock(cAliasTrb,.T.)
	      (cAliasTrb)->TRB_CODROT := (cAliasTmpC)->a1_vend
	   Endif
	
	   (cAliasTrb)->TRB_FECHAD := (cAliasTmpC)->fechado
	
	   (cAliasTrb)->(MsUnlock())
	
	   (cAliasTmpC)->(DbSkip())
	EndDo
	(cAliasTmpC)->(DbCloseArea())
	
	// INCLUI OS TITULOS EM ABERTO DO VENDEDOR _______________________________________________________________
	cAliasTmpD := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT SA1.A1_VEND, "
	_sQuery += "        COUNT(SE1.E1_NUM) AS TITULOS, "
	_sQuery += "        SUM(SE1.E1_SALDO) AS VALOR "
	_sQuery += "   FROM "+RetSqlName("SA1")+" SA1, "
	_sQuery += "        "+RetSqlName("SE1")+" SE1 "
	_sQuery += "  WHERE SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
	_sQuery += "    AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "    AND SA1.A1_VEND    = '"+(cAliasTmp1)->a3_cod+"' "
	_sQuery += "    AND SE1.D_E_L_E_T_ = '' 
	_sQuery += "    AND SE1.E1_FILIAL  = '"+xfilial("SE1")+"' "
	_sQuery += "    AND SE1.E1_CLIENTE = SA1.A1_COD "
	_sQuery += "    AND SE1.E1_LOJA    = SA1.A1_LOJA "
	_sQuery += "    AND SE1.E1_SALDO   > 0 "
	_sQuery += "    AND SE1.E1_VENCTO  < '"+DTOS(MV_PAR04)+"'
	_sQuery += "    AND SE1.E1_TIPO    IN ('NF ','CH ') "
	_sQuery += " GROUP BY SA1.A1_VEND "
	_sQuery += " ORDER BY SA1.A1_VEND "	
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmpD,.F.,.F.)	
	Do While !(cAliasTmpD)->(Eof())
	
	   DbSelectArea(cAliasTrb)
	   If (cAliasTrb)->(DbSeek((cAliasTmpD)->a1_vend))
	      reclock(cAliasTrb,.F.)
	   Else
	      reclock(cAliasTrb,.T.)
	      (cAliasTrb)->TRB_CODROT := (cAliasTmpD)->a1_vend
	   Endif
	
	   (cAliasTrb)->TRB_TITDEV := (cAliasTmpD)->TITULOS
	   (cAliasTrb)->TRB_VALTIT := (cAliasTmpD)->VALOR
	
	   (cAliasTrb)->(MsUnlock())
	
	   (cAliasTmpD)->(DbSkip())
	EndDo
	(cAliasTmpD)->(DbCloseArea())
	
	(cAliasTmp1)->(DbSkip())
	
EndDo
(cAliasTmp1)->(DbCloseArea())

//--------------------------------------------------------
// REALIZA O CALCULO DAS VARIACOES NO ARQUIVO TEMPORARIO
// NAO TIRAR ESTE CODIGO DESTE LOCAL POIS OS NUMEROS
// SERAO ALTERADOS
//--------------------------------------------------------
DbSelectArea(cAliasTrb)
(cAliasTrb)->(DbGoTop())
Do While !(cAliasTrb)->(EOF())
	
	If _cCodVend != (cAliasTrb)->TRB_CODROT
		RecLock(cAliasTrb,.F.)
		_cCodVend := (cAliasTrb)->TRB_CODROT
	EndIf
	
	(cAliasTrb)->TRB_VAR001 := ( (cAliasTrb)->TRB_REA001 / (cAliasTrb)->TRB_OBJ001 ) * 100 //VARIACAO DO  GRUPO  0001
	(cAliasTrb)->TRB_VAR002 := ( (cAliasTrb)->TRB_REA002 / (cAliasTrb)->TRB_OBJ002 ) * 100 //VARIACAO DOS GRUPOS 0002+0006
	(cAliasTrb)->TRB_VAR003 := ( (cAliasTrb)->TRB_REA003 / (cAliasTrb)->TRB_OBJ003 ) * 100 //VARIACAO DOS GRUPOS 0003+0004
	(cAliasTrb)->TRB_VAR006 := ( (cAliasTrb)->TRB_REA006 / (cAliasTrb)->TRB_OBJ006 ) * 100 //VARIACAO DOS GRUPOS 0005+0007
	(cAliasTrb)->TRB_VARTOT := ( (cAliasTrb)->TRB_REATOT / (cAliasTrb)->TRB_OBJTOT ) * 100 //TOTAL DAS VARIACOES
	
	//CALCULO DAS TENDENCIAS
	(cAliasTrb)->TRB_TEN001 := ( (cAliasTrb)->TRB_REA001 / nDiaAtu ) * nTotDias //TENDENCIA DO GRUPO 001
	(cAliasTrb)->TRB_TEN002 := ( (cAliasTrb)->TRB_REA002 / nDiaAtu ) * nTotDias //TENDENCIA DOS GRUPOS 0002+0006
	(cAliasTrb)->TRB_TEN003 := ( (cAliasTrb)->TRB_REA003 / nDiaAtu ) * nTotDias //TENDENCIA DOS GRUPOS 0003+0004
	(cAliasTrb)->TRB_TEN006 := ( (cAliasTrb)->TRB_REA006 / nDiaAtu ) * nTotDias //TENDENCIA DOS GRUPOS 0005+0007
	(cAliasTrb)->TRB_TENTOT := ( (cAliasTrb)->TRB_REATOT / nDiaAtu ) * nTotDias //TOTAL DAS TENDENCIAS
	
	//CALCULO FATURAMENTO POR CLIENTE
	(cAliasTrb)->TRB_FATCLI := ((cAliasTrb)->TRB_REATOT / (cAliasTrb)->TRB_POTTOT)
   
   //CALCULO CONSERVADORAS
   (cAliasTrb)->TRB_PECONS := ((cAliasTrb)->TRB_NRCONS / (cAliasTrb)->TRB_POTTOT )
	(cAliasTrb)->TRB_FTCONS := ((cAliasTrb)->TRB_REATOT / (cAliasTrb)->TRB_NRCONS )
      	
	//CALCULO CLIENTES SEM COMPRA
	(cAliasTrb)->TRB_PESCOM := (((cAliasTrb)->TRB_CLSCOM / (cAliasTrb)->TRB_POTTOT ) * 100)
	
	//CALCULO PERCENTUAL DE DEVOLUCOES
	If mv_par06 == 1
	   (cAliasTrb)->TRB_PERDEV := ( (cAliasTrb)->TRB_LTRDEV / (cAliasTrb)->TRB_REATOT ) * 100
	Else
	   (cAliasTrb)->TRB_PERDEV := ( (cAliasTrb)->TRB_VLRDEV / (cAliasTrb)->TRB_REATOT ) * 100
	EndIf
	
	//CALCULO DO PERCENTUAL DE INDENIZACOES
	(cAliasTrb)->TRB_PERIND := ( (cAliasTrb)->TRB_VLRIND / (cAliasTrb)->TRB_VLRTOT ) * 100
	
	MsUnlock(cAliasTrb)
	
	(cAliasTrb)->(DbSkip())
EndDo

// ------------------------------------------------------------------------------------------------
// inicio da impressao
// ------------------------------------------------------------------------------------------------
//                   1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2
//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
cabec1 := "ROTA [                 O B J E T I V O   LITROS              ] [                R E A L I Z A D O   LITROS             ] [            V A R I A C A O %             ] [                 T E N D E N C I A %                  ]"
cabec2 := "     [  IMPULSE  TAKE-HOME SCOOP+SECA  MTPK+KARO       TOTAL ] [  IMPULSE  TAKE-HOME SCOOP+SECA    MTPK+KA       TOTAL ] [IMPULSE TAKEHOME SCO+SEC MTPK+KA    TOTAL ] [  IMPULSE  TAKE-HOME  SCOO+SECA  MTPK+KARO       TOTAL]"

_Vez:=1
tot_obj001 := 0
tot_obj002 := 0
tot_obj003 := 0
tot_obj006 := 0
tot_objtot := 0
tot_rea001 := 0
tot_rea002 := 0
tot_rea003 := 0
tot_rea006 := 0
tot_reatot := 0
tot_vlrtot := 0
tot_var001 := 0
tot_var002 := 0
tot_var003 := 0
tot_var006 := 0
tot_vartot := 0
tot_ten001 := 0
tot_ten002 := 0
tot_ten003 := 0
tot_ten006 := 0
tot_tentot := 0
//tot_nrcons := 0

DbSelectArea(cAliasTrb)
(cAliasTrb)->(dbgotop())

if(!lWork)
SETREGUA(LASTREC())
endIf

DbSelectArea(cAliasTrb)
(cAliasTrb)->(DbGoTop())
Do While !(cAliasTrb)->(eof())
	
	if(!lWork)
	INCREGUA()
	endIf
	
	If li>70
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	EndIf
	
	If _Vez == 1
		@ li, 000 PSAY "Periodo de " + dtoc(mv_par03) + " ate " + dtoc(mv_par04)
      li+=1 
      //_Vez := 1
		_Vez := 2
	EndIf
	
	//CODIGO DA ROTA
	@ li, 000 PSAY (cAliasTrb)->TRB_CODROT     PICTURE "@!"
	
	//QUADRO -> OBJETIVOS/METAS
	@ li, 005 PSAY (cAliasTrb)->TRB_OBJ001     PICTURE "@E 99,999,999" //10 posicoes
	@ li, 016 PSAY (cAliasTrb)->TRB_OBJ002     PICTURE "@E 99,999,999"
	@ li, 027 PSAY (cAliasTrb)->TRB_OBJ003     PICTURE "@E 99,999,999"
	@ li, 038 PSAY (cAliasTrb)->TRB_OBJ006     PICTURE "@E 99,999,999"
	@ li, 050 PSAY (cAliasTrb)->TRB_OBJTOT     PICTURE "@E 99,999,999"
	
	//QUADRO -> REALIZADO
	@ li, 063 PSAY (cAliasTrb)->TRB_REA001     PICTURE "@E 99,999,999"
	@ li, 074 PSAY (cAliasTrb)->TRB_REA002     PICTURE "@E 99,999,999"
	@ li, 085 PSAY (cAliasTrb)->TRB_REA003     PICTURE "@E 99,999,999"
	@ li, 096 PSAY (cAliasTrb)->TRB_REA006     PICTURE "@E 99,999,999"
	@ li, 108 PSAY (cAliasTrb)->TRB_REATOT     PICTURE "@E 99,999,999"
	
	//QUADRO -> VARIACAO
	@ li, 122 PSAY (cAliasTrb)->TRB_VAR001     PICTURE "@E 9999.99" //7 posicoes
	@ li, 130 PSAY (cAliasTrb)->TRB_VAR002     PICTURE "@E 9999.99"
	@ li, 139 PSAY (cAliasTrb)->TRB_VAR003     PICTURE "@E 9999.99"
	@ li, 147 PSAY (cAliasTrb)->TRB_VAR006     PICTURE "@E 9999.99"
	@ li, 156 PSAY (cAliasTrb)->TRB_VARTOT     PICTURE "@E 9999.99"
	
	//QUADRO -> TENDENCIA
	@ li, 166 PSAY (cAliasTrb)->TRB_TEN001     PICTURE "@E 99,999,999"
	@ li, 177 PSAY (cAliasTrb)->TRB_TEN002     PICTURE "@E 99,999,999"
	@ li, 188 PSAY (cAliasTrb)->TRB_TEN003     PICTURE "@E 99,999,999"
	@ li, 199 PSAY (cAliasTrb)->TRB_TEN006     PICTURE "@E 99,999,999"
	@ li, 211 PSAY (cAliasTrb)->TRB_TENTOT     PICTURE "@E 99,999,999"
	
	// totais objetivos
	tot_obj001 += (cAliasTrb)->TRB_OBJ001
	tot_obj002 += (cAliasTrb)->TRB_OBJ002
	tot_obj003 += (cAliasTrb)->TRB_OBJ003
	tot_obj006 += (cAliasTrb)->TRB_OBJ006
	tot_objtot += (cAliasTrb)->TRB_OBJTOT
	
	// totais realizados
	tot_rea001 += (cAliasTrb)->TRB_REA001
	tot_rea002 += (cAliasTrb)->TRB_REA002
	tot_rea003 += (cAliasTrb)->TRB_REA003
	tot_rea006 += (cAliasTrb)->TRB_REA006
	tot_reatot += (cAliasTrb)->TRB_REATOT
	tot_vlrtot += (cAliasTrb)->TRB_VLRTOT
	
	//totais das variacoes
	tot_var001 += (cAliasTrb)->TRB_VAR001
	tot_var002 += (cAliasTrb)->TRB_VAR002
	tot_var003 += (cAliasTrb)->TRB_VAR003
	tot_var006 += (cAliasTrb)->TRB_VAR006
	tot_vartot += (cAliasTrb)->TRB_VARTOT
	
	//totais das estimativas
	tot_ten001 += (cAliasTrb)->TRB_TEN001
	tot_ten002 += (cAliasTrb)->TRB_TEN002
	tot_ten003 += (cAliasTrb)->TRB_TEN003
	tot_ten006 += (cAliasTrb)->TRB_TEN006
	tot_tentot += (cAliasTrb)->TRB_TENTOT
	
	li++
	
	(cAliasTrb)->(DbSkip())
	
EndDo

li+=1
@ li, 000 PSAY "TOT"

//totais dos objetivos
@ li, 005 PSAY TOT_OBJ001  PICTURE "@E 99,999,999"
@ li, 016 PSAY TOT_OBJ002  PICTURE "@E 99,999,999"
@ li, 027 PSAY TOT_OBJ003  PICTURE "@E 99,999,999"
@ li, 038 PSAY TOT_OBJ006  PICTURE "@E 99,999,999"
@ li, 050 PSAY TOT_OBJTOT  PICTURE "@E 99,999,999"

//totais realizados
@ li, 063 PSAY TOT_REA001  PICTURE "@E 99,999,999"
@ li, 074 PSAY TOT_REA002  PICTURE "@E 99,999,999"
@ li, 085 PSAY TOT_REA003  PICTURE "@E 99,999,999"
@ li, 096 PSAY TOT_REA006  PICTURE "@E 99,999,999"
@ li, 108 PSAY TOT_REATOT  PICTURE "@E 99,999,999"

//totais percentuais de variacao litros
@ li, 121 PSAY ((TOT_REA001/TOT_OBJ001)*100) PICTURE "@E 9,999.99"
@ li, 129 PSAY ((TOT_REA002/TOT_OBJ002)*100) PICTURE "@E 9,999.99"
@ li, 138 PSAY ((TOT_REA003/TOT_OBJ003)*100) PICTURE "@E 9,999.99"
@ li, 146 PSAY ((TOT_REA006/TOT_OBJ006)*100) PICTURE "@E 9,999.99"
@ li, 155 PSAY ((TOT_REATOT/TOT_OBJTOT)*100) PICTURE "@E 9,999.99"

//totais das estimativas
@ li, 166 PSAY TOT_TEN001 PICTURE "@E 99,999,999"
@ li, 177 PSAY TOT_TEN002 PICTURE "@E 99,999,999"
@ li, 188 PSAY TOT_TEN003 PICTURE "@E 99,999,999"
@ li, 199 PSAY TOT_TEN006 PICTURE "@E 99,999,999"
@ li, 211 PSAY TOT_TENTOT PICTURE "@E 99,999,999"

li+=1
@ li, 000 PSAY "______________________________________________________________________________________________________________________________________________________________________________________________________________________________"
li++
//                       1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2
//              0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
@ li, 000 PSAY "ROTA [ VISAO GERENCIAL  POTENCIAL CLIENTES ] [ CLIENTES CLIENTES ] [ FATURAMENTO  CONSERV.   MED.   FATURAMENTO   N.CLIENTES   ( % ) ] [ TITULOS           VALOR ] [  DEVOLUCOES      ( % ) ] [ INDENIZACOES       ( % ) ]    "
li++
//                       1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2
//              0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
If mv_par06 == 1
   //@ li, 000 PSAY "     [   A    B    C    D   CN  VIP  TOTAL ] [  ABERTOS FECHADOS ] [ POR CLIENTE                    POR CONSERV.  S/ COMPRAR         ] [  ATRASO                 ] [      LITROS            ] [                          ]    "
   @ li, 000 PSAY "     [   1    2    3    4    5       TOTAL ] [  ABERTOS FECHADOS ] [ POR CLIENTE                    POR CONSERV.  S/ COMPRAR         ] [  ATRASO                 ] [      LITROS            ] [                          ]    "
Else
   //@ li, 000 PSAY "     [   A    B    C    D   CN  VIP  TOTAL ] [  ABERTOS FECHADOS ] [ POR CLIENTE                    POR CONSERV.  S/ COMPRAR         ] [  ATRASO                 ] [       VALOR            ] [                          ]    "
   @ li, 000 PSAY "     [   1    2    3    4    5       TOTAL ] [  ABERTOS FECHADOS ] [ POR CLIENTE                    POR CONSERV.  S/ COMPRAR         ] [  ATRASO                 ] [       VALOR            ] [                          ]    "
EndIf
li++
@ li, 000 PSAY "______________________________________________________________________________________________________________________________________________________________________________________________________________________________"
li++

tot_poten1  := 0
tot_poten2  := 0
tot_poten3  := 0
tot_poten4  := 0
tot_poten5  := 0
tot_potenv  := 0
tot_pottot  := 0
tot_nrcons  := 0
tot_ftcons  := 0
tot_clscom  := 0
tot_titdev  := 0
tot_valtit  := 0
tot_vlrdev  := 0
tot_nrpedi  := 0
tot_nrvisi  := 0
tot_aberto  := 0
tot_fechad  := 0
tot_fclien  := 0
tot_totave  := 0
tot_vlrdev  := 0
tot_perdev  := 0
tot_ltrdev  := 0
tot_vlrind  := 0

nCont  := 0
_nTM01 := 0
_nTM02 := 0
_Vez   := 1

//u_ShowTrb(cAliasTrb)

DbSelectArea(cAliasTrb)
(cAliasTrb)->(DbGoTop())

if(!lWork)
SetRegua(LASTREC())
endif

DbSelectArea(cAliasTrb)
(cAliasTrb)->(DbGoTop())
Do While ! (cAliasTrb)->(EOF())
	
	if(!lWork)
	INCREGUA("Impressao parte 2...")	
	endIf
	
	@ li, 000 PSAY (cAliasTrb)->TRB_CODROT  PICTURE "@!"
	
	//QUADRO -> CLASSIFICACAO DE POTENCIAIS
	@ li, 006 PSAY (cAliasTrb)->TRB_POTEN1     PICTURE "@E 9999"
	@ li, 011 PSAY (cAliasTrb)->TRB_POTEN2     PICTURE "@E 9999"
	@ li, 016 PSAY (cAliasTrb)->TRB_POTEN3     PICTURE "@E 9999"
	@ li, 021 PSAY (cAliasTrb)->TRB_POTEN4     PICTURE "@E 9999"
	@ li, 026 PSAY (cAliasTrb)->TRB_POTEN5     PICTURE "@E 9999"
	//@ li, 026 PSAY (cAliasTrb)->TRB_POTENN     PICTURE "@E 9999"
	//@ li, 031 PSAY (cAliasTrb)->TRB_POTENV     PICTURE "@E 9999"
	@ li, 038 PSAY (cAliasTrb)->TRB_POTTOT     PICTURE "@E 9999"
	
	//TOTAIS DOS POTENCIAIS
	tot_poten1  += (cAliasTrb)->TRB_POTEN1
	tot_poten2  += (cAliasTrb)->TRB_POTEN2
	tot_poten3  += (cAliasTrb)->TRB_POTEN3
	tot_poten4  += (cAliasTrb)->TRB_POTEN4
	tot_poten5  += (cAliasTrb)->TRB_POTEN5
	//tot_potenn  += (cAliasTrb)->TRB_POTENN
	//tot_potenv  += (cAliasTrb)->TRB_POTENV
	tot_pottot  += (cAliasTrb)->TRB_POTTOT
	
	//QUADRO -> TOTAL DE CLIENTES ABERTOS E FECHADOS
	@ li, 049 PSAY (cAliasTrb)->TRB_ABERTO  PICTURE "@E 999999"
	@ li, 058 PSAY (cAliasTrb)->TRB_FECHAD  PICTURE "@E 999999"
	
	//TOTAIS DE CLIENTES ABERTOS E FECHADOS
	tot_aberto += (cAliasTrb)->TRB_ABERTO
	tot_fechad += (cAliasTrb)->TRB_FECHAD
	
	//QUADRO FATURAMENTO POR CLIENTE
	@ li, 071 PSAY (cAliasTrb)->TRB_FATCLI PICTURE "@E 99,999.99"
	
	//TOTAL DE FATURAMENTO POR CLIENTE
	tot_fclien += (cAliasTrb)->TRB_FATCLI
	
	//QUADRO DE CONSERVADORAS
	@ li, 083 PSAY (cAliasTrb)->TRB_NRCONS  PICTURE "@E 9999999"      //TOTAL DE CONSERVADORAS
	@ li, 091 PSAY (cAliasTrb)->TRB_PECONS  PICTURE "@E 999.99"       //PERCENTUAL DE CONSERVADORAS POR CLIENTE
   @ li, 100 PSAY (cAliasTrb)->TRB_FTCONS  PICTURE "@E 9,999,999.99" //FATURAMENTO POR CONSERVADORA
	@ li, 118 PSAY (cAliasTrb)->TRB_CLSCOM  PICTURE "@E 999999"       //CLIENTES SEM COMPRA
   @ li, 126 PSAY (cAliasTrb)->TRB_PESCOM  PICTURE "@E 999.99"       //PERCENTUAL DE CLIENTES SEM COMPRA
   	
	//TOTAL DE CONSERVADORAS
	tot_nrcons += (cAliasTrb)->TRB_NRCONS
	tot_ftcons += (cAliasTrb)->TRB_FTCONS
	tot_clscom += (cAliasTrb)->TRB_CLSCOM
		
	//QUADRO DE TITULOS
	@ li, 137 PSAY (cAliasTrb)->TRB_TITDEV  PICTURE "@E 9999999"        //TOTAL DE TITULOS EM ATRASO
	@ li, 146 PSAY (cAliasTrb)->TRB_VALTIT  PICTURE "@E 999,999,999.99" //VALOR TOTAL DOS TITULOS EM ATRASO
	
	//TOTAL DOS TITULOS
	tot_titdev += (cAliasTrb)->TRB_TITDEV
	tot_valtit += (cAliasTrb)->TRB_VALTIT
	
	//QUADRO DE DEVOLUCOES
	If mv_par06 == 1
	   @ li, 164 PSAY (cAliasTrb)->TRB_LTRDEV  PICTURE "@E 9,999,999.99"
	Else
	   @ li, 164 PSAY (cAliasTrb)->TRB_VLRDEV  PICTURE "@E 9,999,999.99"
	EndIf
	@ li, 180 PSAY (cAliasTrb)->TRB_PERDEV  PICTURE "@E 9,999.99"
	
	//TOTAL DE DEVOLUCOES
	If mv_par06 == 1
	   tot_ltrdev += (cAliasTrb)->TRB_LTRDEV
	Else
	   tot_vlrdev += (cAliasTrb)->TRB_VLRDEV
	EndIf
	tot_perdev += (cAliasTrb)->TRB_PERDEV
	
	//QUADRO DE INDENIZACOES
	@ li, 192 PSAY (cAliasTrb)->TRB_VLRIND  picture "@E 9,999,999.99"
	@ li, 209 PSAY (cAliasTrb)->TRB_PERIND  picture "@E 999.99"
	
	//TOTAL DE INDENIZACOES
	tot_vlrind += (cAliasTrb)->TRB_VLRIND
	
	tot_totave++
	nCont++
	li++
	
	(cAliasTrb)->(DbSkip())
	
EndDo
li++

@ li, 000 PSAY "TOT"

//IMPRESSAO DOS TOTAIS DOS POTENCIAIS DE CLIENTES
@ li, 006 PSAY TOT_POTEN1   PICTURE "@E 9999"
@ li, 011 PSAY TOT_POTEN2   PICTURE "@E 9999"
@ li, 016 PSAY TOT_POTEN3   PICTURE "@E 9999"
@ li, 021 PSAY TOT_POTEN4   PICTURE "@E 9999"
@ li, 026 PSAY TOT_POTEN5   PICTURE "@E 9999"
//@ li, 031 PSAY TOT_POTENV   PICTURE "@E 9999"
//@ li, 038 PSAY TOT_POTTOT   PICTURE "@E 9999"

//IMPRESSAO DOS TOTAIS DE CLIENTES FECHADOS E ABERTOS
@ li, 049 PSAY TOT_ABERTO   PICTURE "@E 999999"
@ li, 058 PSAY TOT_FECHAD   PICTURE "@E 999999"

//IMPRESSAO DOS TOTAIS DE FATURAMENTO POR CLIENTE
@ li, 071 PSAY (TOT_FCLIEN/TOT_TOTAVE)          PICTURE "@E 99,999.99"

//IMPRESSAO DOS TOTAIS DE CONSERVADORAS
@ li, 083 PSAY TOT_NRCONS                       PICTURE "@E 9999999"
@ li, 091 PSAY (TOT_NRCONS/TOT_POTTOT)          PICTURE "@E 999.99"
@ li, 100 PSAY (TOT_FTCONS/nCont)               PICTURE "@E 9,999,999.99"
@ li, 118 PSAY TOT_CLSCOM                       PICTURE "@E 999999"
@ li, 126 PSAY ((TOT_CLSCOM/TOT_POTTOT)*100)    PICTURE "@E 999.99"

//IMPRESSAO DOS TOTAIS DE TITULOS
@ li, 137 PSAY TOT_TITDEV                       PICTURE "@E 9999999"
@ li, 146 PSAY TOT_VALTIT                       PICTURE "@E 999,999,999.99"

//IMPRESSAO DOS TOTAIS DE DEVOLUCAO
If mv_par06 == 1
	@ li, 164 PSAY TOT_LTRDEV                    PICTURE "@E 9,999,999.99"
	@ li, 180 PSAY ((TOT_LTRDEV/TOT_REATOT)*100) PICTURE "@E 9,999.99"
Else
   @ li, 164 PSAY TOT_VLRDEV                    PICTURE "@E 9,999,999.99"
   @ li, 180 PSAY ((TOT_VLRDEV/TOT_REATOT)*100) PICTURE "@E 9,999.99"
EndIf

//IMPRESSAO DOS TOTAIS DE INDENIZACOES
@ li, 192 PSAY TOT_VLRIND                       PICTURE "@E 9,999,999.99"
@ li, 209 PSAY ((TOT_VLRIND/TOT_VLRTOT)*100)    PICTURE "@E 999.99"

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

Set Device To Screen

Set Printer To

If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_GEREN  บAutor  ณMicrosiga           บ Data ณ  07/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria Perguntas no SX1                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
/*Static Function _ValidPerg()

local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3  GRPSXG
AADD(_aRegs,{cPerg,"01","Vendedor De                     ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",            "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "SA3", ""})
AADD(_aRegs,{cPerg,"02","Vendedor Ate                    ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",   "mv_par02", "",            "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "SA3", ""})
AADD(_aRegs,{cPerg,"03","Periodo De                      ?", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",   "mv_par03", "",            "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg,"04","Periodo Ate                     ?", "",    "",    "mv_ch4", "D", 08, 0,  0,     "G", "",   "mv_par04", "",            "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg,"05","Nao Compra (N) Dias             ?", "",    "",    "mv_ch5", "N", 03, 0,  0,     "G", "",   "mv_par05", "",            "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg,"06","Litros/Reais                    ?", "",    "",    "mv_ch6", "N", 01, 0,  0,     "C", "",   "mv_par06", "Litros",      "",           "",           "",   "",   "Reais",       "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg,"07","Campo TES                       ?", "",    "",    "mv_ch7", "N", 01, 0,  1,     "C", "",   "mv_par07", "Calc Fat Lit",  "",           "",           "",   "",   "Gera Dupl.",       "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg,"08","Dt. Devolu็ใo                   ?", "",    "",    "mv_ch8", "N", 01, 0,  1,     "C", "",   "mv_par08", "Dt.Origem",  "",           "",           "",   "",   "Dt. Digita็ใo",       "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})

DbSelectArea ("SX1")
DbSetOrder (1)
For _i:=1 To Len(_aRegs)
	If ! DbSeek(cPerg+_aRegs[_i,2])
		RecLock("SX1",.T.)
	Else
		RecLock("SX1",.F.)
	EndIf
	For _j:=1 To FCount()
		// Campos CNT nao sao gravados para preservar conteudo anterior
		If _j <= Len (_aRegs [_i]) .and. left(fieldname(_j),6) != "X1_CNT" .and. fieldname(_j) != "X1_PRESEL"
			FieldPut(_j, _aRegs [_i, _j])
		Endif
	Next _j
	MsUnlock("SX1")
Next _i

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek(cPerg,.T.)
Do While !eof() .and. x1_grupo == cPerg
	If ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		Reclock ("SX1", .F.)
		DbDelete()
		Msunlock("SX1")
	EndIf
	DbSkip()
EndDo

RestArea(_aArea)

Return*/

