#INCLUDE "MATXALC.CH"
#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MaAlcDoc ³ Autor ³ Aline Correa do Vale  ³ Data ³07.08.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Controla a alcada dos documentos (SCS-Saldos/SCR-Bloqueios)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MaAlcDoc(ExpA1,ExpD1,ExpN1,ExpC1,ExpL1)               	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array com informacoes do documento                 ³±±
±±³          ³       [1] Numero do documento                              ³±±
±±³          ³       [2] Tipo de Documento                                ³±±
±±³          ³       [3] Valor do Documento                               ³±±
±±³          ³       [4] Codigo do Aprovador                              ³±±
±±³          ³       [5] Codigo do Usuario                                ³±±
±±³          ³       [6] Grupo do Aprovador                               ³±±
±±³          ³       [7] Aprovador Superior                               ³±±
±±³          ³       [8] Moeda do Documento                               ³±±
±±³          ³       [9] Taxa da Moeda                                    ³±±
±±³          ³      [10] Data de Emissao do Documento                     ³±±
±±³          ³      [11] Grupo de Compras                                 ³±±
±±³          ³      [12] Aprovador Original                               ³±±
±±³          ³ ExpD1 = Data de referencia para o saldo                    ³±±
±±³          ³ ExpN1 = Operacao a ser executada                           ³±±
±±³          ³       1 = Inclusao do documento                            ³±±
±±³          ³       2 = Transferencia para Superior                      ³±±
±±³          ³       3 = Exclusao do documento                            ³±±
±±³          ³       4 = Aprovacao do documento                           ³±±
±±³          ³       5 = Estorno da Aprovacao                             ³±±
±±³          ³       6 = Bloqueio Manual da Aprovacao                     ³±±
±±³          ³ ExpC1 = Chave(Alternativa) do SF1 para exclusao SCR        ³±±
±±³          ³ ExpL1 = Eliminacao de Residuos                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function xMaAlcDoc(aDocto,dDataRef,nOper,cDocSF1,lResiduo,cItGrp,aItens,lEstCred)
Local cDocto	:= aDocto[1]
Local cTipoDoc	:= aDocto[2]
Local nValDcto	:= aDocto[3]
Local cAprov	:= If(aDocto[4]==Nil,"",aDocto[4])
Local cUsuario	:= If(aDocto[5]==Nil,"",aDocto[5])
Local nMoeDcto	:= If(Len(aDocto)>7,If(aDocto[8]==Nil, 1,aDocto[8]),1)
Local nTxMoeda	:= If(Len(aDocto)>8,If(aDocto[9]==Nil, 0,aDocto[9]),0)
Local cObs      := If(Len(aDocto)>10,If(aDocto[11]==Nil, "",aDocto[11]),"")
Local aArea		:= GetArea()
Local aAreaSCS	:= SCS->(GetArea())
Local aAreaSCR	:= SCR->(GetArea())
Local aRetPe	:= {}
Local nSaldo	:= 0
Local cGrupo	:= If(aDocto[6]==Nil,"",aDocto[6])
Local lFirstNiv:= .T.
Local cAuxNivel:= ""
Local cNextNiv := ""
Local lBloqNextVn := .F.
Local cAuxTPLib	:= ""
Local cNivIgual:= ""
Local cStatusAnt:= ""
Local cAprovOri := ""    
Local cUserOri  := ""    
//Local cObsBloq  := STR0061
Local lAchou	:= .F.
Local nRec		:= 0
Local lRetorno	:= .T.
Local aSaldo	:= {} 
Local aMTALCGRU := {}
Local lDeletou  := .F.
Local lBloqueio := .F.
Local dDataLib := IIF(dDataRef==Nil,dDataBase,dDataRef)             
Local lIntegDef  := FWHasEAI("MATA120",.T.,,.T.)
Local lAltpdoc	:= SuperGetMv("MV_ALTPDOC",.F.,.F.)
Local lTipoDoc	:= .T.
Local lFluig		:= !Empty(AllTrim(GetNewPar("MV_ECMURL",""))) .And. FWWFFluig() .And. (!IsInCallStack('WFMATA110') .OR. !IsInCallStack('WFMATA105') .OR. !IsInCallStack('WFMATA311'))
Local cGrupoSAL	:= ""
Local lNfLimAl	:= SuperGetMV ("MV_NFLIMAL", .F.,.F.)
Local cAprovDBM	:= ""   
Local lContinua := .T. 

