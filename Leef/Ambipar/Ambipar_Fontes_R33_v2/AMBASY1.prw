#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} AMBASY1
Copia de Compradores
@author Fabio S. Assarice	
@since 01/06/2017
@version P11.8
@return N/A
@description - Copia um cadastro de comprador (de todas as filiais) para um novo usuário.
/*/

user function AMBASY1()
	Local	cAliasSY1		:=	GetNextAlias()
	Local	cAliasSAJ		:=	GetNextAlias()
	Local	cNomeUsr		:=	""
	Local	cMailUsr		:=	"" 
	Local	cCodCompra		:=	""
	Local	nOpca			:=	0
	Local 	oNomeDe
	Local 	cNomeDe 		:= 	Space(30)
	Local 	oNomePara
	Local 	cNomePara 		:= 	Space(30)
	Local 	oSay1
	Local 	oSay2
	Local 	oUsrDe
	Local 	cUsrDe 			:= 	Space(6)
	Local 	oUsrPara
	Local 	cUsrPara 		:=	Space(6)
	Local	cTitulo			:= 	"Copia de Compradores - P/ Usuario"
	Local	oSize			:=	NIL
	Local	lGrupCom		:=	.F.
	Local	cGRCOM			:= ''
	
	Static 	oDlgCompra
	
	oSize := FwDefSize():New( .T. /*lEnchoicebar*/, /*lAdvanced*/, /*nMinima*/, /*lProporcao*/, /*lLateralmente*/ )             

	oSize:AddObject( "GETDADOS" ,  100, 100, .T., .T. ) // Totalmente dimensionavel 
	oSize:lProp 	:= .T. // Proporcional             
	oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3 
	
	oSize:Process() 	   // Dispara os calculos 
	
		
	DEFINE MSDIALOG oDlgCompra TITLE cTitulo FROM 000, 000  TO 150, 500 PIXEL  COLORS 0, 16777215 PIXEL

	@ oSize:GetDimension("GETDADOS","LININI")+3 ,oSize:GetDimension("GETDADOS","COLINI") SAY oSay1 PROMPT "Copiar de:" SIZE 025, 007 OF oDlgCompra COLORS 0, 16777215 PIXEL
	@ oSize:GetDimension("GETDADOS","LININI")+20 ,oSize:GetDimension("GETDADOS","COLINI") SAY oSay2 PROMPT "Para o :" SIZE 025, 007 OF oDlgCompra COLORS 0, 16777215 PIXEL
	@ oSize:GetDimension("GETDADOS","LININI") ,oSize:GetDimension("GETDADOS","COLINI")+30  MSGET oUsrDe VAR cUsrDe SIZE 060, 010 OF oDlgCompra COLORS 0, 16777215 ON CHANGE (cNomeDe := UsrFullName(cUsrDe), oNomeDe:Refresh()) F3 "US1" PIXEL
	@ oSize:GetDimension("GETDADOS","LININI")+20 ,oSize:GetDimension("GETDADOS","COLINI")+30 MSGET oUsrPara VAR cUsrPara SIZE 060, 010 OF oDlgCompra COLORS 0, 16777215 ON CHANGE (cNomePara := UsrFullName(cUsrPara), oNomePara:Refresh()) F3 "US1" PIXEL
	@ oSize:GetDimension("GETDADOS","LININI") ,oSize:GetDimension("GETDADOS","COLINI")+100 MSGET oNomeDe VAR cNomeDe SIZE 134, 010 OF oDlgCompra COLORS 0, 16777215 READONLY PIXEL
	@ oSize:GetDimension("GETDADOS","LININI")+20 ,oSize:GetDimension("GETDADOS","COLINI")+100 MSGET oNomePara VAR cNomePara SIZE 134, 010 OF oDlgCompra COLORS 0, 16777215 READONLY PIXEL

	ACTIVATE MSDIALOG oDlgCompra CENTERED ON INIT EnchoiceBar(oDlgCompra,{||nOpcA:=1,oDlgCompra:End()},{||oDlgCompra:End()},,{})

	If Empty(cUsrDe) .or. Empty(cUsrPara)
		Alert("Dados informados incorretamente, operação abortada!")
	ElseIf nOpca == 1
		lGrupCom := MsgYesNo("Copia Comprador", "Copia Grupo de Compras também?")
		
		cNomeUsr		:=	UsrFullName(cUsrPara)
		cMailUsr		:=	UsrRetMail (cUsrPara)
	
		BeginSQL Alias cAliasSY1
			SELECT *
			FROM %TABLE:SY1% SY1
			WHERE SY1.%NOTDEL%
			AND Y1_USER = %EXP:cUsrDe%
		EndSQL
	
		While (cAliasSY1)->(!Eof()) 
			dbSelectArea("SY1")
			dbSetOrder(3)
			IF !dbSeek((cAliasSY1)->Y1_FILIAL+cUsrPara)
				cCodCompra := fmaxsy1((cAliasSY1)->Y1_FILIAL)
				dbSelectArea("SY1")
				dbSetOrder(1)
				While dbSeek((cAliasSY1)->Y1_FILIAL+cCodCompra) .Or. !MayIUseCode("SY1"+AllTrim((cAliasSY1)->Y1_FILIAL)+cCodCompra)
					cCodCompra := Soma1(cCodCompra,Len(SY1->Y1_COD))
				End
				RecLock("SY1",.T.)
					Y1_FILIAL := (cAliasSY1)->Y1_FILIAL
					Y1_COD := cCodCompra
					Y1_USER := cUsrPara
					Y1_NOME	:= cNomeUsr
					Y1_EMAIL := cMailUsr
					Y1_GRUPCOM := If(lGrupCom,(cAliasSY1)->Y1_GRUPCOM,"") 
					Y1_GRAPROV := (cAliasSY1)->Y1_GRAPROV
					Y1_PEDIDO := "1"		
				MsUnlock()
				//ConfirmSX8()
				cGRCOM := If(lGrupCom,(cAliasSY1)->Y1_GRUPCOM,"") 
			EndIf 					
			(cAliasSY1)->(dbSkip())		
		EndDo
		if lGrupCom .AND. cGRCOM != ""
			BeginSQL Alias cAliasSAJ
				SELECT COUNT(*) AS CONTSAJ
				FROM %TABLE:SAJ% SAJ
				WHERE SAJ.%NOTDEL%
				AND AJ_GRCOM = %EXP:cGRCOM%
				AND AJ_USER = %EXP:cUsrPara%
			EndSQL
			if (cAliasSAJ)->CONTSAJ == 0 
				RecLock("SAJ",.T.)
					SAJ->AJ_GRCOM := cGRCOM
					SAJ->AJ_ITEM := strzero(val(fmaxsaj(cGRCOM))+1,2)
					SAJ->AJ_USER := cUsrPara
					SAJ->AJ_US2NAME := substr(cNomeUsr,1,15)
				MsUnlock()
			endif
			(cAliasSAJ)->(dbCloseArea())
	    endif
		(cAliasSY1)->(dbCloseArea())
		Aviso(cTitulo,"Copia Finalizada!",{'OK'})
	EndIf
return


static function fmaxsy1(cFilSY1)
	Local	cAliasSY1		:=	GetNextAlias()
	Local	cRet			:=	""

	BeginSQL Alias cAliasSY1
		SELECT max(Y1_COD) as MAXCOD
		FROM %TABLE:SY1% SY1
		WHERE SY1.%NOTDEL%
		AND Y1_FILIAL = %EXP:cFilSY1%
		AND Y1_COD < '700'
	EndSQL

	cRet := (cAliasSY1)->MAXCOD

	(cAliasSY1)->(dbCloseArea())

	If Empty(cRet)
		cRet := "001"
	EndIf

return(cRet)

static function fmaxsaj(cGRCOM)
	Local	cAliasSAJ		:=	GetNextAlias()
	Local	cRet			:=	""

	BeginSQL Alias cAliasSAJ
		SELECT MAX(AJ_ITEM) AS MAXITEM
		FROM %TABLE:SAJ% SAJ
		WHERE SAJ.%NOTDEL%
		AND AJ_GRCOM = %EXP:cGRCOM%
	EndSQL

	cRet := (cAliasSAJ)->MAXITEM

	(cAliasSAJ)->(dbCloseArea())

	If Empty(cRet)
		cRet := "01"
	EndIf
return(cRet)