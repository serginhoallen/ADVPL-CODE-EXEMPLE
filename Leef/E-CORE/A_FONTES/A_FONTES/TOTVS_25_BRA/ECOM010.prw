#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "rwmake.ch"
#include 'parmtype.ch'

#Define CNB	01
#Define SZ3	02
#Define SB1	03

#Define CC		01
#Define CLASSE	02
#Define ITEM	03
#Define EC05	04
#Define EC06	05
#Define EC07	06
#Define EC08	07
#Define EC09	08
#Define CLORCDB	09
#Define CLORCCR 10
#Define OPERD	12
#Define OPERC   11
#Define UNIDORC 13

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ECOM010  ³ Autor ³ Leandro Marquardt     ³ Data ³14/07/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Servico Web service para integracao do Protheus com o JIRA ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente E-CORE                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSRESTFUL ECOM010 DESCRIPTION "API para Integração Protheus X JIRA"

	WSDATA Z2_WORKLOG	AS STRING		// Obrigatório
	WSDATA Z2_HORAS		AS INTEGER		// Obrigatório
	WSDATA Z2_DATA		AS DATE			// Obrigatório
	WSDATA Z2_ACCOUNT	AS STRING		// Obrigatório
	WSDATA Z2_ONCALL	AS BOOLEAN
	WSDATA Z2_ROLE		AS STRING
	WSDATA Z2_PRODUTO	AS STRING		// Obrigatório
	WSDATA Z2_CLIENTE	AS STRING		// Obrigatório
	WSDATA Z2_GERAME	AS BOOLEAN		// Obrigatório
	WSDATA Z2_CATCODE	AS BOOLEAN		// Obrigatório
	WSDATA Z2_USERID	AS STRING		// Obrigatório
	WSDATA Z2_DTENV		AS DATE			// Obrigatório

	
	WSMETHOD PUT	DESCRIPTION "Faz a inclusão dos Worlklogs JIRA, caso não encontre. Se encontrar, faz a alteração."	WSSYNTAX "/"
	WSMETHOD DELETE	DESCRIPTION "Faz a exclusão dos Worklogss JIRA." 													WSSYNTAX "/ecom010?z2_worklog=0000000123"

END WSRESTFUL

WSRESTFUL TEMPO  DESCRIPTION "API para Integração Protheus X Tempo"
	WSMETHOD PUT DESCRIPTION "Recebe Update de WorkLog da API do TEMPO."	WSSYNTAX "/tempo"
END WSRESTFUL

WSMETHOD PUT WSRECEIVE NULLPARAM WSSERVICE TEMPO
Local aRet		:= {}
Local aErro		:= {}
Local aQuery	:= {}
Local lOK		:= .T.
Local cBody		:= ::GetContent()
Local oJson
Private nLimite   :=0  
ConOut("EXECUTANDO LEITURA DO WEBHOOK TEMPO  WORKLOGS")
ConOut( cBody )
::SetContentType("application/json")	// define o tipo de retorno do método
If FWJsonDeserialize(cBody,@oJson)
	// cDataWork	:= AllTrim(StrTran(oJson:Z2_DATA,"-",""))
	::SetResponse('{')
	::SetResponse('"Code": "4",')
	::SetResponse('"Message": "'+ cErro +'"')
	::SetResponse('}')
else
	Conout("erro no DESEREALIZAR - ASsis - cError" + cError)	
EndIf

Return( lOK )





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³  PUT     ³ Autor ³ Leandro Marquardt     ³ Data ³14/07/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para alteracao da entidade Contrato X Contatos      ³±±
±±³          ³ do Protheus                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ String Json                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente ZENVIA                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSMETHOD PUT WSRECEIVE NULLPARAM WSSERVICE ECOM010

Local aRet		:= {}
Local aErro		:= {}
Local aQuery	:= {}
Local lOK		:= .T.
Local cBody		:= ::GetContent()
Local cEmpoJson := alltrim(::GetHeader("tenantId"))

Local cMsg		:= ""
Local cZ2Fil	:= ""
Local cQuery	:= ""
Local cAliasQry	:= GetNextAlias()
Local cQuery2	:= ""
Local cAliasCNB	:= GetNextAlias()
Local cProduto	:= ""
Local cRole		:= ""
Local cData		:= ""
Local cCliente	:= ""
Local cLoja		:= "01"
Local cUsuario	:= ""
Local cDataEnv	:= ""
Local cContrato	:= ""
Local cRevisao	:= ""
Local cPlanilha := ""
Local cAcnID	:= ""
Local cCC		:= ""
Local dStartWork  :=CTOD("")
Local dEndWork    := CTOD("")

Local cClasse	:= ""
Local cItem		:= ""
Local cEC05		:= ""
Local cEC06		:= ""
Local cEC07		:= ""
Local cEC08		:= ""
Local cEC09		:= ""
Local cWorklog	:= ""
Local cOnCall	:= ""
Local cGeraMe	:= ""
Local cCatCode	:= ""
Local cDataWork	:= ""
Local cErro		:= ""
Local cItemPl	:= ""
Local cDtIni	:= ""
Local cDtFim	:= ""
Local cProMed	:= ""
Local nHoras	:= 0
Local nX		:= 0
Local oJson
Local lMedido	:= .T.
Local lGrava	:= .T.
Local cError := ''

Private nLimite   :=0  

ConOut("EXECUTANDO PUT WORKLOGS JIRA")
ConOut( cBody )
 //oJson  := JsonObject():New()
//cError := oJson:FromJson(cBody)
/*
cEmpLF:= '01'
cFilLF:= '0101'
	RpcClearEnv()
	RPCSetType(3)
	// RpcSetEnv("01", "0101", cUsr, cPwd, "COM", 'MATA120', aTabelas)
	PREPARE ENVIRONMENT EMPRESA cEmpLF FILIAL cFilLF FUNNAME "ECOM010" TABLES "SZ2"  MODULO "GCT"

*/
conout("Empresa:"+cEmpAnt)   // - assis testes 
conout("Filial:"+cFilAnt)   // - assis testes .
conout("tenantId :"+cEmpoJson) 

