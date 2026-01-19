#include "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE "RWMAKE.CH"
#Define  CRLF Chr(13)+Chr(10)
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                                    ##
// ------------------------------------------------------------------------------- ##
// Referencia: RDCarga.PRW                                                         ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | DANIEL ASSIS                                      ##
// Data......: 04/01/2021                                                          ##
// Objetivo..: Filtro com Browser  dos contatos marcados para envio Empresa de API ##
//           : Podendo desmarcar, e confirma e envio, retona com os contatos       ##
//           : enviados e registrados por email e apos os contatos negados.        ##
// ##################################################################################

User function RDLEVA()
	Local lRet

	Private cCadastro := "Cliente para RD Station "
	Private cPerg     := "RDLEVA"
	Private cMark     := GetMark()
	Private oDlgCan
	Private oTable
	Private oMark
	Private aCamp
	Private aCores

	ValidPerg()

	If Pergunte(cPerg, .T.)
		Processa( {|| (lRet := STRUCTCRIA()) }, "Aguarde...", "Buscando Clientes...", .F. )
		If lRet
			TELAMRD()
		EndIF
	EndIf
Return



User Function RDCLILEG()
	Local aLegenda := {}
	Aadd(aLegenda, {"BR_VERDE"    , "Registrado RD Station"})  // S5
	Aadd(aLegenda, {"BR_VERMELHO" , "Não Enviado para RD"}) // S2
	BrwLegenda(cCadastro, "Legenda", aLegenda)
Return Nil


User Function RDTCLI(oTabela, cAlias)
	Local aFields := {}
	oTabela := FWTemporaryTable():New(cAlias, /*aFields*/)
	aAdd(aFields, {"OK"    , "C", 02                      , 0})
	aAdd(aFields, {"FILIAL", "C", TamSX3("A1_FILIAL")[1]  , 0})
	aAdd(aFields, {"EMAIL"  , "C", 50 , 0}) // Assis 17/03/21 - Usei Tamanho 25 porque o tamanho do campo A1_EMAIL é muito grande (custom)
	aAdd(aFields, {"CNPJ"  , "C", TamSX3("A1_CGC")[1] , 0})
	aAdd(aFields, {"CLIENT", "C", TamSX3("A1_COD")[1] , 0})
	//aAdd(aFields, {"NOMEC" , "C", TamSX3("A1_CONTATO")[1]    , 0})conforme solicitação do cliente/ alteração de campo para A1_CONTATO
	aAdd(aFields, {"NOMEC" , "C", TamSX3("A1_CONTATO")[1]    , 0})
	aAdd(aFields, {"UUID" , "C", TamSX3("A1_RD_UUID")[1]    , 0})
	aAdd(aFields, {"RECNO" , "N", 7   , 0})
	oTabela:SetFields(aFields)
	oTabela:AddIndex("01", {"FILIAL", "CNPJ", "CLIENT"} )
	oTabela:Create()
Return


