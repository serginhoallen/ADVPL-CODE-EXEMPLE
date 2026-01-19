#INCLUDE 'TOTVS.CH'
#INCLUDE 'RESTFUL.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ WSRH005  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao que adiciona a rota (ipServer)/rest/OP001 no		  ¦¦¦    
¦¦¦webservice, recebe o JSON e valida ele, apos validacao envia para      ¦¦¦ 
¦¦¦funcao OP002 que executa as operacoes de escrita no Protheus           ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


#DEFINE STR001 'Rota_AtualizarCadastro'

WSRESTFUL WSRH005 DESCRIPTION STR001 FORMAT APPLICATION_JSON

	WSMETHOD POST DESCRIPTION STR001 WSSYNTAX '/WSRH005'

END WSRESTFUL

WSMETHOD POST WSSERVICE WSRH005


	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)

	local gdFilial := ""         //Filial
	local cMatricula:= ""       //Matricula
	local cTentativa := ""      //Tentativa
	local cNumCarteira := ""    //Carteira Trabalho
	local cSerCarteira := ""    //Serie Carteira Trabalho
	local cRG := ""             //RG
	local cOrgEmi := ""         //Orgao Emissor
	local cEndereco := ""       //Endereco
	local cNumEnde := ""        //Numero Endereco
	local cCompEnde := ""       //Complemento de Endereco
	local cBairro := ""         //Bairro
	local cEstado := ""         //Estado
	local cMunicipio := ""      //Municipio
	local cCEP := ""            //CEP
	local cEmail := ""          //E-mail pessoal
	local cDDDCel := ""         //DDD Celular
	local cNumCel := ""         //Num Celular
	local DtAdmissao := StoD("")      //Dt Admissao
	local cJsonEnv := ""        //Json Envio
	local cJsonRet := ""        //Json Retorno
	local DtCriacao := date()       //Dt Criacao
	local cHrCriacao := time()      //Hr Criacao
	local cToken := ""          //Token
	local DtToken := StoD("")   //Dt Token
	local cHrToken := ""        //Hora Token
	local cConfirmacao := ""    //Confirmacao
	local cArquivo := ""        //ArquivoPdf
	local cEnviado := ""        //Confirmacao de envio
	local DtEnvio := StoD("")   //Dt Envio
	local cHrEnvio := ""        //Hr Envio
	local DtNascimento := StoD("")
	local cEndCompleto := ""

	local cCodIBGE := ""

	local cCorrecao := "0"
	local cDtCorre := StoD("")
	local cHrCorre := ""

	local oJson := Nil

	Local dBkpDt  := dDataBase

	local cCPF := ""

	Local lRet    := .T.

	Private	lMsErroAuto		:=	.F.
	Private	lMsHelpAuto		:=	.T.
	Private	lAutoErrNoFile	:=	.F.

	//Parametros
	Private lLogJson := GetMv("MV_XOPJSON",,.F.)//Habilita Log dos JSON integracao Open X Protheus
	private cDir := GetMV("MV_XENVDIR",,"\aditivos\") //Define o diretorio para salvar os PDFs

	//Verificar se o diretorio existe
	if !ExistDir( cDir, , .F. )
		if MakeDir( cDir, , .F. ) <> 0
			//Erro nao criou o diretorio
		endif
	endif

    /*Escrita do Log Principal*/
	u_GwLog(cDir + "WSRH005.log","Inicio do Programa WSRH005")

	::SetContentType("application/json")
	//cRequest recebe o conteudo do JSON
	cJsonEnv := ::GetContent()
	cJsonEnv := DecodeUTF8(cJsonEnv)
	/*Escrita do Log Principal*/
	u_GwLog(cDir + "WSRH005.log",cJsonEnv)

	If FWJsonDeserialize( cJsonEnv, @oJson )
		cCPF := alltrim(oJson:CPF)




		u_GwLog(cDir + "WSRH005.log","Inicio do Programa fInsere")

		cQuery := "SELECT " + cEoL
		cQuery += "SRA.RA_FILIAL " + cEoL
		cQuery += ",SRA.RA_MAT " + cEoL
		cQuery += ",SRA.RA_NOME " + cEoL
		cQuery += ",SRA.RA_ENDEREC " + cEoL
		cQuery += ",SRA.RA_NUMENDE " + cEoL
		cQuery += ",SRA.RA_COMPLEM " + cEoL
		cQuery += ",SRA.RA_BAIRRO " + cEoL
		cQuery += ",SRA.RA_MUNICIP " + cEoL
		cQuery += ",SRA.RA_ESTADO " + cEoL
		cQuery += ",SRA.RA_CEP " + cEoL
		cQuery += ",SRA.RA_NUMCP " + cEoL
		cQuery += ",SRA.RA_SERCP " + cEoL
		cQuery += ",SRA.RA_RG " + cEoL
		cQuery += ",SRA.RA_ORGEMRG " + cEoL
		cQuery += ",SRA.RA_CIC " + cEoL
		cQuery += ",SRA.RA_ADMISSA " + cEoL
		cQuery += ",SRA.RA_NASC"
		cQuery += ",SRA.RA_LOGRTP" + cEoL
		cQuery += ",SRA.RA_LOGRDSC" + cEoL
		cQuery += ",SRA.RA_LOGRNUM" + cEoL
		cQuery += ",SRA.RA_CODMUN" + cEoL
		cQuery += ",SRA.RA_EMAIL"
		cQuery += "FROM "+RetSqlName("SRA")+" SRA " + cEoL
		cQuery += "WHERE SRA.D_E_L_E_T_ <> '*'  " + cEoL
		cQuery += "AND SRA.RA_MSBLQL = '2' " + cEoL
		cQuery += "AND RA_CIC = '"+cCPF+"' " + cEoL

		u_GwLog(cDir + "WSRH005.log",cQuery)
		//MemoWrite("C:\temp\WSRH005_fInsere.txt",cQuery)

		cQuery := ChangeQuery(cQuery)

		if Select("XSRA") > 0
			XSRA->(DbCloseArea())
		endif

		TcQuery cQuery New Alias "XSRA"

		XSRA->(DbGoTop())


		if !XSRA->(EoF())

			gdFilial :=  XSRA->RA_FILIAL
			cMatricula := XSRA->RA_MAT
			cNome :=  XSRA->RA_NOME
			cEndereco := XSRA->RA_ENDEREC
			cNumEnde := XSRA->RA_NUMENDE
			cCompEnde := XSRA->RA_COMPLEM
			cBairro := XSRA->RA_BAIRRO
			cMunicipio := XSRA->RA_MUNICIP
			cEstado := XSRA->RA_ESTADO
			cCEP := XSRA->RA_CEP
			cNumCarteira := XSRA->RA_NUMCP
			cSerCarteira := XSRA->RA_SERCP
			cRG := XSRA->RA_RG
			cOrgEmi := XSRA->RA_ORGEMRG
			DtAdmissao := StoD(XSRA->RA_ADMISSA)
			DtNascimento := StoD(XSRA->RA_NASC)
			cLogTip := XSRA->RA_LOGRTP
			cLogDes := XSRA->RA_LOGRDSC
			cLogNu := XSRA->RA_LOGRNUM
			cCodMun := XSRA->RA_CODMUN
			cEmail := XSRA->RA_EMAIL


			cTentativa := getNextTentativa(cCPF)

			cEndCompleto :=  alltrim(cEndereco)+", "+iif(empty(cNumEnde),"SN",alltrim(cNumEnde))+", "+alltrim(cCompEnde);
				+ ", "+ alltrim(cBairro) +", "+alltrim(cMunicipio)+","+alltrim(cEstado)


			aEmpresa := FWSM0Util():GetSM0Data( "01" , gdFilial  )

			nPosNome := aScan(aEmpresa,{ |x| alltrim(x[1]) == "M0_NOMECOM"})
			nPosCNPJ := aScan(aEmpresa,{ |x| alltrim(x[1]) == "M0_CGC"})
			nPosEnd := aScan(aEmpresa,{ |x| alltrim(x[1]) == "M0_ENDENT"})
			nPosEndC  := aScan(aEmpresa,{ |x| alltrim(x[1]) == "M0_COMPENT"})
			nPosBairro  := aScan(aEmpresa,{ |x| alltrim(x[1]) == "M0_BAIRENT"})
			nPosMun := aScan(aEmpresa,{ |x| alltrim(x[1]) == "M0_CIDENT"})
			nPosEst := aScan(aEmpresa,{ |x| alltrim(x[1]) == "M0_ESTENT"})
			nPosCEP := aScan(aEmpresa,{ |x| alltrim(x[1]) == "M0_CEPENT"})

			EmpNome := aEmpresa[nPosNome][2]
			EmpCNPJ :=  aEmpresa[nPosCNPJ][2]
			EmpEnd :=  aEmpresa[nPosEnd][2]
			EmpEndC :=  aEmpresa[nPosEndC][2]
			EmpBairro := aEmpresa[nPosBairro][2]
			EmpMun := aEmpresa[nPosMun][2]
			EmpEst := aEmpresa[nPosEst][2]
			EmpCEP :=  aEmpresa[nPosCEP][2]
			EmpEndComp := alltrim(EmpEnd)+", "+iif(alltrim(EmpEndC) = alltrim(EmpBairro),'',alltrim(EmpEndC) + ", ")  + alltrim(EmpBairro) +", "+alltrim(EmpMun)+", "+alltrim(EmpEst)

			
			u_GwLog(cDir + "WSRH005.log",cJsonRet)

			Reclock("ZZP",.T.)

			ZZP->ZZP_FILIAL := gdFilial
			ZZP->ZZP_MAT := cMatricula
			ZZP->ZZP_CIC := cCpf
			ZZP->ZZP_TENTAT := cTentativa
			ZZP->ZZP_NOME := cNome
			ZZP->ZZP_NUMCP :=  cNumCarteira
			ZZP->ZZP_SERCP :=  cSerCarteira
			ZZP->ZZP_RG := cRG
			ZZP->ZZP_ORGEM := cOrgEmi
			ZZP->ZZP_ENDERE := cEndereco
			ZZP->ZZP_NUMEND := cNumEnde
			ZZP->ZZP_COMPLE := cCompEnde
			ZZP->ZZP_BAIRRO := cBairro
			ZZP->ZZP_ESTADO := cEstado
			ZZP->ZZP_MUNICI := cMunicipio
			ZZP->ZZP_CEP := cCEP
			ZZP->ZZP_EMAIL :=  cEmail
			ZZP->ZZP_DDDCEL := cDDDCel
			ZZP->ZZP_NUMCEL := cNumCel
			ZZP->ZZP_DTADMI := DtAdmissao
			ZZP->ZZP_DTNASC := DtNascimento
			ZZP->ZZP_JSENV := cJsonEnv
			ZZP->ZZP_JSRET := cJsonRet
			ZZP->ZZP_DATA := DtCriacao
			ZZP->ZZP_HORA :=  cHrCriacao
			ZZP->ZZP_TOKEN := cToken
			ZZP->ZZP_DTTOK := DtToken
			ZZP->ZZP_HRTOK := cHrToken
			ZZP->ZZP_CONF := cConfirmacao
			ZZP->ZZP_ARQUIV := cArquivo
			ZZP->ZZP_ENVIAD := cEnviado
			ZZP->ZZP_DTENV := DtEnvio
			ZZP->ZZP_HRENV := cHrEnvio
			/*ZZP->ZZP_LCORRE := cCorrecao
			ZZP->ZZP_DTCORR := cDtCorre
			ZZP->ZZP_HRCORR := cHrCorre*/
			ZZP->ZZP_LOGTP := cLogTip
			ZZP->ZZP_LOGDS := cLogDes
			ZZP->ZZP_LOGNU := cLogNu
			ZZP->ZZP_IBGE := cCodIBGE
			ZZP->ZZP_CODMUN := cCodMun
			ZZP->ZZP_ROTINA := 2
			msUnlock()

			cJsonRet := '{' + cEoL
			cJsonRet += '"sucesso": 0,'+ cEoL
			cJsonRet += '"empregadora":'+ cEoL
			cJsonRet += '[{'+ cEoL
			cJsonRet += '"empregadora":"' +EmpNome+'"'+ cEoL
			//cJsonRet += '"cnpj":"' +EmpCNPJ+'",'+ cEoL
			//cJsonRet += '"empendereco":"' +EmpEndComp+'",'+ cEoL
			//cJsonRet += '"cep":"' +EmpCEP+'"'+ cEoL
			cJsonRet += '}],'
			cJsonRet += '"empregado":' + cEoL
			cJsonRet += '[' + cEoL
			cJsonRet += '{' + cEoL
			cJsonRet += '"empregado":"'+ alltrim(cNome) +'",'+ cEoL
			cJsonRet += '"matricula":"'+ alltrim(cMatricula) +'",'+ cEoL
			//cJsonRet += '"endereco":"'+ alltrim(cEndCompleto) +'",'+ cEoL
			//cJsonRet += '"cep":"'+ alltrim(cCEP) +'",'+ cEoL
			//cJsonRet += '"ctps":"'+ alltrim(cNumCarteira) +'",'+ cEoL
			//cJsonRet += '"serctps":"'+ alltrim(cSerCarteira) +'",'+ cEoL
			//cJsonRet += '"rg":"'+ alltrim(cRG) +'",'+ cEoL
			//cJsonRet += '"orgemi":"'+ alltrim(cOrgEmi) +'",'+ cEoL
			cJsonRet += '"cpf":"'+ alltrim(cCpf) +'",'+ cEoL
			cJsonRet += '"dtadmis":"'+ substr(DtoS(DtAdmissao),1,4) +"-"+ substr(DtoS(DtAdmissao),5,2) + "-"+ substr(DtoS(DtAdmissao),7,2)+'",'+ cEoL
			cJsonRet += '"cdemail":"'+alltrim(cEmail) +'"'+ cEoL
			cJsonRet += '}' + cEoL
			cJsonRet += '],'
			cJsonRet += '"tentativa":"'+cTentativa+'",'+cEoL
			cJsonRet += '"token":"'+cValtoChar(ZZP->(RECNO())) +'"'+cEoL
			cJsonRet += '}'


		else
			cJsonRet := '{"sucesso": -1,"mensagem": "CPF nao encontrado"}'
		endif
	endif

	if lRet
		u_GwLog(cDir + "WSRH005.log","Finalizado importacao com sucesso!")
		::SetResponse(EncodeUtf8(cJsonRet))
		//::SetResponse(EncodeUtf8('{"errorCode":0,"errorMessage":"Operation completed successfully" }'))
		dDataBase := dBkpDt
	else
		EncodeUtf8((cError))
		SetRestFault(200, cError,.T.)
	endif

Return lRet




static function getNextTentativa(cCPF)
	local cTentativa := ""
	local tTentativa := ""

	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)


	cQuery := "SELECT max(convert(int,ZZP_TENTAT)) as ZZP_TENTAT " + cEoL
	cQuery += "FROM " +RetSqlName("ZZP")+ cEoL
	cQuery += "WHERE ZZP_CIC = '"+cCPF+"'" +cEoL
	cQuery += "AND ZZP_ROTINA = '2'"
	
	u_GwLog(cDir + "WSRH005.log",cQuery)


	cQuery := ChangeQuery(cQuery)

	if Select("XZZP") > 0
		XZZP->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZP"

	XZZP->(DbGoTop())


	if !XZZP->(EoF())
		tTentativa := cValToChar(XZZP->ZZP_TENTAT + 1)
		cTentativa := StrZero(val(tTentativa),3)
	else
		cTentativa := '001'
	endif

return cTentativa