::SetContentType("application/json")	// define o tipo de retorno do método

If FWJsonDeserialize(cBody,@oJson)
//IF Empty(cError)	
	cDataWork	:= AllTrim(StrTran(oJson:Z2_DATA,"-",""))
	
	// Validacao dos campos obrigatorios
	If	Empty( oJson:Z2_WORKLOG )	.Or. Empty( oJson:Z2_CLIENTE )	.Or. Empty( oJson:Z2_DATA )		.Or. ;
		Empty( oJson:Z2_ACCOUNT )	.Or. Empty( oJson:Z2_PRODUTO )	.Or. Empty( oJson:Z2_USERID )	.Or. ;
		ValType( oJson:Z2_HORAS )  = "U" .Or. ;//ValType( oJson:Z2_HORAS ) <> "N" .Or. ; Empty( oJson:Z2_DTENV )		.Or.
		ValType( oJson:Z2_GERAME ) = "U" .Or. ValType( oJson:Z2_CATCODE ) = "U"
		
		::SetResponse('{')
		::SetResponse('"Code": "3",')
		::SetResponse('"Message": "Campos obrigatorios nao preenchidos."')
		::SetResponse('}')
		
	ElseIf DToC(SToD(cDataWork)) == "  /  /  " //.Or. DToC(SToD(cDataEnv)) == "  /  /  "
		
		::SetResponse('{')
		::SetResponse('"Code": "6",')
		::SetResponse('"Message": "Data invalida."')
		::SetResponse('}')
		
	ElseIf ValType( oJson:Z2_HORAS ) <> "N"
		
		::SetResponse('{')
		::SetResponse('"Code": "7",')
		::SetResponse('"Message": "Valor referenta a hora e invalido."')
		::SetResponse('}')
		
	ElseIf ValType( oJson:Z2_DTENV ) = "U" .or. Empty( oJson:Z2_DTENV )
		
		::SetResponse('{')
		::SetResponse('"Code": "8",')
		::SetResponse('"Message": "Data de Envio com Conteudo NULO"')
		::SetResponse('}')
		
	Else
		
		cUsuario	:= AllTrim( oJson:Z2_USERID )
		cDataEnv	:= AllTrim(StrTran(oJson:Z2_DTENV,"-",""))
		cProduto	:= AllTrim( oJson:Z2_PRODUTO )
		cRole		:= Iif( !Empty(oJson:Z2_ROLE),AllTrim( oJson:Z2_ROLE ),"NONE" )
		cAcnID		:= AllTrim( oJson:Z2_ACCOUNT )
		cCliente	:= AllTrim( oJson:Z2_CLIENTE )
		cWorklog	:= AllTrim( oJson:Z2_WORKLOG )
		nHoras		:= oJson:Z2_HORAS
		cDataWork	:= AllTrim(StrTran(oJson:Z2_DATA,"-",""))
		cAcnIDOri	:= AllTrim( oJson:Z2_ACCOUNT )
		
		Iif( oJson:Z2_ONCALL  ,cOnCall	:= "1",cOnCall	:= "2" )
		Iif( oJson:Z2_GERAME  ,cGeraMe	:= "1",cGeraMe	:= "2" )
		Iif( oJson:Z2_CATCODE ,cCatCode	:= "1",cCatCode	:= "2" )
		
		// Valida o account, o produto e o cliente
		cAcnIDAux:=Posicione("SZ3",1,xFilial("SZ3")+cAcnID,"Z3_MASTER")
		If !Empty(cAcnIDAux)
			cAcnID:=cAcnIDAux
		End
		
		//valida se os cadastros enviados existem na base
		cErro := WS10Valida( cAcnID, cProduto, cCliente )
		CONOUT('Saiu da linha 233 - retorno do  WS10Valida com a cErro=' + cErro)
		If Empty( cErro )
			
			aAdd( aQuery,cProduto )
			aAdd( aQuery,cRole )
			
			For nX := 1 to 2
      		CONOUT('For Next da query com  -> ' + aQuery[nX] )
				
				If Empty( cContrato ) // se nao achou contrato
					
					cQuery := " SELECT CN9.CN9_NUMERO,"
					cQuery += "	       CN9.CN9_REVISA,"
					cQuery += "	       CNB.CNB_ITEM,"
					cQuery += "	       CNC_LOJACL,"
					cQuery += "	       CNB_NUMERO,"
					cQuery += "	       CNB_LIMITE,"					
					cQuery += "	       CN9_DTINIT,"
					cQuery += "	       CN9_DTFIM"					
					cQuery += "	  FROM " + RetSQLName("CN9") + " CN9,"
					cQuery += "		   " + RetSQLName("CNC") + " CNC,"
					cQuery += "		   " + RetSQLName("CNB") + " CNB"
					cQuery += "	 WHERE CN9.CN9_FILIAL  = '" + xFilial("CN9") + "'"
					cQuery += "	   AND CN9.CN9_ACNID   = '" + cAcnID + "'"
					cQuery += "	   AND CN9.CN9_SITUAC  IN ('05','07','08') "     
					cQuery += "    AND '" + cDataWork + "' BETWEEN CN9_DTINIC AND CASE CN9_DTECOR WHEN '' THEN CN9_DTFIM ELSE CN9_DTECOR END "
					//cQuery += "	   AND (CN9_DTECOR='' OR '"+cDataWork+"' <= CN9_DTECOR )"
					//cQuery += "    AND '" + cDataWork + "' BETWEEN CN9.CN9_DTINIT AND CN9.CN9_DTFIM"
					cQuery += "	   AND CNC.CNC_FILIAL  = '" + xFilial("CNC") + "'"
					cQuery += "	   AND CNC.CNC_CLIENT  = '" + cCliente + "'"
					//cQuery += "	   AND CNC.CNC_LOJACL  = '01'"
					cQuery += "	   AND CNC.CNC_NUMERO  = CN9.CN9_NUMERO"
					cQuery += "	   AND CNC.CNC_REVISA  = CN9.CN9_REVISA"
					cQuery += "	   AND CNB.CNB_FILIAL  = '" + xFilial("CNB") + "'"
					cQuery += "	   AND CNB.CNB_CONTRA  = CN9.CN9_NUMERO"
					cQuery += "	   AND CNB.CNB_REVISA  = CN9.CN9_REVISA"
					cQuery += "	   AND CNB.CNB_PRODUT  = '" + aQuery[nX] + "'"
					cQuery += "	   AND CNC.D_E_L_E_T_ <> '*'"
					cQuery += "	   AND CN9.D_E_L_E_T_ <> '*'"
					cQuery += "	   AND CNB.D_E_L_E_T_ <> '*'"
					cnomSQL:="ecom010_CN9"+fWTIMESTAMP(1)"
					MemoWrite("\"+cNomSql+".sql",cQuery)

					dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T. )
					
					cContrato	:= ( cAliasQry )->CN9_NUMERO
					cRevisao	:= ( cAliasQry )->CN9_REVISA
					cLoja		:= ( cAliasQry )->CNC_LOJACL  
					cPlanilha   := ( cAliasQry )->CNB_NUMERO
					nLimite     := ( cAliasQry )->CNB_LIMITE  
					dStartWork  := STOD(( cAliasQry )->CN9_DTINIT )
					dEndWork    := STOD(( cAliasQry )->CN9_DTFIM)
             		CONOUT('Saindo da query  (285) -> ' + cnomSQL + ' com contrato = ' + cContrato )
					
					If !Empty( cContrato ) // se achou o contrato
						cProMed := aQuery[nX]
					EndIf
					
					( cAliasQry )->( dbCloseArea() )
					
				EndIf
				
			Next nX
			
      		CONOUT('Saindo for NExt  (297) Gerame -> ' + cGeraMe + ' com contrato = ' + cContrato )
			If cGeraMe=="1".and.Empty(cContrato) //obrigatario achar contrato
				::SetResponse('{')
				::SetResponse('"Code": "9",')
				::SetResponse('"Message": "Nao foi possivel econtrar contrato."')
				::SetResponse('}')
				
				Return lOk
			end
			
			// Entidades contabeis
			//aRet := WS10Regras( cContrato, cRevisao, cAcnID, cProduto, cRole )
      		CONOUT('Consultando CNF  (309) Gerame -> ' + cGeraMe + ' com contrato = ' + cContrato )
			aRet := WS10Regras( cContrato, cRevisao, cAcnIDOri, cProduto, cRole,cCliente )
			
			cQuery := " SELECT CNF_DTAINI,"
			cQuery += "        CNF_DTAFIM,"
			cQuery += "        CNF_PARCEL "
			cQuery += "   FROM " + RetSQLName("CNF") + " CNF"
			cQuery += "  WHERE CNF_FILIAL='" + xFilial("CNF") + "'"
			cQuery += "    AND CNF_CONTRA='" + cContrato + "'"
			cQuery += "    AND CNF_REVISA='" + cRevisao + "'"
			cQuery += "    AND CNF_NUMPLA='" +cPlanilha + "'"
			cQuery += "    AND '" + cDataWork + "' BETWEEN CNF_DTAINI AND CNF_DTAFIM"
			cQuery += "    AND CNF.D_E_L_E_T_=''"
					cnomSQL:="ecom010_CNF"+fWTIMESTAMP(1)"
					MemoWrite("\"+cNomSql+".sql",cQuery)
			dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T. )
			
			If ( cAliasQry )->(EOF())
				( cAliasQry )->( dbCloseArea() )   
		
				cQuery := " SELECT TOP 1 CNF_DTAINI,"
				cQuery += "        CNF_DTAFIM,"
				cQuery += "        CNF_PARCEL "
				cQuery += "   FROM " + RetSQLName("CNF") + " CNF"
				cQuery += "  WHERE CNF_FILIAL='" + xFilial("CNF") + "'"
				cQuery += "    AND CNF_CONTRA='" + cContrato + "'"
				cQuery += "    AND CNF_REVISA='" + cRevisao + "'"
				cQuery += "    AND CNF_NUMPLA='" +cPlanilha + "'"
				cQuery += "    AND CNF.D_E_L_E_T_=''"
				cQuery += "    ORDER BY CNF_PARCEL DESC "
					cnomSQL:="ecom010_CNF_semDatawork_"+fWTIMESTAMP(1)"
					MemoWrite("\"+cNomSql+".sql",cQuery)
				
				dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T. )
			
			
				cDtIni := ( cAliasQry )->CNF_DTAINI
				cDtFim := ( cAliasQry )->CNF_DTAFIM  
				cParcel:= ( cAliasQry )->CNF_PARCEL    //POR ENQUANTO NAO USO PARA NADA
			else
				cDtIni := ( cAliasQry )->CNF_DTAINI
				cDtFim := ( cAliasQry )->CNF_DTAFIM  
				cParcel:= ( cAliasQry )->CNF_PARCEL    //POR ENQUANTO NAO USO PARA NADA
			

			END
						
			( cAliasQry )->( dbCloseArea() )
			
			// Gravacao da tabela SZ2
			// Caso haja o worklog na tabela SZ2, faz a alteracao, se nao, faz a inclusao
			dbSelectArea("SZ2")
			dbSetOrder(1) // Z2_FILIAL + Z2_WORKLOG
      		CONOUT('Consultando SZ2 Fil+Worklog (362) Gerame -> ' +xFilial("SZ2") + PadR( cWorklog,TamSX3("Z2_WORKLOG")[1] ) )
			If dbSeek( xFilial("SZ2") + PadR( cWorklog,TamSX3("Z2_WORKLOG")[1] ) )
          		CONOUT('Consultando SZ2 achou !')
				
				// Verifica se o contrato ja foi medido
				If Empty( SZ2->Z2_MEDICAO )
					lMedido := .F.
					lGrava	:= .F.
				EndIf
				
			Else
          		CONOUT('Consultando SZ2 NAO achou !')
				lMedido := .F.
				lGrava	:= .T.
			EndIf
			
			If !lMedido
				
				If !lGrava //alteracao
					//totaliza na CNB todas as horas executadas
          		CONOUT('ALTERANDO  SZ2 382 - ! HrsRealiz')
					HrsRealiz(SZ2->Z2_CONTRAT,SZ2->Z2_REVISA,SZ2->Z2_PLANILH,SZ2->Z2_PROMED,SZ2->Z2_HORAS*(-1), SZ2->Z2_MASTER )
				End

				RecLock("SZ2",lGrava) // Inclui
				
				SZ2->Z2_FILIAL	:= xFilial("SZ2")
				SZ2->Z2_PRODUTO	:= cProduto
				SZ2->Z2_ROLE	:= cRole
				SZ2->Z2_ONCALL	:= cOnCall
				SZ2->Z2_HORAS	:= nHoras
				SZ2->Z2_DATA	:= SToD(cDataWork)
				SZ2->Z2_CLIENTE	:= cCliente
				SZ2->Z2_LOJA	:= cLoja
				SZ2->Z2_CONTRAT	:= cContrato
				SZ2->Z2_REVISA	:= cRevisao
				SZ2->Z2_WORKLOG	:= cWorklog
				SZ2->Z2_CATCODE	:= cCatCode
				SZ2->Z2_GERAME	:= cGeraMe
				SZ2->Z2_USERID	:= cUsuario
				SZ2->Z2_DTENV	:= SToD(cDataEnv)
				SZ2->Z2_DTREC	:= Date()
				SZ2->Z2_PROMED	:= cProMed
				SZ2->Z2_DTINI	:= SToD(cDtIni)
				SZ2->Z2_DTFIM	:= SToD(cDtFim)
				SZ2->Z2_MASTER	:= cAcnIDOri
				SZ2->Z2_PLANILH := cPlanilha      
				
				SZ2->Z2_CC		:= aRet[CC]
				SZ2->Z2_CLASSE	:= aRet[CLASSE]
				SZ2->Z2_ITEM	:= aRet[ITEM]
				SZ2->Z2_EC05	:= aRet[EC05]
				SZ2->Z2_EC06	:= aRet[EC06]
				SZ2->Z2_EC07	:= aRet[EC07]
				SZ2->Z2_EC08	:= aRet[EC08]
				SZ2->Z2_EC09	:= aRet[EC09]
				SZ2->Z2_EC10	:= cAcnID
				SZ2->Z2_UNIDORC	:= aRet[UNIDORC]    
				SZ2->Z2_CLORCD  := aRet[CLORCDB] 
				SZ2->Z2_CLORCC  := aRet[CLORCCR] 
				SZ2->Z2_OPERC   := aRet[OPERC]
				SZ2->Z2_OPERD   := aRet[OPERD]
				SZ2->Z2_OPERC   := aRet[OPERC]
				