PRIVATE cA120Num := ""

DEFAULT dDataRef := dDataBase
DEFAULT cDocSF1 := cDocto
DEFAULT lResiduo := .F.
DEFAULT cItGrp	:= ""
DEFAULT aItens	:= {}
DEFAULT lEstCred := .T.
cDocto := cDocto+Space(Len(SCR->CR_NUM)-Len(cDocto))
cDocSF1:= cDocSF1+Space(Len(SCR->CR_NUM)-Len(cDocSF1))

If ExistBlock("MT097GRV")
	lContinua := (Execblock("MT097GRV",.F.,.F.,{aDocto,dDataRef,nOper,cDocSF1,lResiduo}))
	If Valtype( lContinua ) <> "L"
		lContinua := .T.
	EndIf
EndIf

If !lContinua
	lRetorno := .T.
EndIf

If lContinua

	If Empty(cUsuario) .And. (nOper != 1 .And. nOper != 6) //nao e inclusao ou estorno de liberacao
		dbSelectArea("SAK")
		SAK->(dbSetOrder(1))
		SAK->(MsSeek(xFilial("SAK") + cAprov))
		cUsuario :=	AK_USER
		nMoeDcto :=	AK_MOEDA
		nTxMoeda	:=	0
	EndIf
	
	If nOper == 4 //Aprovacao do documento
		dbSelectArea("SCS")
		SCS->(dbSetOrder(2))
		aSaldo := MaSalAlc(cAprov,dDataRef,.T.)
		nSaldo 	:= aSaldo[1]
		dDataRef	:= aSaldo[3]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o saldo do aprovador.                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SAK")
		SAK->(dbSetOrder(1))
		SAK->(DbSeek(xFilial("SAK") + cAprov))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona a Tabela SAL pelo Aprovador de Origem caso o Documento tenha sido ³
		//| transferido por Ausência Temporária ou Transferência superior e o aprovador |
		//| de destino não fizer parte do Grupo de Aprovação.                           |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SAL")
		SAL->(dbSetOrder(3))
		SAL->(dbSeek(xFilial("SAL") + cGrupo + cAprov)) 
		If !Empty(SCR->CR_APRORI)
			SAL->(MsSeek(xFilial("SAL") + cGrupo + SCR->CR_APRORI))
    	EndIf   
    	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona a Tabela SAL pelo Aprovador de Origem caso o Documento que esta   ³
		//| sendo aprovado, pela opcao: SUPERIOR e o aprovador Superior nao fizer parte |
		//| do mesmo Grupo de Aprovação.  									                            |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	If Len(aDocto)>11 .And. Empty(SCR->CR_APRORI)
	    	If !Empty(aDocto[12])
				dbSeek(xFilial("SAL")+cGrupo+aDocto[12])     	
    		EndIf
    	EndIf                               
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada para alterar o Aprovador 	 												³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	If ExistBlock("MTALCGRU")
			aMTALCGRU := If(ValType(aRetPe:=ExecBlock("MTALCGRU",.F.,.F.,{cAprov,cGrupo}))=="A",aRetPe,aMTALCGRU)
			If Len(aMTALCGRU) >= 1 .And. ValType(aMTALCGRU[1]) == "C"
				cAprov := aMTALCGRU[1]
			EndIf
			If Len(aMTALCGRU) >= 2 .And. ValType(aMTALCGRU[2]) == "C"
				cGrupoSAL := aMTALCGRU[2]
			EndIf	
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Libera o pedido pelo aprovador.                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SCR")
		SCR->(dbSetOrder(1))
		
		cAuxNivel := SCR->CR_NIVEL
		If Reclock("SCR",.F.)
			SCR->CR_STATUS	:= "03"
			SCR->CR_OBS		:= If(Len(aDocto)>10,aDocto[11],"")
			SCR->CR_DATALIB	:= dDataLib
			SCR->CR_USERLIB	:= SAK->AK_USER
			SCR->CR_LIBAPRO	:= SAK->AK_COD
			SCR->CR_VALLIB	:= nValDcto
			SCR->CR_TIPOLIM	:= SAK->AK_TIPO
			SCR->(MsUnlock())
		Endif
	   
		If Empty(cGrupo)
			cGrupo := SCR->CR_GRUPO
		EndIf
		
		If Empty(cItGrp)
	   		cItGrp:= SCR->CR_ITGRP
		EndIf
		
		cUser		:= SCR->CR_USER
		cAuxTPLib	:= SAL->AL_TPLIBER
		
		SCR->(MsSeek(xFilial("SCR") + cTipoDoc + cDocto + cAuxNivel))
		nRec := SCR->(RecNo())
		
		While SCR->(!Eof()) .And. SCR->(CR_FILIAL+CR_TIPO+CR_NUM) == xFilial("SCR") + cTipoDoc + cDocto
			
			If Empty(SAL->AL_APROV)  // Não conseguiu posicionar SAL pois os campos não existem, efetua posicionamento
		    	SAL->(dbSeek(xFilial("SAL") + cGrupoSAL + SCR->CR_APROV))
		    EndIf
				
			If cAuxNivel == SCR->CR_NIVEL .And. SCR->CR_STATUS != "03" .And. SAL->AL_TPLIBER $ "U " .And. !Alltrim(SCR->CR_OBS) $ cObsBloq + SAK->AK_COD ;
				.And. (cGrupo + cItGrp # SCR->CR_GRUPO + SCR->CR_ITGRP .Or. Empty(cItGrp)) 
				If cAuxTPLib $ "U " //se o usuario que liberou tiver sido liberação por usuario
					lBloqNextVn := .T. //se for do mesmo nivel que acabou de ser Liberado .And. esse registro não foi Liberado .And. é aprovacao por usuario
				EndIf
				SCR->(dbSkip())
				Loop
			EndIf
				   
			//Verifica se nivel anterior ja passou por algum bloqueio
			If cAuxNivel <> SCR->CR_NIVEL  .And. lBloqueio
				Exit
			EndIf  
				
			If cGrupo + cItGrp # SCR->CR_GRUPO + SCR->CR_ITGRP 
				If cAuxNivel >= SCR->CR_NIVEL   
					SCR->(dbSkip())
					Loop
				EndIf
			EndIf
						
			If cAuxNivel == SCR->CR_NIVEL .And. SCR->CR_STATUS != "03" .And. SAL->AL_TPLIBER $ "NP" 			
				cAprovDBM := SCR->CR_APROV
				
				If Reclock("SCR",.F.)
					SCR->CR_STATUS	:= "05"
					SCR->CR_DATALIB	:= dDataLib
					SCR->CR_USERLIB	:= SAK->AK_USER
					SCR->CR_OBS		:= ""
					SCR->(MsUnlock())
				Endif
				
				If !Empty(cItGrp)
		   			MaAlcItEC(cDocto,cTipoDoc,cGrupo,cItGrp,SCR->CR_USER,,,nOper,cAprovDBM)
				EndIf
			EndIf
			
			If SCR->CR_NIVEL > cAuxNivel .And. SCR->CR_STATUS != "03" .And. !lAchou .And. cGrupo + cItGrp == SCR->CR_GRUPO + SCR->CR_ITGRP .And. !lBloqNextVn
				lAchou := .T.
				cNextNiv := SCR->CR_NIVEL
			EndIf
			
			If lAchou .And. SCR->CR_NIVEL == cNextNiv .And. SCR->CR_STATUS != "03"
				If Reclock("SCR",.F.)
					If SAL->AL_TPLIBER == "P"
						SCR->CR_STATUS := "05"
					ElseIf (Empty(cNivIgual) .Or. cNivIgual == SCR->CR_NIVEL) .And. cStatusAnt <> "01"
						SCR->CR_STATUS := "02"
						cNivIgual := SCR->CR_NIVEL
					EndIf
					If SCR->CR_STATUS == "05"
						SCR->CR_DATALIB	:= dDataLib
						If !Empty(cItGrp)
			  					MaAlcItEC(cDocto,cTipoDoc,cGrupo,cItGrp,SCR->CR_USER,,,nOper,SCR->CR_APROV)
						EndIf
					EndIf
					SCR->(MsUnlock())
					lAchou    := .F.
				Endif
			Endif  
							//Verifica se nivel ja passou por algum bloqueio
			If cAuxNivel $ "02" .And. SCR->CR_STATUS $ "05" .And. Alltrim(SCR->CR_OBS) $ cObsBloq + SAK->AK_COD     
				lBloqueio := .T.
				
				If Reclock("SCR",.F.)
					SCR->CR_STATUS	:= "02"
					SCR->CR_DATALIB	:= Ctod("//")
					SCR->CR_USERLIB	:= ""
					SCR->CR_LIBAPRO	:= ""
					SCR->CR_OBS		:= STR0063+SAK->AK_COD 
					SCR->CR_VALLIB	:= 0
					SCR->CR_TIPOLIM	:= ""
					SCR->(MsUnlock())
				Endif
			EndIf  
			
			If cGrupo + cItGrp == SCR->CR_GRUPO + SCR->CR_ITGRP
				cStatusAnt := SCR->CR_STATUS
			EndIf
			
			If lFluig 
				If !Empty(SCR->CR_FLUIG)
					CancelProcess(Val(SCR->CR_FLUIG),FWWFColleagueId(A097UsuApr(SCR->CR_APROV))," cancelado por contingência!",.F.)
				Elseif SCR->CR_STATUS == "02"
					// Gera o processo no Fluig ao aprovar o nivel anterior
					StartProcess(SCR->CR_TIPO,FWWFColleagueId(A097UsuApr(SCR->CR_APROV)),{FWWFColleagueId(A097UsuApr(SCR->CR_APROV))})											
				Endif 
			EndIf
			SCR->(dbSkip())			
		EndDo
		
		/*//Reposiciona e verifica se ja esta totalmente liberado
		SCR->(MsGoto(nRec))
		
		While SCR->(!Eof()) .And. xFilial("SCR") + cTipoDoc + cDocto == SCR->CR_FILIAL + SCR->CR_TIPO + SCR->CR_NUM
				If cGrupo == SCR->CR_GRUPO .And. cItGrp == SCR->CR_ITGRP
					If SCR->CR_STATUS != "03" .And. SCR->CR_STATUS != "05" .And. SCR->CR_STATUS != "04"
						lRetorno := .F.
						Exit
					EndIf
				Endif
			SCR->(dbSkip())
		EndDo
		*/
		If SAL->AL_LIBAPR == "A"
			dbSelectArea("SCS")
			If SCS->(dbSeek(xFilial("SCS") + cAprov + dToS(dDataRef)))
				Reclock("SCS",.F.)
			Else
				Reclock("SCS",.T.)                                    
			EndIf
			
			SCS->CS_FILIAL:= xFilial("SCS")
			SCS->CS_SALDO := SCS->CS_SALDO - nValDcto
			SCS->CS_APROV := cAprov
			SCS->CS_MOEDA := nMoeDcto
			SCS->CS_DATA	:= dDataRef
			SCS->(MsUnlock())
		EndIf
		
		//Libera os itens da alcada
		If !Empty(cItGrp)
	   		MaAlcItEC(cDocto,cTipoDoc,cGrupo,cItGrp,cUser,,,nOper,cAprov)
		EndIf
		
	EndIf
	

	//Envia o pedido de compra ao TOTVS Colaboracao
	If lRetorno .And. cTipoDoc $ "PC#AE" .And. (nOper == 1 .Or. nOper == 4) .And.;
		SC7->C7_TPOP $ " F" .And. FWLSEnable(TOTVS_COLAB_ONDEMAND)
		ExpXML_PC(SC7->C7_NUM)
	EndIf
			

	//Envia o pedido de compra direto para portal MarketPLace
	If lRetorno .And. cTipoDoc $ "PC" .And. (nOper == 1 .Or. nOper == 4)  .And. SC7->C7_TPOP $ " F" .And. ;
		lIntegDef .And. SuperGetMV("MV_MKPLACE",.F.,.F.) .And. !Empty(SC7->C7_ACCNUM)
		
	 	cA120Num := SC7->C7_NUM     
	 	If SC7->(MsSeek(xFilial("SC7")+SC7->C7_NUM))  
			Inclui:=.T.	               
			//Dispara thread
			StartJob("MaEnvPed",GetEnvServer(),.F.,cEmpAnt,cFilAnt,cA120Num)
		EndIf
	EndIf
EndIf

If ExistBlock("MTALCFIM")
	lCalculo := Execblock("MTALCFIM",.F.,.F.,{aDocto,dDataRef,nOper,cDocSF1,lResiduo})
	If Valtype( lCalculo ) == "L"
		lRetorno := lCalculo
	EndIf
Endif

dbSelectArea("SCR")
RestArea(aAreaSCR)
dbSelectArea("SCS")
RestArea(aAreaSCS)
RestArea(aArea)

Return(lRetorno)