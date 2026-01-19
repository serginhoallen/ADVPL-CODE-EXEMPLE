#INCLUDE "TOTVS.CH"


/*/{Protheus.doc} MT120APV
Ponto de entrada para ajustar o grupo de aprovaçao no PC quando o pedido for de beneficios

@type		function
@author		Ricardo Rey
@since 		10/01/17

@obs		Atualização 2021.03.02. Eurai Rapelli - #67025 - wTMH Ambipar REF CH 20210210577702 (No 20210301585532)
/*/
User Function MT120APV()
	Local cGrupoPed		:= Alltrim(SC7->C7_ZZGRUPO) 		//grupo de produto no PC
	Local cBenef 		:= GetNewPar("ZZ_GRBENPR","") 		//lista dos grupos de benefico
	Local cConsum 		:= GetNewPar("ZZ_GRCONPR","") 		//lista dos grupos de contas de consumo
	Local cResiduo 		:= GetNewPar("ZZ_GRRESPR","") 		//lista dos grupos de destinação de resíduos
	Local cCCCSC		:= SuperGetMv("ZZ_CCCSC",,"") 		//lista dos centros de custo do CSC	
	Local cCCRES		:= SuperGetMv("ZZ_CCRES",,"") 		//lista dos centros de destinação de resíduos - Chamado 20190220335172 alçada para Anderson Ferreira	
	Local cGrAprov 		:= GetNewPar("ZZ_GRBENAP","") 		//novo grupo de Benefícios
	Local cGrApvCSC		:= SuperGetMv("ZZ_GRAPCSC",,"")
	Local cGrApvCON		:= SuperGetMv("ZZ_GRAPCON",,"")
	Local cGrApvRES		:= SuperGetMv("ZZ_GRAPRES",,"")
	Local cGrApvRESCC	:= SuperGetMv("ZZ_GRAPRCC",,"") 	// destinação de resíduos POR CC - Chamado 20190220335172 alçada para Anderson Ferreira
	Local cNewGrupo		:= ""
	
	Local lAtiva		:= GetMV('AM_120APVA',.F.,.F.)
	Local lCSC			:= .F.
	Local lRESIDUO		:= .F.
	Local lGrupoOk 		:= .F.
	Local cRet 			:= .F.  							//retornar diferente de Caracter quando não for necessário alterar o Padrão do Sistema
	
	Local nPosCC   		:= aScan(aHeader,{|x| Alltrim(x[2]) == "C7_CC"})
	Local nI			:= 0

	
	
	Begin Sequence

	If !lAtiva
		Break
	Endif


	//Verifica se o Pedido é do CSC
	For nI := 1 to Len (aCols)
		If ! aCols[nI][Len(aCols[nI])] 						// Não deletado
			If AllTrim(aCols[nI][nPosCC]) $ cCCCSC
				lCSC 		:= .T.
				Exit
			ElseIf AllTrim(aCols[nI][nPosCC]) $ cCCRES 		//-------------------------------------------------------
				lRESIDUO 	:= .T.						   	// Chamado 20190220335172 alçada para Anderson Ferreira	
				Exit								   		//-------------------------------------------------------	
			EndIf
		EndIf
	Next nI

	If cGrupoPed $ cBenef 			//verifica se o grupo de produto é de beneficio                                             
		cNewGrupo := cGrAprov   	//e altera o grupo de aprovacao
	ElseIf cGrupoPed $ cConsum 		//verifica se o grupo de produto é de CONTA DE CONSUMO                                             
		cNewGrupo := cGrApvCON   	//e altera o grupo de aprovacao		
	ElseIf cGrupoPed $ cResiduo 	//verifica se o grupo de produto é de DESTINAÇÃO DE RESÍDUO                                        
		cNewGrupo := cGrApvRES   	//e altera o grupo de aprovacao			
	ElseIf lCSC
		cNewGrupo := cGrApvCSC
	ElseIf lRESIDUO
		cNewGrupo := cGrApvRESCC 	// Chamado 20190220335172 alçada para Anderson Ferreira
	Endif                                          
	
	If !Empty(cNewGrupo)	
		lGrupoOk :=	ExistCpo("SAL",cNewGrupo)

		If lGrupoOk
		 	cRet := cNewGrupo
		Else
			Help(NIL, NIL, 'MT120APV', NIL, "Atenção! O Grupo de aprovação " + cNewGrupo + " não existe nesta filial. Será utilizado o grupo de aprovação padrão. Entre em contato com a TI", 1, 0, NIL, NIL, NIL, NIL, NIL, {'Linha{'+cValtoChar(ProcLine(0))+'}'})
		Endif
	Endif


	
	
	
	End Sequence




Return( cRet )