//#Define CLORCDB	09
//#Define CLORCCR 10
				
				MsUnLock()
				
				If Empty( cContrato )
			          		CONOUT('APOS - ALTERANDO  SZ2 432- ! Contrato vazio ')
		
					::SetResponse('{')
					::SetResponse('"Code": "2",')
					::SetResponse('"Message": "Inclusao/Alteracao concluida com sucesso. Contrato nao foi gravado pois nao foi encontrado."' )
					::SetResponse('}')
					
				Else
			          		CONOUT('APOS - ALTERANDO  SZ2 432- ! Com Contrato  ')
					
					::SetResponse('{')
					::SetResponse('"Code": "1",')
					::SetResponse('"Message": "Inclusao/Alteracao concluida com sucesso."' )
					::SetResponse('}')                                            
					
                    //grava nas worklogs a quantidade de horas que deve ser medido
					fGravaHrs(cContrato,cRevisao,cPlanilha,cProMed)
					//totaliza na CNB todas as horas executadas
					HrsRealiz(cContrato,cRevisao,cPlanilha,cProMed,nHoras,cAcnIDOri)
				EndIf
				
				
			Else
				
				::SetResponse('{')
				::SetResponse('"Code": "5",')
				::SetResponse('"Message": "Nao foi possivel alterar o Worklog ' + AllTrim(cWorklog) + ', pois o contrato referente ao mesmo ja foi medido."')
				::SetResponse('}')
				
			EndIf
			
		Else
			
			::SetResponse('{')
			::SetResponse('"Code": "4",')
			::SetResponse('"Message": "'+ cErro +'"')
			::SetResponse('}')
			
		EndIf
		
	EndIf