Static Function STRUCTCRIA()
	Local cNextTrb   := GetNextAlias()
	Local lRet       := .F.
	Local aNoMails := {} // Assis em 17/03/21 
	Local xNx  // Assis em 17/03/21 
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cSQLDados()), cNextTrb, .F., .T.)
	If (cNextTrb)->(EOF())
		Aviso(cCadastro, "Não encontrado dados para Envio.", {"OK"}, 3)
		(cNextTrb)->(DBCloseArea())
		Return lRet
	EndIf
	aNoMails := U_CatNMl() // Assis em 17/03/21 
	ProcRegua((cNextTrb)->(LASTREC()))
	U_RDTCLI(@oTable, "TRDCLI") // Montagem da Tela
	(cNextTrb)->(DbGotop())
	While !(cNextTrb)->(EOF())
		IncProc()
		aEmail := Separa((cNextTrb)->A1_EMAIL ,";",.T.)   // Assis em 17/03/21
		For xNx:=1 to len(aEmail)   // Assis em 17/03/21
			cEmail := aEmail[xNx]   // Assis em 17/03/21 
			if  !U_CPnoMail(aNoMails, cEmail) // Assis em 17/03/21 
				RecLock("TRDCLI",.T.)
				TRDCLI->OK      := cMark
				TRDCLI->FILIAL  := (cNextTrb)->A1_FILIAL
				TRDCLI->CNPJ    := (cNextTrb)->A1_CGC
				TRDCLI->CLIENT  := (cNextTrb)->A1_COD
				TRDCLI->NOMEC   := (cNextTrb)->A1_CONTATO//ALTERAÇÃO DE A1_NOME PARA A1_CONTATO 20/01/2020 aline
				TRDCLI->RECNO   := (cNextTrb)->RECNO
				TRDCLI->EMAIL   := cEmail
				TRDCLI->UUID    := (cNextTrb)->A1_RD_UUID
				MsUnlock()
			endif // Assis em 17/03/21 
		Next xNx // Assis em 17/03/21 

		(cNextTrb)->(DbSkip())
	EndDo

	(cNextTrb)->(DBCloseArea()); lRet := .T.

Return lRet


Static Function TELAMRD()
	Local cEnviados := ""
	Local lRet       := .F.
	Local nOpca		 := 0
	Local aBotoes    := {}

	Private oSize    := NIL
	Private a3NDROW  := {}
	Private cErrRet  := ''

	CriaArrays()
	CriaSize()

	Aadd(aBotoes, {, {|| U_RDCLILEG()}, "Legenda", "Legenda"})
	Aadd(aBotoes, {, {|| U_RDMNT('TRDCLI->CLIENT')}, "Monitor Cliente", "Monitor Cliente"}) // esta no MonitTrans.prw


	DbSelectArea("TRDCLI")
	DbGotop()

	oDlgCan := MSDialog():New(oSize:aWindSize[1],oSize:aWindSize[2],oSize:aWindSize[3],oSize:aWindSize[4],cCadastro,,,.T.,,,,,,.T.,,,.T. )
	oMark   := MsSelect():New("TRDCLI","OK",,aCamp,,@cMark,{a3NDROW[1],a3NDROW[2],a3NDROW[3],a3NDROW[4]},,,,,aCores)

	oMark:bAval	:= {|| RegsOK(1)}

	oMark:oBrowse:lHasMark    := .T.
	oMark:oBrowse:lCanAllmark := .T.
	oMark:oBrowse:bAllMark    := {|| RegsOK(2)}

	oDlgCan:bInit := {|| EnchoiceBar(oDlgCan, {|| nOpca := 1, oDlgCan:End()}, {|| oDlgCan:End()}, , aBotoes)}
	oDlgCan:Activate(,,,.T.)
	cErrRet:=''
	If nOpca == 1
		Processa( {|| ENVIARD(@cEnviados,@cErrRet) }, "Aguarde...", "Enviando Clientes...", .F. )

		If !Empty(cEnviados)
			cEnviados :=  "Cliente enviados  " + CRLF + cEnviados + CRLF +  iif(len(alltrim(cErrRet))>0,"Com Problemas " + CRLF +  cErrRet,'')
			lRet := .T.
		Else
			cEnviados := "Nenhum Contato foi enviado " + CRLF + iif(len(alltrim(cErrRet))>0,"Com Problemas " + CRLF + cErrRet,'')
		EndIf
		Aviso(cCadastro, cEnviados, {"OK"}, 3)
	EndIf

	TRDCLI->(DbCloseArea())
	oTable:Delete()

Return lRet

Static Function ENVIARD(cEnviados,cErrRet)
	Local cAlias := "TRDCLI"
//	Local xNx   := 1   // Assis em 17/03/21  comentado 
	Local cRdRet := 'NOID'
	Local cHeaderRet
	Local cResponse
//	Local xNx2 :=1   // Assis em 17/03/21  comentado 
	Local EnvArea:= GetArea()
	Local wTipRet := ''
