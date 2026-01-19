#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"


#DEFINE BORDERODE	1
#DEFINE BORDEROATE	2
#DEFINE VENCTODE	3
#DEFINE VENCTOATE	4
#DEFINE PREFIXODE	5
#DEFINE PREFIXOATE	6
#DEFINE TITULODE	7
#DEFINE TITULOATE	8
#DEFINE PARCELADE	9
#DEFINE PARCELAATE	10
#DEFINE BANCO		11
#DEFINE AGENCIA		12
#DEFINE CONTA		13
#DEFINE SUBCONTA	14

/*/{Protheus.doc} GRN00003
	
	Gera o boleto por menu

	@type function
    @author TOTVS
    @since 22/08/2022
    @version 1.0
/*/
User Function GRN00003()

	Local aArea 	:= GetArea()
	Local aParams	:= {}

	If Perg003(@aParams)
		ImpBol(aParams[BORDERODE], aParams[BORDEROATE], aParams[VENCTODE],; 
				aParams[VENCTOATE], aParams[PREFIXODE], aParams[PREFIXOATE],; 
				aParams[TITULODE], aParams[TITULOATE], aParams[PARCELADE],; 
				aParams[PARCELAATE], aParams[BANCO], aParams[AGENCIA], aParams[CONTA], aParams[SUBCONTA])		
				
	EndIf


	RestArea(aArea)
Return



/*/{Protheus.doc} Perg003
   Filtro

	@type function
    @author TOTVS
    @since 22/08/2022
    @version 1.0
/*/ 
Static Function Perg003(aParams)

	Local aParamBox := {}
	Local lRet      := .T.
	Local cLoadArq	:= "GRN00003_"+Alltrim(RetCodUsr())+Alltrim(cEmpAnt)

	
	AADD(aParamBox,{1,"Bordero de"		,Space(TAMSX3("E1_NUMBOR")[1])		,""	,"","","",70,.F.})
	AADD(aParamBox,{1,"Bordero até"		,Space(TAMSX3("E1_NUMBOR")[1])		,""	,"","","",70,.T.})
	AADD(aParamBox,{1,"Vencto.De"		,CtoD("//")							,"@D"	,"","","",70,.T.})
	AADD(aParamBox,{1,"Vencto.Até"		,CtoD("//")							,"@D"	,"","","",70,.T.})
	AADD(aParamBox,{1,"Prefixo de"		,Space(TAMSX3("E1_PREFIXO")[1])		,""	,"","","",70,.F.})
	AADD(aParamBox,{1,"Prefixo até"		,Space(TAMSX3("E1_PREFIXO")[1])		,""	,"","","",70,.T.})
	AADD(aParamBox,{1,"Titulo de"		,Space(TAMSX3("E1_NUM")[1])			,""	,"","","",70,.F.})
	AADD(aParamBox,{1,"Titulo até"		,Space(TAMSX3("E1_NUM")[1])			,""	,"","","",70,.T.})
	AADD(aParamBox,{1,"Parcela de"		,Space(TAMSX3("E1_PARCELA")[1])		,""	,"","","",70,.F.})
	AADD(aParamBox,{1,"Parcela até"		,Space(TAMSX3("E1_PARCELA")[1])		,""	,"","","",70,.T.})
	AADD(aParamBox,{1,"Banco"			,Space(TAMSX3("A6_COD")[1])	    	,""	,"","SA6","",70,.T.})
	AADD(aParamBox,{1,"Agencia"			,Space(TAMSX3("A6_AGENCIA")[1])	    ,""	,"","","",70,.T.})
	AADD(aParamBox,{1,"Conta"			,Space(TAMSX3("A6_NUMCON")[1])	    ,""	,"","","",70,.T.})
	AADD(aParamBox,{1,"Sub Conta"		,Space(TAMSX3("EE_SUBCTA")[1])	    ,""	,"","","",70,.T.})

	lRet := ParamBox(aParamBox, "Parâmetros", aParams, /*{||Validação}*/, /*alButtons*/, .T., /*nlPosx*/, /*nlPosy*/,, cLoadArq, .t., .t.)