else
Conout("erro no DESEREALIZAR - ASsis - cError" + cError)	
EndIf

Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ DELETE   ³ Autor ³ Leandro Marquardt     ³ Data ³14/07/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para delecao dos Worklogs JIRA.                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ String Json                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente E-CORE                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSMETHOD DELETE WSRECEIVE Z2_WORKLOG WSSERVICE ECOM010

Local lOK		:= .T.
Local cMsg		:= ""
Local cZ2Fil	:= ""
Local cSeek		:= ""
Local cDataWork	:= ""

ConOut("EXECUTANDO DELETE WORKLOGS JIRA")
ConOut(::Z2_WORKLOG)

::SetContentType("application/json") // define o tipo de retorno do método

// Verifica se foi informado o parametro no link
If Empty( ::Z2_WORKLOG )
	
	::SetResponse('{')
	::SetResponse('"Code": "2",')
	::SetResponse('"Message": "Worklog ID nao informado. Nao foi possivel realizar a exclusao."')
	::SetResponse('}')
	
Else
	
	// Verifica se existe o registro informado
	dbSelectArea("SZ2")
	dbSetOrder(1) // Z2_FILIAL + Z2_WORKLOG
	
	If dbSeek( xFilial("SZ2") + PadR( ::Z2_WORKLOG,TamSX3("Z2_WORKLOG")[1] ) )
		
		// Verifica se contrato ja foi medido
		If Empty( SZ2->Z2_MEDICAO )
			cDelContra:=SZ2->Z2_CONTRAT  
			cDelRevisa:=SZ2->Z2_REVISA 
			cDelPla:=SZ2->Z2_PLANILH   
			cDelProMed:=SZ2->Z2_PROMED   
			nDelHoras:=SZ2->Z2_HORAS*(-1) 
			cDelMaster:=SZ2->Z2_MASTER
			
			RecLock( "SZ2",.F. )
			dbDelete()
			Msunlock()
			
			::SetResponse('{')
			::SetResponse('"Code": "1",')
			::SetResponse('"Message": "Worklog excluido com sucesso."')
			::SetResponse('}')
			
			//totaliza na CNB todas as horas executadas
			//HrsRealiz(SZ2->Z2_CONTRAT,SZ2->Z2_REVISA,SZ2->Z2_PLANILH,SZ2->Z2_PROMED,SZ2->Z2_HORAS*(-1) )

            //grava nas worklogs a quantidade de horas que deve ser medido
			fGravaHrs(cDelContra,cDelRevisa,cDelPla,cDelProMed)
			//totaliza na CNB todas as horas executadas
			HrsRealiz(cDelContra,cDelRevisa,cDelPla,cDelProMed,nDelHoras,cDelMaster)
			
		Else
			
			::SetResponse('{')
			::SetResponse('"Code": "3",')
			::SetResponse('"Message": "Nao foi possivel excluir o Worklog ' + AllTrim(::Z2_WORKLOG) + ', pois o contrato referente ao mesmo ja foi medido."')
			::SetResponse('}')
			
		EndIf
		
	Else
		
		::SetResponse('{')
		::SetResponse('"Code": "4",')
		::SetResponse('"Message": "Worklog nao encontrado com o parametro informado."')
		::SetResponse('}')
		
	EndIf
	