//	Private aNoMails := {} // Assis em 17/03/21  comentado 
//  aNoMails := U_CatNMl() // Assis em 17/03/21  comentado 
	DbSelectArea(cAlias)
	ProcRegua((cAlias)->(LASTREC()))
	(cAlias)->(DbGotop())
	aCab   :=  {;
		"cf_cnpj",;
		"name" ,;
		"personal_phone",;
		"cf_razao_social",;
		"country",;
		"state",;
		"city",;
		"cf_cep",;
		"cf_ddd",;
		"cf_data_da_ultima_compra",;
		"cf_data_da_primeira_compra",;
		"cf_gerente",;
		"cf_endereco",;
		"cf_complemento",;
		"cf_bairro"}
/*
     "email": "assis@leef.com.br",
    "name": "Assis",
    "job_title": "Analista deSistemas ",
    "uuid": "542837be-9073-4b24-b76e-8cb00e0a065e",
    "state": "RS",
    "city": "Porto Alegre",
    "personal_phone": "5193046539",
    "tags": [],
    "extra_emails": [],
    "legal_bases": [],
    "cf_setor": "setor",
    "cf_segmentos": "Comércio/Serviços",
    "cf_razao_social": "LEEF TECNOPLOGIA",
    "cf_pf_ou_pj": "Para mim",
    "cf_nome_fantasia": "LEEF",
    "cf_gerente": "JP",
    "cf_ddd": 51,
    "cf_data_de_cadastro": 267272,
    "cf_data_da_ultima_compra": 30122020,
    "cf_data_da_primeira_compra": 30012011,
    "cf_codigo_do_cliente": 555666,
    "cf_cep": 90550100,
    "cf_endereco": "rua cel. fei",
    "cf_contato": "Daniel",
    "cf_cnpj": "873873873873837837",
    "cf_bairro": "SAO JOAO"
*/

	Do While !(cAlias)->(Eof())
		IncProc()
		If IsMark("OK", cMark)
			DbSelectArea("SA1")
			dbGoTo((cAlias)->RECNO)
			cDono:= alltrim((POSICIONE("SA3",1,XFILIAL("SA3")+SA1->A1_VEND,"A3_EMAIL")))
			aDono:= Separa(cDono,";",.T.)
			if len(aDono)>1
				cDono:= alltrim(aDono[1])
			endif
			cUUID 	:= SA1->(A1_RD_UUID)
			cCod    := SA1->(A1_COD)
			cLoja 	:= SA1->(A1_LOJA)
			cNome   := Alltrim( FwNoAccent( SA1->A1_CONTATO ) )//ALTERAÇÃO DE A1_NOME PARA A1_CONTATO 20/01/2020 aline
			cNreduz := alltrim(SA1->A1_NREDUZ)
			cCgc    := SA1->A1_CGC
			cEst    := SA1->A1_EST
			cDdd	:= val(SA1->A1_DDD)
			cCep	:= val(strtran(SA1->A1_CEP,"/",""))
			cMun    := alltrim(SA1->A1_MUN)
			cPais := "Brasil"
			cEnd    := alltrim(FwNoAccent(SA1->A1_END))
			cTel    := SA1->A1_TEL
			cUltCom := val(strtran(dtoc(SA1->A1_ULTCOM),'/',''))
			cPriCom := val(strtran(dtoc(SA1->A1_PRICOM),'/',''))
			cGerente:= SA1->A1_OLDVEND
			cCompl 	:=SA1->A1_COMPLEM
			cBairro := SA1->A1_BAIRRO
			cEmail  := (cAlias)->EMAIL /*alltrim(SA1->A1_EMAIL)*/
			if len(alltrim(cEmail)) = 0  .or. alltrim(cUUID) <> ''
				cErrRet+= "Cliente "+cCod+"/"+cLoja
				if len(alltrim(cEmail))==0
					cErrRet+= ", não tem email no cadastro"
				endif
				if  alltrim(cUUID) <> ''
					cErrRet+= ", já está na RD Station(UUID)"
				endif
				cErrRet+= CRLF
				DbSelectArea(cAlias)
				(cAlias)->(DbSkip())
				loop
			endif
