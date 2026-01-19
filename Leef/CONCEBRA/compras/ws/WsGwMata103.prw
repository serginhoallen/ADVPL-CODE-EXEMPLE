#INCLUDE 'TOTVS.CH'
#INCLUDE 'TOTVSWEBSRV.CH'
#INCLUDE "TBICONN.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ WSGwMata103 ³ Autor ³ Diego Bueno        ³ Data ³ 26/09/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Web Service para importar Pre Notas (mata103)              ³±±
±±³          ³                                             	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGACOM                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Jopy                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

WsStruct GWITEM
	WsData D1_ITEM as STRING
	WsData D1_COD as STRING
	WsData D1_QUANT as FLOAT 
	WsData D1_VUNIT as FLOAT
	WsData D1_TOTAL as FLOAT 
	WsData D1_UM as STRING
	WsData D1_LOCAL as STRING 
	WsData D1_TES as STRING
	WsData D1_CONTA as STRING
	WsData D1_ITEMCTA as STRING
	WsData D1_CLVL as STRING
	WsData D1_CC as STRING 
	WsData D1_OBS as STRING
EndWsStruct

WsStruct GWNOTA
	WsData F1_FILIAL as STRING
	WsData F1_TIPO as STRING
	WsData F1_DOC as STRING
	WsData F1_SERIE as STRING
	WsData F1_EMISSAO as DATE
	WsData F1_FORNECE as STRING
	WsData F1_LOJA as STRING
	WsData F1_ESPECIE as STRING
	WsData F1_COND as STRING 
	WsData F1_CHVNFE as STRING
	WsData F1_FORMUL as STRING
	WsData aGwItens as ARRAY OF GWITEM
EndWsStruct

WsService WsGwMata103 Description "Serviço para integração com Documento de Entrada Protheus (MATA103/MATA140)"       

	WsData GwDados as GWNOTA
	WsData GwRet   as String       

	WsMethod GwMata103 Description "Incluir Pré-Nota de Entrada"

EndWsService      