EndIf

Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³WS10Regras³ Autor ³ Leandro Marquardt     ³ Data ³15/07/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Aplica regras para gravacao dos campos                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ WS10Regras( cExp01, cExpe02, cExp03, cExp04, cExp05 )      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Numero do contrato                                ³±±
±±³          ³ cExp02 - Revisao do contrato                               ³±±
±±³          ³ cExp03 - Account                                           ³±±
±±³          ³ cExp04 - Produto                                           ³±±
±±³          ³ cExp05 - Role                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array com os campos que serao gravados                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente E-CORE                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WS10Regras( cContrato, cRevisao, cAcnID, cProduto, cRole,cCliente )

Local nX			:= 0
Local nY			:= 0
Local cProdCNB		:= ""
Local cQuery		:= ""
Local cAliasCNB		:= GetNextAlias()
Local aRet			:= {}
Local aCampos		:= {}
Local aQuery		:= {}
Local lAchou		:= .F.
Local cProdMed		:=""

// Array com os campos que serao gravados nas tabelas CNB, SZ3 e SB1
aAdd(aCampos,{"CNB_CC"     ,"CNB_CLVL"       ,"CNB_ITEMCT"     ,"CNB_EC05DB"     ,"CNB_EC06DB"     ,"CNB_EC07DB"     ,"CNB_EC08DB"    ,"CNB_EC09DB"		,"CNB_CLORCD" 	,"CNB_CLORCC"	 ,"CNB_OPERC"	 ,"CNB_OPERC"    } )
aAdd(aCampos,{"SZ3->Z3_CC" ,"SZ3->Z3_CLVL"   ,"SZ3->Z3_ITEMCT" ,"SZ3->Z3_EC05DB" ,"SZ3->Z3_EC06DB" ,"SZ3->Z3_EC07DB" ,"SZ3->Z3_EC08DB","SZ3->Z3_EC09DB" ,"SZ3->Z3_CLORCD" ,"SZ3->Z3_CLORCC","SZ3->Z3_OPERC","SZ3->Z3_OPERD"} )
aAdd(aCampos,{"SB1->B1_CC" ,"SB1->B1_CLORCAM","SB1->B1_ITEMCC" ,"SB1->B1_EC05DB" ,"SB1->B1_EC06DB" ,"SB1->B1_EC07DB" ,"SB1->B1_EC08DB","SB1->B1_EC09DB" ,"SB1->B1_CLORCD" ,"SB1->B1_CLORCC","SB1->B1_OPERC","SB1->B1_OPERD"} )