//			aEmail := Separa(cEmail,";",.T.)
			aLin   := {{cCgc, cNome, cTel,cNreduz, cPais, cEst, cMun,cCep,cDdd,cUltCom,cPriCom,cGerente,cEnd,cCompl,cBairro }}
// Campos Mapeados na RD Station ]
/*
	"cf_segmentos","cf_ddd","cf_data_da_ultima_compra","cf_data_da_primeira_compra","cf_cep,cf_gerente",;
	"cf_setor","cf_endereco","cf_complemento","cf_bairro"}
*/
			cRet := U_RDJSON( { aCab, aLin} ) // Função no RDAPI.PRW
			cStatus:="OK"
/*
			if len(alltrim(SA1->A1_RD_UUID))>0
				U_RDGETID(alltrim(SA1->A1_RD_UUID))   // Função no RDAPI.PRW 
			endif
*/			

			/*   // Assis em 17/03/21 
			if len(aEmail)>1
				For xNx:=1 to len(aEmail)
					cEmail:= aEmail[xNx]
					if  !U_CPnoMail(aNoMails, cEmail)    // Assis - 04/02/21 - Comprara se existe o email dentro  da Black List.
						lJaTem:=U_RDGET(cEmail)               // Função no RDAPI.PRW
						cRdRet:='NOID'
						cHeaderRet:=''
						if !lJaTem
							cRdRet:=U_RDGRAVA(cRet,cEmail,@cHeaderRet,@cResponse) // Função no RDAPI.PRW
							if  cRdRet <> 'NOID'
								if len(aDono)>1
									For xNx2:=1 to len(aDono)
										cDono:= alltrim(aDono[xNx2])
										if len(alltrim(cDono))>0 .and.  ("@"$cDono)
//								    		U_RDPUTID(cRdRet,cDono) // Função no RDAPI.PRW  - Registra Dono do Contato
										endif
									NExt xNx2
								else
									if len(alltrim(cDono))>0 .and.  ("@"$cDono)
// 							    		U_RDPUTID(cRdRet,cDono) // Função no RDAPI.PRW - Registra Dono do Contato
									endif
								ENDIF
								if RecLock("SA1", .F.)
									SA1->(A1_RD_UUID) := cRdRet
									MsunLock()
									cEnviados += cCod+'/'+cEmail + ","
								endif
								wTipRet:='OK'
							else
								wTipRet:=''
								cErrRet+= "Cliente "+cCod+'/'+cEmail+" não enviado." + CRLF
							endif
							u_GRVZRD(wTipRet ,cCod ,cRdRet,cEmail ,"C",DATE(),TIME(),left(U_TrataHD(cHeaderRet)[1,2],3),cHeaderRet,cRet,cResponse )
						else
							cErrRet+= "Cliente "+cCod+'/'+cEmail+" já registrado na RD Station." + CRLF
						endif
					else
						// 	tratar msg usuario
						cErrRet+= "Cliente "+cCod+'/'+cEmail+" em BlackList." + CRLF
					endif
				Next xNx
			else
				*/  // Assis em 17/03/21 
				lJaTem:=U_RDGET(cEmail) // Função no RDAPI.PRW
				cRdRet:='NOID'
				cHeaderRet:=''
				if !lJaTem
					cRdRet:=U_RDGRAVA(cRet,cEmail,@cHeaderRet,@cResponse) // Função no RDAPI.PRW
				endif
				if  cRdRet <> 'NOID'
					//  U_RDPUTID(cRdRet,cDono) // Função no RDAPI.PRW
					if RecLock("SA1", .F.)
						SA1->(A1_RD_UUID) := cRdRet
						MsunLock()
						cEnviados += cCod+'/'+cEmail + ","
					endif
					wTipRet:='OK'
					// u_GRVZRD("OK"  ,CcOD ,cRdRet,cEmail  ,"C",DATE(),TIME(),'200',cHeaderRet,cRet )
				else
					wTipRet:=''
					cErrRet+= "Cliente "+cCod+'/'+cEmail+" não enviado." + CRLF
				endif
				u_GRVZRD(wTipRet ,cCod ,'NOID',cEmail ,"C",DATE(),TIME(),left(U_TrataHD(cHeaderRet)[1,2],3),cHeaderRet,cRet,cResponse )
			// endif // Assis em 17/03/21 
		EndIf
		DbSelectArea(cAlias)
		(cAlias)->(dbSkip())
	EndDo
	restarea( EnvArea )
