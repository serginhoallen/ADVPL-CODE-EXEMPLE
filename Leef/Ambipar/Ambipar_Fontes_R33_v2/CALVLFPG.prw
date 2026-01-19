#include "protheus.ch"
#include "topconn.ch"

/*
* Funcao			: CALVLFPG 
* Autor				: DANIEL TORNISIELO
* Data				: 17/08/2016
* Observacoes		: Função que retorna o valor do frete a pagar
*/   
User Function CALVLFPG(cFilOri, cViagem) 
	Local cAlias 	:=  GetNextAlias()            
	Local nRet		:= 0   
	Local nBasCal  	:= 0
	Local cCodPro  	:= '' 
	Local cSerTMS	:= ""
	Local cDedCmp  	:= SuperGetMv('ES_DEDCMP',,'') //-- Componentes que serão deduzidos da base de cálculo do frete a pagar
	Local cCliente 	:= ""
	Local cLoja 	:= ""
	Local cOrigem  	:= ""
	Local cDestino 	:= ""
	Local cTipVei  	:= ""
	Local nPeso		:= 0
	Local cFrota	:= ""    
	Local cRetCar	:= ""
    Local cTpVia    := ""     
  
	DTQ->(dbSetOrder(2))
	DTQ->(dbSeek(xFilial('DTQ')+cFilOri+cViagem)) 
	cSerTMS := DTQ->DTQ_SERTMS 
	cRetCar := DTQ->DTQ_ZZRETC
	cTpVia := DTQ->DTQ_ZZTPVI


	DTR->(dbSetOrder(1))
	DTR->(dbSeek(xFilial('DTR')+cFilOri+cViagem)) 
	cTipVei  := Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODVEI ,'DA3_TIPVEI')   
	cFrota	:= Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODVEI ,'DA3_FROVEI')
		
	
	DF1->(dbSetOrder(3))
	
	
	DUD->(dbSetOrder(2))
	DUD->(dbSeek(cSeekDUD := xFilial('DUD') + cFilOri + cViagem))
	While DUD->(!Eof()) .And. DUD->(DUD_FILIAL+DUD_FILORI+DUD_VIAGEM) == cSeekDUD
		DT6->(DbSetOrder(1)) //-- Posiciona no Doc. de Viagem
		If DT6->(dbSeek(xFilial("DT6") + DUD->DUD_FILDOC + DUD->DUD_DOC + DUD->DUD_SERIE))
			cCliente := DT6->DT6_CLIDEV 
			cLoja := DT6->DT6_LOJDEV
			cOrigem := DT6->DT6_CDRORI
			cDestino := DT6->DT6_CDRCAL //DT6_CDRDES
			nPeso := DT6->DT6_PESO
			 
			//Busca o Produto transportado
			DTC->(DbSetOrder(7))
			If DTC->(DbSeek(xFilial('DTC')+DUD->(DUD_DOC+DUD_SERIE+DUD_FILDOC)))
				While DTC->(DTC_FILIAL+DTC_DOC+DTC_SERIE+DTC_FILDOC) == xFilial('DUD')+DUD->(DUD_DOC+DUD_SERIE+DUD_FILDOC)
					cCodPro := DTC->DTC_CODPRO
					Exit
				EndDo
			Else
				cCodPro := Space(TamSX3("DTC_CODPRO")[1])
			EndIf
		
			DT8->(dbSetOrder(2))
			If DT8->(dbSeek(cSeekDT8 := xFilial('DT8') + DUD->DUD_FILDOC + DUD->DUD_DOC + DUD->DUD_SERIE + cCodPro))
				While ! DT8->(EOF()) .AND. DT8->(DT8_FILIAL+DT8_FILORI+DT8_NUMCOT+DT8_CODPRO) == cSeekDT8
					If (Empty(cDedCmp) .AND. DT8->DT8_CODPAS == 'TF') .OR. (! Empty(cDedCmp) .AND. ! (DT8->DT8_CODPAS $ cDedCmp))
						nBasCal += DT8->DT8_VALPAS
					EndIf
					DT8->(dbSkip())
				EndDo
			EndIf
		
		EndIf
		DUD->(dbSkip())
	EndDo
	
	
	// Busca a Tabela  
	BeginSQL Alias cAlias
    	SELECT 
		   ZT1_VALOR,
		   ZT1_PORCEN,
		   ZT1_FRACPE,
		   ZT1_CLIENT,
		   ZT1_LOJA 
		FROM 
			%TABLE:ZT1% ZT1
		WHERE
			ZT1.%NOTDEL% AND
	  		ZT1_FILIAL = %xFilial:ZT1% AND
	  		( 
	  		  (	ZT1_CLIENT = %Exp:cCliente% AND	ZT1_LOJA = %Exp:cLoja% ) OR
	  		  ( ZT1_CLIENT = '' AND	ZT1_LOJA = ''  ) 
	  		) AND
	  		ZT1_CDRORI = %Exp:cOrigem% AND
	  		ZT1_CDRDES = %Exp:cDestino% AND
	  		ZT1_TIPVEI = %Exp:cTipVei% AND
	  		ZT1_FROTA = %Exp:cFrota% AND
	  		ZT1_RETCAR = %Exp:cRetCar% AND
	  		ZT1_TIPVIA = %Exp:cTpVia%
	  	ORDER BY
	  		ZT1_CLIENT + ZT1_LOJA DESC
    EndSQL

   (cAlias)->(DbGoTop())
	While ! (cAlias)->(EOF())
		
		If (cAlias)->ZT1_FRACPE > 0
			nRet := (nPeso / (cAlias)->ZT1_FRACPE) * (cAlias)->ZT1_VALOR
		Else
			If (cAlias)->ZT1_VALOR > 0 
				nRet := (cAlias)->ZT1_VALOR
			Else
				If nBasCal > 0
					nRet := (nBasCal * (cAlias)->ZT1_PORCEN)/100
				Else
					Alert("Base de Calculo para Frete por percentual está zerada!")
				EndIf 
			EndIf
		EndIf
		
		If nRet > 0
			Exit
		Else
			(cAlias)->(dbSkip())
		EndIf
	EndDo
	
	(cAlias)->(dbCloseArea())

	If nRet <= 0
		Alert("Tabela de Frete Agregado/Terceiro não encontrada!")
	EndIf
Return(nRet)