For nX := 1 to Len( aCampos[1] )
	
	lAchou := .F.
	
	//1o nivel  - CONTRATO
	If !Empty( cContrato ) // Caso haja contrato
		
		aAdd( aQuery,cProduto )
		aAdd( aQuery,cRole )
		
		For nY := 1 to 2
			
			If !lAchou
				
				// Faz a busca pelo Role ou pelo Produto
				cQuery := " SELECT CNB_CC,"
				cQuery += "        CNB_CLVL,"
				cQuery += "        CNB_ITEMCT,"
				cQuery += "        CNB_EC05DB,"
				cQuery += "        CNB_EC06DB,"
				cQuery += "        CNB_EC07DB,"
				cQuery += "        CNB_EC08DB,"
				cQuery += "        CNB_EC09DB,"
				cQuery += "        CNB_CLORCD,"
				cQuery += "        CNB_CLORCC,"
				cQuery += "        CNB_OPERC,"
				cQuery += "        CNB_PRODUT,"
				cQuery += "        CNB_OPERD"
				cQuery += "  FROM " + RetSQLName("CNB")
				cQuery += " WHERE CNB_FILIAL  = '" + xFilial("CNB") + "'"
				cQuery += "   AND CNB_CONTRA  = '" + cContrato + "'"
				cQuery += "   AND CNB_REVISA  = '" + cRevisao + "'"
				cQuery += "   AND CNB_PRODUT  = '" + aQuery[nY] + "'"
				cQuery += "   AND D_E_L_E_T_ <> '*'"
				cQuery := ChangeQuery( cQuery )
				dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCNB,.F.,.T. )
				
				IF !EOF()
					cProdMed:= (cAliasCNB )-> CNB_PRODUT
				END
				
				If !Empty( ( cAliasCNB )->&( aCampos[CNB,nX] ) ) // CNB->CNB_CC
					aAdd( aRet,( cAliasCNB )->&( aCampos[CNB,nX] ) )
					lAchou	:= .T.
				EndIf
				
				( cAliasCNB )->( dbCloseArea() )
				
			EndIf
			
		Next nY
		
		//2o nivel - ACCOUNT ID
		If !lAchou // Se nao encontrou na CNB, procura na SZ3
			
			dbSelectArea("SZ3")
			dbSetOrder(1)
			If dbSeek( xFilial("SZ3") + PadR( cAcnID,TamSX3("Z3_CODIGO")[1] ) )
				
				If !Empty( &(aCampos[SZ3,nX]) ) // SZ3->Z3_CC
					aAdd( aRet,&(aCampos[SZ3,nX]) )
					lAchou	:= .T.
				EndIf
				
			EndIf
			
		EndIf
		
		//3o nivel 
		If !lAchou .and.!empty(cProdMed) // Se nao encontrou na SZ3, procura na SB1 DO PRODUTO DA MEDICAO
			
			dbSelectArea("SB1")
			dbSetOrder(1)
			
			If dbSeek( xFilial("SB1") + PadR( cProdMed,TamSX3("B1_COD")[1] ) )
				
				If !Empty( &(aCampos[SB1,nX]) ) // SB1->B1_CC
					aAdd( aRet,&(aCampos[SB1,nX]) )
					lAchou	:= .T.
				EndIf
				
			EndIf
			
		EndIf
		//--------------------------------------------------------
		//4o nivel 
		//--------------------------------------------------------
		If !lAchou // Se nao encontrou na SZ3, procura na SB1
			
			dbSelectArea("SB1")
			dbSetOrder(1)
			
			If dbSeek( xFilial("SB1") + PadR( cProduto,TamSX3("B1_COD")[1] ) )
				
				If !Empty( &(aCampos[SB1,nX]) ) // SB1->B1_CC
					aAdd( aRet,&(aCampos[SB1,nX]) )
					lAchou	:= .T.
				EndIf
				
			EndIf
			
		EndIf
		
	Else // NAO TEM CONTRATO INFORMADO
		
		//--------------------------------------------------------
		//2o nivel --ACCOUNT ID
		//--------------------------------------------------------
		dbSelectArea("SZ3")
		dbSetOrder(1)
		If dbSeek( xFilial("SZ3") + PadR( cAcnID,TamSX3("Z3_CODIGO")[1] ) )
			
			If !Empty( &(aCampos[SZ3,nX]) ) // SZ3->Z3_CC
				aAdd( aRet,&(aCampos[SZ3,nX]) )
				lAchou	:= .T.
			EndIf
			
		EndIf
		
	EndIf
	
	//--------------------------------------------------------
	//3o nivel -- PRODUTO (PESSOA - PROTHEUSITEMID)
	//--------------------------------------------------------
	If !lAchou // Se nao achou, procura na SB1
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		
		If dbSeek( xFilial("SB1") + PadR( cProduto,TamSX3("B1_COD")[1] ) )
			
			If !Empty( &(aCampos[SB1,nX]) ) // SB1->B1_CC
				aAdd( aRet,&(aCampos[SB1,nX]) )
				lAchou	:= .T.
			EndIf
			
		EndIf
		
	EndIf
	
	If !lAchou // Se nao encontrou nehum valor, adiciona uma string vazia
		aAdd( aRet,"" )
	EndIf
	
Next nX

Aadd(aRet,"") //unid orcamentaria
cUnidOrc:=Posicione("SA1",1,xFilial("SA1")+cCliente+"01","A1_UNIORC")
If Empty(cUnidOrc)
	
	dbSelectArea("SZ3")
	dbSetOrder(1)
	If dbSeek( xFilial("SZ3") + PadR( cAcnID,TamSX3("Z3_CODIGO")[1] ) )
		If !Empty(Z3_UNIDORC)
			cUnidOrc:=Z3_UNIDORC
		End
	EndIf
End
If Empty(cUnidOrc)
	cUnidOrc:=cCliente
End
aRet[UNIDORC]:=cUnidOrc   //pos 13

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³WS10Valida³ Autor ³ Leandro Marquardt     ³ Data ³15/07/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se existe no Protheus o account, produto e cliente³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ WS10Valida( cExp01, cExp02, cExp03 )                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Accoount                                          ³±±
±±³          ³ cExp02 - Produto                                           ³±±
±±³          ³ cExp03 - Cliente                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Variavel com erro, caso encontre                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente E-CORE                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WS10Valida( cAcnID, cProduto, cCliente )

Local cMsg := ""

// Valida Account
dbSelectArea("SZ3")
dbSetOrder(1)
If !dbSeek( xFilial("SZ3") + cAcnID )
	cMsg += "Account"
EndIf

// Valida Produto
dbSelectArea("SB1")
dbSetOrder(1)
If !dbSeek( xFilial("SB1") + cProduto )
	If Empty(cMsg)
		cMsg += "Produto"
	Else
		cMsg += "/Produto"
	EndIf
EndIf

// Valida Cliente
dbSelectArea("SA1")
dbSetOrder(1)
If !dbSeek( xFilial("SA1") + cCliente )
	If Empty(cMsg)
		cMsg += "Cliente"
	Else
		cMsg += "/Cliente"
	EndIf
EndIf

If !Empty(cMsg)
	cMsg += " nao encontrado."
EndIf

Return( cMsg )