WsMethod GwMata103 WsReceive GwDados WsSend GwRet WsService WSGwMata103
	Local aArea     := GetArea()
	Local aCab      := {}
	Local aItens    := {}  
	Local nI		:= 0
	Local lRetorno  := .T.
	Local cCond		:= AllTrim(GetMV("MV_XGWCOND",,"001"))
	Local cTes		:= AllTrim(GetMV("MV_XGWCTES",,"   "))
	Local cUm		:= ""
	Local nTotal	:= 0

	Private lMsErroAuto := .F.

	::GwRet := ""

	u_GwLog("WsGwMata103.log","Iniciado GwMata103")

	if ! Empty(::GwDados)

		u_GwLog("WsGwMata103.log","Preparando ambiente...")

		//	if Select("SX2") > 0
		//		reset environment
		//	endif

		RpcSetType(3) 
		IF FindFunction("WfPrepEnv")
			If ! Empty(::GwDados:F1_FILIAL)
				WfPrepEnv( SubStr(::GwDados:F1_FILIAL,1,2), SubStr(::GwDados:F1_FILIAL,3,2))
				u_GwLog("WsGwMata103.log","WfPrepEnv( " + SubStr(::GwDados:F1_FILIAL,1,2) + " FILIAL " + SubStr(::GwDados:F1_FILIAL,3,2) + ")" )
			Else
				WfPrepEnv( "01", "02" )
			Endif

		Else 
			If ! Empty(::GwDados:F1_FILIAL)
				PREPARE ENVIRONMENT EMPRESA SubStr(::GwDados:F1_FILIAL,1,2) FILIAL SubStr(::GwDados:F1_FILIAL,3,2)
				u_GwLog("WsGwMata103.log","PREPARE ENVIRONMENT EMPRESA " + SubStr(::GwDados:F1_FILIAL,1,2) + " FILIAL " + SubStr(::GwDados:F1_FILIAL,3,2))
			else
				PREPARE ENVIRONMENT EMPRESA "01" FILIAL "02"
			endif			

		EndIF

		u_GwLog("WsGwMata103.log","Iniciado ambiente na Empresa/Filial " + cEmpAnt + "/" + cFilAnt)

		if ! ( Select("SX2") > 0 )
			u_GwLog("WsGwMata103.log","Falha ao abrir ambiente na Empresa/Filial " + cEmpAnt + "/" + cFilAnt)
			SetSoapFault( "GwMata103" ,"Falha ao abrir ambiente na Empresa/Filial " + cEmpAnt + "/" + cFilAnt ) //, SOAPFAULT_RECEIVER )							 				
			Return(.F.)
		endif

		dbSelectArea("SF1")
		dbSetOrder(1)

		dbSelectArea("SD1")
		dbSetOrder(1)

		If ! Empty(::GwDados)

			DbSelectArea("SA2")
			SA2->(DbSetOrder(1))
			if SA2->(DbSeek(xFilial("SA2") + ::GwDados:F1_FORNECE + ::GwDados:F1_LOJA ))

				if SA2->A2_MSBLQL == '1'
					::GwRet := "Erro ao gravar nota " +  ::GwDados:F1_DOC + ;
					". Fornecedor/Loja " + ::GwDados:F1_FORNECE + "/" + ::GwDados:F1_LOJA  + " bloqueado para uso!"
					u_GwLog("WsGwMata103.log",::GwRet)			
					SetSoapFault( "GwMata103" , ::GwRet ) 					
					//lRetorno := .F.
					//Break

					RestArea(aArea)
					//RESET ENVIRONMENT
					Return(.F.)

				endif

				DbSelectArea("SED")
				SED->(DbSetOrder(1))
				if lRetorno .And. SED->(DbSeek(xFilial("SED") + SA2->A2_NATUREZ ))

					if SED->ED_MSBLQL == '1' .And. ! Empty(cTes)
						::GwRet := "Erro ao gravar nota " +  ::GwDados:F1_DOC + ;
						". Natureza " + SED->ED_CODIGO + " - " + AllTrim(SED->ED_DESCRIC) + " bloqueada para uso!"
						u_GwLog("WsGwMata103.log",::GwRet)			
						SetSoapFault( "GwMata103" , ::GwRet ) 					
						//lRetorno := .F.
						//Break
						RestArea(aArea)
						//RESET ENVIRONMENT
						Return(.F.)
					else									
						aCab := { ;
						{"F1_TIPO"			, ::GwDados:F1_TIPO			,Nil},;
						{"F1_FORMUL"		, ::GwDados:F1_FORMUL 		,Nil},;
						{"F1_DOC"	 		, ::GwDados:F1_DOC          ,Nil},;
						{"F1_SERIE"			, ::GwDados:F1_SERIE        ,Nil},;
						{"F1_EMISSAO"	 	, ::GwDados:F1_EMISSAO      ,Nil},;
						{"F1_DTDIGIT"	 	, dDataBase 	    		,Nil},;
						{"F1_FORNECE"		, SA2->A2_COD	    		,Nil},;
						{"F1_LOJA"	 		, SA2->A2_LOJA				,Nil},;
						{"F1_ESPECIE"		, iif(Empty(::GwDados:F1_ESPECIE),"NFS",::GwDados:F1_ESPECIE),Nil},;
						{"F1_EST"			, SA2->A2_EST				,Nil},;				
						{"F1_COND"			, cCond/*::GwDados:F1_COND*/,Nil},;
						{"F1_CHVNFE"		, ::GwDados:F1_CHVNFE		,Nil}}
					endif
				Else
					::GwRet := "Erro ao gravar nota " +  ::GwDados:F1_DOC + ;
					". Natureza " + SED->ED_CODIGO + " - " + AllTrim(SED->ED_DESCRIC) + " inválida!"
					u_GwLog("WsGwMata103.log",::GwRet)			
					SetSoapFault( "GwMata103" , ::GwRet ) 					
					//lRetorno := .F.
					//Break	
					RestArea(aArea)
					//RESET ENVIRONMENT
					Return(.F.)
				Endif
			Else

				::GwRet := "Erro ao gravar nota " +  ::GwDados:F1_DOC + ;
				". Fornecedor/Loja " + ::GwDados:F1_FORNECE + "/" + ::GwDados:F1_LOJA  + " inválido!"
				u_GwLog("WsGwMata103.log",::GwRet)			
				SetSoapFault( "GwMata103" , ::GwRet ) 					
				//lRetorno := .F.
				//Break
				RestArea(aArea)
				//RESET ENVIRONMENT
				Return(.F.)
			EndIf

			if lRetorno
				For nI := 1 to Len(::GwDados:aGwItens)

					DbSelectArea("SB1")
					SB1->(DbSetOrder(1))
					if SB1->(DbSeek(xFilial("SB1") + ::GwDados:aGwItens[nI]:D1_COD ))

						aLinha := {}									
						cUm		:= iif ( ! Empty( ::GwDados:aGwItens[nI]:D1_UM ),  ::GwDados:aGwItens[nI]:D1_UM , SB1->B1_UM )
						cTes 	:= iif ( ! Empty(::GwDados:aGwItens[nI]:D1_TES), ::GwDados:aGwItens[nI]:D1_TES, cTes )
						nTotal 	:= iif ( ::GwDados:aGwItens[nI]:D1_TOTAL > 0, ::GwDados:aGwItens[nI]:D1_TOTAL, ; 
						::GwDados:aGwItens[nI]:D1_QUANT * ::GwDados:aGwItens[nI]:D1_VUNIT )	

						aadd(aLinha,{"D1_ITEM"		, ::GwDados:aGwItens[nI]:D1_ITEM				 ,Nil})
						aadd(aLinha,{"D1_COD"		, SB1->B1_COD									 ,Nil})
						aadd(aLinha,{"D1_QUANT"		, ::GwDados:aGwItens[nI]:D1_QUANT   			 ,Nil})
						aadd(aLinha,{"D1_UM"		, cUm								  			 ,Nil})					
						aadd(aLinha,{"D1_VUNIT"		, ::GwDados:aGwItens[nI]:D1_VUNIT				 ,Nil})
						aadd(aLinha,{"D1_TOTAL"		, nTotal										 ,Nil})
						aadd(aLinha,{"D1_TES"	 	, cTes                          			     ,Nil})
						aadd(aLinha,{"D1_LOCAL" 	, ::GwDados:aGwItens[nI]:D1_LOCAL    			 ,Nil})	
						aadd(aLinha,{"D1_ITEMCTA" 	, ::GwDados:aGwItens[nI]:D1_ITEMCTA   			 ,Nil})
						aadd(aLinha,{"D1_CLVL" 		, ::GwDados:aGwItens[nI]:D1_CLVL    		     ,Nil})
						aadd(aLinha,{"D1_CC" 		, ::GwDados:aGwItens[nI]:D1_CC    			     ,Nil})
						aadd(aLinha,{"D1_OBS" 		, ::GwDados:aGwItens[nI]:D1_OBS    			     ,Nil})
						aadd(aLinha,{"D1_RATEIO" 	, '2'						    			     ,Nil})
						aadd(aLinha,{"D1_DTDIGIT" 	,  dDataBase					   			     ,Nil})
						aadd(aLinha,{"D1_GRUPO" 	, SB1->B1_GRUPO				    			     ,Nil})					
						aadd(aLinha,{"D1_TP" 		, SB1->B1_TIPO				    			     ,Nil}) 
						aadd(aLinha,{"D1_CONTA"     , ""											 ,Nil})
						aadd(aItens,aLinha)

					else

						::GwRet := "Erro ao gravar nota " +  ::GwDados:F1_DOC + ;
						". Produto " + ::GwDados:aGwItens[nI]:D1_COD  + " inválido!" 				
						u_GwLog("WsGwMata103.log",::GwRet)			

						SetSoapFault( "GwMata103" , ::GwRet ) 					
						//lRetorno := .F.	
						//BREAK
						RestArea(aArea)
						//RESET ENVIRONMENT
						Return(.F.)

					EndIf
				Next
			Endif	
		Endif

		if ! Empty(RetCodUsr())

			u_GwLog("WsGwMata103.log","RetCodUsr: " + RetCodUsr())
			u_GwLog("WsGwMata103.log","cUserName: " + UsrRetName( RetCodUsr() ))

		endif

		if lRetorno .And. Len(aCab) > 0 .And. Len(aItens) > 0

			lMsErroAuto := .F.

			IF Empty(cTes)
				MSExecAuto({|x,y| mata140(x,y)},aCab,aItens)
			else
				MSExecAuto({|x,y| mata103(x,y)},aCab,aItens)
			endif

			If lMsErroAuto

				//	DisarmTransaction() --> GERAR ERRO INTERNO NO SERVER
				::GwRet := "Erro ao gravar nota " + ::GwDados:F1_DOC 
				::GwRet += MostraErro("\ws_error\",::GwDados:F1_DOC +".log")
				varinfo('aCab',aCab)
				varinfo('aItens',aItens)		
				u_GwLog("WsGwMata103.log", ::GwRet)	

				//	SetSoapFault( "GwMata103 - SOAPFAULT_SENDER" , ::GwRet, SOAPFAULT_SENDER ) 			
				SetSoapFault( "GwMata103" , ::GwRet) //, SOAPFAULT_RECEIVER )							 				
				//lRetorno := .F.	
				//BREAK
				RestArea(aArea)
				//RESET ENVIRONMENT
				Return(.F.)			

			Else	
				//ConfirmSX8()
				::GwRet := "OK! Foi gerada " + iif( Empty(cTes), "Pre-Nota de Entrada "," Nota de Entrada ") + ::GwDados:F1_DOC  +" Serie "+ ::GwDados:F1_SERIE  + " na Empresa " + cEmpAnt + " e Filial " + cfilant + ""
				u_GwLog("WsGwMata103.log",::GwRet )
				//lRetorno := .T.
			Endif

		EndIf	

	Endif

	RestArea(aArea)
	//RESET ENVIRONMENT
Return(.T.)