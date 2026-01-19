#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออออปฑฑ
ฑฑบPrograma  ณML_FS2    บ Autor ณ Jose Vergani       บ Data ณ  19/02/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออออนฑฑ
ฑฑบDescricao ณ CRIA OS REGISTROS NAS TABELAS DA BASE INSTALADA DO MODULO   บฑฑ
ฑฑบ          ณ FIELD SERVICE DO SISTEMA PARA A IMPLANTACAO DO SISTEMA      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo para Empresa Diwibom                              บฑฑ
ฑฑศออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบRotina    ณ TECA040(cRotina,xAutoCab,xAutoItens,nOpcAuto)               บฑฑ
ฑฑฬออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function ML_FS2()

Local cCadastro := "Criacao de Produtos - Field Service (FASE 2)"
Local aSays     := {}
Local aButtons  := {}
Local nOpca     := 0
Local lPerg     := .F.

AADD(aSays,"   Este programa tem como objetivo criar registros no cadastro da    ")
AADD(aSays,"   base instalada do modulo field service. Este programa serแ utili- ")
AADD(aSays,"   zado somente uma vez para este fim. FASE 2 - MODULO FIELD SERVICE ")

AADD(aButtons, { 1,.T.,{|| nOpca :=  1, If( nOpca == 1, FechaBatch(), Nil ) }})
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa( { |lEnd| Continua() } )
Endif

Return

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ    Funcao de Processamento     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Static Function Continua()             

Local _aArea    := GetArea()
Local _aAutoAA3 := {}
Local _aAutoAA4 := {}
Local _sQuery   := ""
Local cTmpAlias := ""
Local lRegrava  := .F.
Private cString := ""

cTmpALias := GetNextAlias()
_sQuery   := ""
_sQuery   += " SELECT ST9.T9_CODBEM, "
_sQuery   += "        ST9.T9_NOME, "
_sQuery   += "        ST9.T9_CLIENTE, "
_sQuery   += "        ST9.T9_LOJACLI, "
_sQuery   += "        ST9.T9_STSKIBN, "
_sQuery   += "        ST9.T9_SERIE, "
_sQuery   += "        ST9.T9_FABRICA, "
_sQuery   += "        ST9.T9_NOTA, "
_sQuery   += "        ST9.T9_DTINSTA, "
_sQuery   += "        ST9.T9_DTCOMPR, "
_sQuery   += "        ST9.T9_CODESTO, "
_sQuery   += "        ST9.T9_NFENTR, "
_sQuery   += "        ST7.T7_NOME "
_sQuery   += "   FROM "+RetSqlName("ST9")+" ST9, "
_sQuery   += "        "+RetSqlName("ST7")+" ST7 "
_sQuery   += "  WHERE ST7.T7_FABRICA = ST9.T9_FABRICA "
_sQuery   += "    AND ST9.T9_STSKIBN <> '06' "
_sQuery   += "    AND ST9.T9_GRUPO   = '01' "  //SO CONSERVADORAS - POR ENQUANTO
_sQuery   += "    AND ST7.T7_FILIAL  = '"+xFilial("ST7")+"' "
_sQuery   += "    AND ST9.T9_FILIAL  = '"+xFilial("ST9")+"' "
_sQuery   += "    AND ST7.D_E_L_E_T_ = '' "
_sQuery   += "    AND ST9.D_E_L_E_T_ = '' "
_sQuery   += " ORDER BY ST9.T9_CODBEM "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
TCSetField(cTmpAlias,"T9_DTINSTA","D")
TCSetField(cTmpAlias,"T9_DTCOMPR","D")
Do While !(cTmpAlias)->(EOF())
   
   IncProc("Processando conservadora... " + (cTmpAlias)->T9_CODBEM )
   
   _aTmp     := {}
   _aAutoAA3 := {}
   _aAutoAA4 := {}
   
   //CASO JA EXISTA O REGISTRO NAO FAZ NADA
   DbSelectArea("AA3")
   DbSetOrder(1)
   If !(DbSeek(xFilial("AA3")+(cTmpAlias)->T9_CLIENTE+(cTmpAlias)->T9_LOJACLI+(cTmpAlias)->T9_CODESTO+(cTmpAlias)->T9_SERIE))
   
	   If (cTmpAlias)->T9_LOJACLI == "01"
	   
		   DbSelectArea("SA1")
		   DbSetOrder(1)
		   If DbSeek(xFilial("SA1")+(cTmpAlias)->T9_CLIENTE+(cTmpAlias)->T9_LOJACLI)
		      If SA1->A1_MSBLQL == "1"
		         RecLock("SA1",.F.)
		         SA1->A1_MSBLQL := "2"
		         MsUnlock("SA1")
		         lRegrava := .T.
		      EndIf
		   Else
		      (cTmpAlias)->(DbSkip())
		      Loop
		   EndIf
		   
		   AADD(_aTmp,{"AA3_CODCLI",(cTmpAlias)->T9_CLIENTE, NIL})
		   AADD(_aTmp,{"AA3_LOJA"  ,(cTmpAlias)->T9_LOJACLI, NIL})
		   AADD(_aTmp,{"AA3_CODPRO",(cTmpAlias)->T9_CODESTO, NIL})
		   AADD(_aTmp,{"AA3_NUMSER",(cTmpAlias)->T9_SERIE  , NIL})
		   AADD(_aTmp,{"AA3_DTVEND",IIF(EMPTY((cTmpAlias)->T9_DTINSTA),CTOD("01/01/01"),(cTmpAlias)->T9_DTINSTA), NIL})
		   AADD(_aTmp,{"AA3_FORNEC",(cTmpAlias)->T9_FABRICA, NIL})
		   AADD(_aTmp,{"AA3_LOJAFO","01"                   , NIL})
		   AADD(_aTmp,{"AA3_NFAQUI",(cTmpAlias)->T9_NFENTR , NIL})
		   AADD(_aTmp,{"AA3_NFVEND",(cTmpAlias)->T9_NOTA   , NIL})
		   AADD(_aTmp,{"AA3_MODELO",(cTmpAlias)->T7_NOME   , NIL})
		   AADD(_aTmp,{"AA3_STATUS",(cTmpAlias)->T9_STSKIBN, NIL})
		   
		   _aAutoAA3 := aClone(U_OrdAuto(_aTmp))
		
		   //AADD(_aAutoAA4,{})
		   
		   lMsHelpAuto := .T.
		   lMsErroAuto := .F.
		   
		   MsExecAuto({|w,x,y,z|TECA040(w,x,y,z)},NIL,_aAutoAA3,_aAutoAA4,3)
		   
		   //MOSTRA O ERRO NA TELA
		   If lMsErroAuto
			   MostraErro()
			EndIf
			
			//BLOQUEIA O CLIENTE NOVAMENTE
			If (lRegrava)
				DbSelectArea("SA1")
			   DbSetOrder(1)
			   If DbSeek(xFilial("SA1")+(cTmpAlias)->T9_CLIENTE+(cTmpAlias)->T9_LOJACLI)
		         RecLock("SA1",.F.)
		         SA1->A1_MSBLQL := "1"
		         MsUnlock("SA1")
			   EndIf
		   EndIf
		   
	   EndIf
	   
	EndIf
	
	(cTmpAlias)->(DbSkip())
	
	lRegrava := .F.
	
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

Return