Return lRet


/*/{Protheus.doc} ImpBol
	
	Imprime boleto

	@type function
    @author TOTVS
    @since 22/08/2022
    @version 1.0
/*/
Static Function ImpBol(cBordDe, cBorAte, dVencDe, dVencAte, cPrefDe, cPrefAte,; 
						cNumDe, cNumAte, cParcDe, cParcAte, cBanco, cAgenc, cConta, cSubCta)

Local aArea 	:= GetArea()
Local cArqTmp	:= GetNextAlias()
Local lImp		:= .F.

Default cBordDe		:=	"" 
Default cBorAte		:= 	"" 
Default dVencDe		:= CTOD('') 
Default dVencAte	:= CTOD('') 
Default cPrefDe		:= "" 
Default cPrefAte	:= "" 
Default cNumDe		:= "" 
Default cNumAte		:= "" 
Default cParcDe		:= "" 
Default cParcAte	:= "" 
Default cBanco		:= "" 
Default cAgenc		:= "" 
Default cConta		:= ""
Default cSubCta		:= ""


BEGINSQL ALIAS cArqTmp

SELECT E1_NUMBOR, * FROM %TABLE:SE1% SE1

INNER JOIN %TABLE:SEA% SEA
ON SEA.EA_FILIAL = SE1.E1_FILIAL
AND SEA.EA_NUMBOR = SE1.E1_NUMBOR
AND SEA.EA_PREFIXO = SE1.E1_PREFIXO
AND SEA.EA_NUM = SE1.E1_NUM
AND SEA.EA_PARCELA = SE1.E1_PARCELA
AND SEA.EA_TIPO = SE1.E1_TIPO
AND SEA.EA_PORTADO = %Exp:cBanco%
AND SEA.EA_AGEDEP = %Exp:cAgenc%
AND SEA.EA_NUMCON = %Exp:cConta%
AND SEA.%notdel%

WHERE SE1.E1_FILIAL = %xFilial:SE1%
AND SE1.E1_PREFIXO BETWEEN %Exp:cPrefDe% AND %Exp:cPrefAte%
AND SE1.E1_NUM BETWEEN %Exp:cNumDe% AND %Exp:cNumAte%
AND SE1.E1_PARCELA BETWEEN %Exp:cParcDe% AND %Exp:cParcAte%
AND SE1.E1_VENCREA BETWEEN %eXP:DTOS(dVencDe)% AND %eXP:DTOS(dVencAte)%
AND SE1.E1_NUMBOR BETWEEN %Exp:cBordDe% AND %Exp:cBorAte%
AND SE1.%notdel%

EndSql

While (cArqTmp)->(!Eof())

	lImp		:= .T.
	fwMsgRun(,{ || ;
				u_GRN00002((cArqTmp)->E1_PREFIXO, (cArqTmp)->E1_PREFIXO, (cArqTmp)->E1_NUM, (cArqTmp)->E1_NUM,; 
				(cArqTmp)->E1_PARCELA, (cArqTmp)->E1_PARCELA, (cArqTmp)->E1_TIPO, (cArqTmp)->E1_TIPO,;
				STOD((cArqTmp)->E1_EMISSAO), STOD((cArqTmp)->E1_EMISSAO), (cArqTmp)->EA_PORTADO, (cArqTmp)->EA_AGEDEP, (cArqTmp)->EA_NUMCON,; 
				cSubCta, .F., .T.);
	 }, "", 'Aguarde...')

	(cArqTmp)->(DbSkip())
EndDo

If !lImp
	Aviso("Atenção","Nenhum registro encontrado. Por gentileza, verifique os parâmetros utilizados. ",{"Ok"},2)
Endif

If Select(cArqTmp) > 0 
	(cArqTmp)->(DBCloseArea())
Endif

RestArea(aArea)
Return