//--------------------------------------------------------------
Static Function fGravaHrs(cContrato,cRevisa,cPlanilha,cProduto)
//---------------------------------------------------------------
Local aArea:=GetArea()
Local cTpCto:=Posicione("CN9",1,xFilial("CN9")+cContrato+cRevisa,"CN9_TPCTO")
Local cTpMed:=Posicione("CN1",1,xFilial("CN1")+cTpCto,"CN1_MEDTP")  
Local dDtaINIC:=CN9->CN9_DTINIT   
Local dDtaFimC:=If(CN9->CN9_DTECOR>CN9->CN9_DTFIM,CN9->CN9_DTECOR,CN9->CN9_DTFIM)
Local nLimCNB:=fCNBLIM(cContrato,cRevisa,cPlanilha,cProduto)
Local nLimCN9:=CN9->CN9_LIMITE
LOCAL dDtaINIP:=SZ2->Z2_DTINI    
LOCAL dDtaFimP:=SZ2->Z2_DTFIM     
Local nHrsAMedir:=SZ2->Z2_HORAS   
lOCAL lGrava:=.t.   
Local nLimite:=0
If nLimCN9<>0
	nLimite:=nLimCN9
	cProduto:=""
Endif
if nLimCNB<>0
	nLimite:=nLimCNB 
End                 

IF cTpMed=='1'  //HOURLY - DEDICATED RESOURCE

ELSEIF cTpMed=='2'//     	MONTHLY - DEDICATED RESOURCE  -atlassian -
	nHrsAMedir:=0

ELSEIF cTpMed=='3'//     	RECURRING + HOURLY -neogrid-   

	fUpdSz2(cContrato,cRevisa,cPlanilha,cProduto,dDtaINIP,dDtaFimP,nLimite,"1",cTpMed)  
	lGrava:=.F.
	
ELSEIF cTpMed=='4'//     	RECURRING - FIXED   

ELSEIF cTpMed=='5'//     	BUCKET OF HOURS WITHOUT CAP - sempre medir tudo o que for feito

ELSEIF cTpMed=='6'//     	BUCKET OF HOURS WITH CAP
	fUpdSz2(cContrato,cRevisa,cPlanilha,cProduto,dDtaINIC,dDtaFimC,nLimite,"2",cTpMed)  //1=cobra apos 2=cobra ate
	conout('limite ->>>'+str(nLimite,10,2))
	
	lGrava:=.F.

ELSEIF cTpMed=='7'//     	PROJECT - FIXED
	nHrsAMedir:=0

ELSEIF cTpMed=='8'//     	NON-REFUNDABLE RETAINER/HOURS  - vamos cobrar após o limite ter sido ultrapassado
	fUpdSz2(cContrato,cRevisa,cPlanilha,cProduto,dDtaINIC,dDtaFimC,nLimite,"1",cTpMed)  
	lGrava:=.F.

ELSEIF cTpMed=='9 '//    	NON-REFUNDABLE RETAINER/MONEY    - rever
	nHrsAMedir:=0

END
if lGrava
	RecLock("SZ2",.f.)
	SZ2->Z2_HRSMED:=nHrsAMedir
	msUnlock()
End
RestArea(aArea)
Return .t.
//-------------------------------------------------------------------------------------------------------
Static Function HrsRealiz(cContrato,cRevisa,cPlanilha,cProduto,nHoras,cMaster)
//-------------------------------------------------------------------------------------------------------

cQuery:=" UPDATE "+RetSqlName("CNB")
cQuery+=" SET CNB_HRREAL=CNB_HRREAL + "+Str(nHoras,11,7) 
cQuery+=" FROM "+RetSqlName("CN9")+" CN9 "
cQuery+=" WHERE"
cQuery+=" CNB_FILIAL  = '" + xFilial("CNB") + "'"
cQuery+=" AND CNB_CONTRA  = '"+cContrato+"'"
cQuery+=" AND CNB_REVISA  = '"+cRevisa+"'"
cQuery+=" AND CNB_FILIAL  = CN9_FILIAL "
cQuery+=" AND CNB_CONTRA  = CN9_NUMERO "
cQuery+=" AND CNB_REVISA  = CN9_REVISA "
cQuery+=" AND CNB_NUMERO  = '"+cPlanilha+"'"
cQuery+=" AND CNB_PRODUT  = '" + cProduto + "'"
IF !Empty(cMaster)
	cQuery+=" AND CN9_ACNID  = '" + cMaster + "'"
End	
cQuery+=" AND "+RetSqlName("CNB")+".D_E_L_E_T_ <> '*'"
cQuery+=" AND CN9.D_E_L_E_T_='' "

MemoWrite("\ecom010_1.sql",cQuery)

nRet:=TcSqlExec(cQuery)

cQuery:=" UPDATE "+RetSqlName("CNB")
cQuery+=" SET CNB_HRSALD = CASE WHEN CNB_HRREAL > CNB_QUANT THEN 0 ELSE CNB_QUANT-CNB_HRREAL END "
cQuery+=" WHERE"
cQuery+=" CNB_FILIAL  = '" + xFilial("CNB") + "'"
cQuery+=" AND CNB_CONTRA  = '"+cContrato+"'"
cQuery+=" AND CNB_REVISA  = '"+cRevisa+"'"
cQuery+=" AND CNB_NUMERO  = '"+cPlanilha+"'"
cQuery+=" AND CNB_PRODUT  = '" + cProduto + "'"
cQuery+=" AND D_E_L_E_T_ <> '*'"

MemoWrite("\ecom010_2.sql",cQuery)

nRet:=TcSqlExec(cQuery)

REturn .t.