Return


Static Function cSQLDados()
	Local cQuery := ''
	cQuery := " Select SA1.A1_FILIAL, SA1.A1_CGC, SA1.A1_COD,SA1.A1_EMAIL,SA1.A1_CONTATO, SA1.A1_RD_UUID,SA1.R_E_C_N_O_ AS RECNO " + CRLF
	cQuery += " From " + RetSqlName("SA1") + " SA1 " + CRLF
	cQuery += " Where SA1.A1_COD Between '" + MV_PAR01 + "' And '" + MV_PAR02 + "' " + CRLF
	// cQuery += " And SA1.A1_FILIAL Between '" + MV_PAR03 + "' And '" + MV_PAR04 + "' " + CRLF
	cQuery += " And SA1.D_E_L_E_T_ <> '*' " + CRLF
	//memowrit("C:\temp\queryrdclient.txt",cQuery)
Return cQuery

Static Function ValidPerg()
	Local aPerg := {}

	aadd(aPerg, {'01','Do Cliente?'       ,''	,'','mv_ch01','C',06,0,,'G','','MV_PAR01','','','','','','','','','','','','','','SA1','S','','',''})
	aadd(aPerg, {'02','Ate o Cliente?'    ,''	,'','mv_ch02','C',06,0,,'G','','MV_PAR02','','','','','','','','','','','','','','SA1','S','','',''})
	aadd(aPerg, {'03','Cidade    ?'       ,''	,'','mv_ch03','C',15,0,,'G','','MV_PAR03','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'04','Ate a Cidade?'     ,''	,'','mv_ch04','C',15,0,,'G','','MV_PAR04','','','','','','','','','','','','','','','S','','',''})

	U_RDSX1(aPerg, cPerg)
Return

Static Function CriaArrays()
	aCamp := {}
	aAdd(aCamp, {"OK"    , , ""            ,                         })
	aAdd(aCamp, {"FILIAL", , "Filial"      , X3Picture("A1_FILIAL")  })
	aAdd(aCamp, {"EMAIL", , "E-mail"       , X3Picture("A1_EMAIL")  })
	aAdd(aCamp, {"CNPJ"  , , "Cnpj"        , X3Picture("A1_CGC")     })
	aAdd(aCamp, {"CLIENT", , "Cliente"     , X3Picture("A1_COD") })
	aAdd(aCamp, {"NOMEC" , , "Nome Cliente", X3Picture("A1_CONTATO")    })//ALTERAÇÃO DE A1_NOME PARA A1_CONTATO 20/01/2020 aline
	// aAdd(aCamp, {"RECNO" , , "Registro", '@9' })
	aCores := {}
	aAdd(aCores, {"AllTrim(TRDCLI->UUID) <> ''" , "BR_VERDE" })
	aAdd(aCores, {"AllTrim(TRDCLI->UUID) == ''" , "BR_VERMELHO"})
Return


Static Function CriaSize()
	oSize := FwDefSize():New(.T.)

	oSize:lLateral := .F.
	oSize:lProp := .T.
	oSize:AddObject("3NDROW", 100, 50, .T., .T.)
	oSize:Process()

	a3NDROW := {oSize:GetDimension("3NDROW","LININI"),;
		oSize:GetDimension("3NDROW","COLINI"),;
		oSize:GetDimension("3NDROW","LINEND"),;
		oSize:GetDimension("3NDROW","COLEND"),;
		oSize:GetDimension("3NDROW","XSIZE"),;
		oSize:GetDimension("3NDROW","YSIZE")}
Return

Static Function RegsOK(nOpc)
	Local nReg := TRDCLI->(Recno())

	DbSelectArea("TRDCLI")

	If nOpc == 1
		RecLock("TRDCLI",.F.)
		TRDCLI->OK := Iif(!IsMark("OK", cMark), cMark, "")
		MsUnlock()

	ElseIf nOpc == 2
		TRDCLI->(dbGoTop())

		Do While !TRDCLI->(Eof())
			RecLock("TRDCLI", .F.)
			TRDCLI->OK := Iif(!IsMark("OK", cMark), cMark, "")
			MsUnlock()

			TRDCLI->(dbSkip())
		EndDo
	EndIF

	TRDCLI->(DbGoto(nReg))
	oMark:oBrowse:Refresh(.T.)
Return





User function CatNMl
	Local aNoMail  :={}
	Local cArquivo := "\BLmail\rdemail.CSV"
	Local nHdl     :=  0
	Local cMsg     := ''
	If file(cArquivo)
		nHdl := fOpen(cArquivo)
		If nHdl == -1
			IF FERROR()== 516
				ALERT("Aquivo rdemail.CSV Aberto, Feche o arquivo.")
			EndIF
		EndIf
		//+---------------------------------------------------------------------+
		//| Verifica se foi possível abrir o arquivo                            |
		//+---------------------------------------------------------------------+
		If nHdl == -1
			cMsg := "O arquivo de nome "+cArquivo+" nao pode ser aberto! Verifique os parametros."
			MsgAlert(cMsg,"Atencao!")
			Return({})
		Endif

		//+---------------------------------------------------------------------+
		//| Posiciona no Inicio do Arquivo                                      |
		//+---------------------------------------------------------------------+
		FSEEK(nHdl,0,0)

		//+---------------------------------------------------------------------+
		//| Traz o Tamanho do Arquivo TXT                                       |
		//+---------------------------------------------------------------------+
		nTamArq:=FSEEK(nHdl,0,2)

		//+---------------------------------------------------------------------+
		//| Posicona novamemte no Inicio                                        |
		//+---------------------------------------------------------------------+
		FSEEK(nHdl,0,0)

		//+---------------------------------------------------------------------+
		//| Fecha o Arquivo                                                     |
		//+---------------------------------------------------------------------+
		fClose(nHdl)
		FT_FUse(cArquivo)  //abre o arquivo
		FT_FGOTOP()         //posiciona na primeira linha do arquivo
		nTamLinha := Len(FT_FREADLN()) //Ve o tamanho da linha
		FT_FGOTOP()

		//+---------------------------------------------------------------------+
		//| Verifica quantas linhas tem o arquivo                               |
		//+---------------------------------------------------------------------+
		nLinhas := nTamArq/nTamLinha

		ProcRegua(nLinhas)
		//+---------------------------------------------------------------------+
		//| Ler todo o arquivo enquanto não for o final dele                     |
		//+---------------------------------------------------------------------+
		nNume:=0
		While !FT_FEOF()
			nNume++
			clinha := FT_FREADLN()
			AADD(aNoMail,cLinha)
			FT_FSKIP()
		EndDo
		FT_FUse()
		fClose(nHdl)
	EndIf
Return(aNoMail)

User function CPnoMail(aNoMails, cOeMail)
	Local lRet := .F.
	Local ll   :=1
	for ll:=1 to len(aNoMails)
		if alltrim(aNoMails[ll])$alltrim(cOeMail)
			lRet:=.t.
			exit
		endif
	Next ll
Return(lRet)