//-----------------------------------------------------------------------------------------------------
Static Function fUpdSZ2(cContrato,cRevisa,cPlanilha,cProduto,dDtaINI,dDtaFim,nLimite,cTipoLim,cTpMed)  
//-----------------------------------------------------------------------------------------------------
	Local cAliasQry	:= GetNextAlias()
	lOCAL AREA:=GETAREA() 
	Local nApontadas:=0  
	LOCAL nQtdMedir:=0
	Local nJaMed    :=0    
	Local lMedir   
	Local lFirst:=.F.
	Local nAuxLim:=0
	Local lZerar :=.F.
	
	If cTipoLim=='1' //medir apos limite
	Else
		lMedir:=.T. //medir ate chegar o limite
	End

	cQuery := " SELECT R_E_C_N_O_ RECSZ2 "
	cQuery += " FROM " + RetSQLName("SZ2") + " SZ2"
	cQuery += " WHERE Z2_FILIAL='" + xFilial("SZ2") + "'"
	cQuery += " AND Z2_CONTRAT='" + cContrato + "'"
	cQuery += " AND Z2_GERAME='1'" //MANOEL 4/2/17
	cQuery += " AND Z2_REVISA='" + cRevisa + "'"
	If !Empty(cProduto)
		cQuery += " AND Z2_PROMED='" + cProduto + "'"
	End                     
	cQuery += " AND (Z2_PLANILH='" + cPlanilha + "' OR Z2_PLANILH='')"
	cQuery += " AND Z2_DATA BETWEEN '"+DTOS(dDtaINI)+"' AND '"+dtos(dDtaFim)+"'"
	cQuery += " AND SZ2.D_E_L_E_T_=''"
	cQuery += " ORDER BY Z2_DATA,Z2_WORKLOG "
	
	MemoWrite("\ecom010_3x.sql",cQuery)
	
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T. )
	dbSelectArea(cAliasQry)   
	While !eof()	   
		dbSelectArea("SZ2")
		dbGoTo(	( cAliasQry )-> RECSZ2 )
		
		nAuxLim+=SZ2->Z2_HORAS
		
		If cTipoLim =="1" //marcar as WL apos ultrapassado o limite
		
			If nAuxLim>nLimite
				nQtdAMedir:= nAuxLim- nLimite-nJaMed 
				nJaMed    += nQtdAMedir
			Elseif nAuxLim<=nLimite       
				nQtdAMedir:= 0
			End
			
		ElseIf cTipoLim =="2"//marcar as WL ate ultrapassado o limite
			
			If lZerar       
				nQtdAMedir:=0
			else
				If nAuxLim > nLimite  
					nQtdAMedir:=nAuxLim - nLimite  
					lZerar    :=.T.
				else
					nQtdAMedir:=SZ2->Z2_HORAS
				end
			End
				
			/*nAuxLim2:=nAuxLim-SZ2->Z2_HORAS
			
			If nAuxLim2>nLimite
				nQtdAMedir:= 0
			Else 
			
				If nAuxLim>nLimite
					nQtdAMedir:=SZ2->Z2_HORAS - (nAuxLim2-nLimite)	
				Else                         
					nQtdAMedir:=SZ2->Z2_HORAS
				End
			End*/
		end     
		RecLock("SZ2",.f.)
		SZ2->Z2_HRSMED:=nQtdAMedir
		MSUNLOCK()

		//CONOUT('GRAVANDO CONTRA '+cContrato+" "+str(nAuxLim,15,6)+" LIMITE "+str(nLimite,15,6)+' gravando '+str(nQtdAMedir,16,6)+' horas na wl a medir'+str(SZ2->Z2_HRSMED,15,6))
		
		dbSelectArea(cAliasQry)		
		dbSkip()
	End
	
	/*
	While !eof()	   
		dbSelectArea("SZ2")
		dbGoTo(	( cAliasQry )-> RECSZ2 )
		
		If cTipoLim =="1" //marcar as WL apos ultrapassado o limite
		
			nApontadas+=SZ2->Z2_HORAS
		
			If nApontadas>nLimite           
				If lFirst
					nQtdMedir:=SZ2->Z2_HORAS	
					lFirst:=.F.
				else
					nQtdMedir:=nApontadas - nLimite
					//lFirst:=.t.
				end            
			else
				nQtdMedir:=0
			End
			
		ElseIf cTipoLim =="2"//marcar as WL ate ultrapassado o limite
			nApontadas+=SZ2->Z2_HORAS
			
			If nApontadas<=nLimite
				nQtdMedir:=SZ2->Z2_HORAS	           
			
			Else
				If lFirst
					nQtdMedir:=nApontadas - nLimite
					lFirst:=.F.
				else
					nQtdMedir:=0
				end             
			End
		end      
		

		RecLock("SZ2",.f.)
		SZ2->Z2_HRSMED:=nQtdMedir
		MSUNLOCK()

		CONOUT('GRAVANDO CONTRA '+cContrato+"  PROD "+cProduto+" WL "+SZ2->Z2_WORKLOG+" "+str(nApontadas,15,6)+" LIMITE "+str(nLimite,15,6)+' gravando '+str(nQtdMedir,16,6)+' horas a med (antes)'+str(SZ2->Z2_HRSMED,15,6))
		
		dbSelectArea(cAliasQry)		
		dbSkip()
	End
	*/
	
	( cAliasQry )->( dbCloseArea() )
	
	RESTAREA(AREA)			
Return 				



Static Function fCNBLIM(cContrato,cRevisa,cPlanilha,cProduto)  
Local aArea:=GETAREA()
Local nLim:=0
cQuery:=" SELECT CNB_LIMITE FROM "+RetSqlName("CNB")
cQuery+=" WHERE"
cQuery+=" CNB_FILIAL  = '" + xFilial("CNB") + "'"
cQuery+=" AND CNB_CONTRA  = '"+cContrato+"'"
cQuery+=" AND CNB_REVISA  = '"+cRevisa+"'"
cQuery+=" AND CNB_NUMERO  = '"+cPlanilha+"'"
cQuery+=" AND CNB_PRODUT  = '" + cProduto + "'"
cQuery+=" AND D_E_L_E_T_ <> '*'"

dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),"TRBCNB",.F.,.T. )
dbSelectArea("TRBCNB")      
nLim:=TRBCNB->CNB_LIMITE
dbCloseArea()
RestArea(aArea)

Return nLim
