#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.ch"

#DEFINE ALUNO           '3'

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fWLAlunos  ¦ Autor ¦ Joao Elso   ¦ Data ¦ 2018/08/29  	  ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Finalidade¦ Fonte para integracao do cadastro de alunos no WOLI	      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function JobfWLAlun(nOrigem)
	
	//Preparando Ambiente
	Local _cEmp      := "01"
	Local _cFil      := "01"
	Local aTables    := {"SRA","SZW"}
	
	local lRet := .T.
	Local cEoL := chr(13)+chr(10)
	/*HTTP*/
	Local cURLBase := "http://apialuno.woli.com.br/api/AdmAluno/InsertEmLote"
	local cSJson := ""
	Local aHttpPost     := {}	
	local cRJson := ""
	Local cCodHttp      := ""
	local cError := ""
	local oResponse

	/* SZW */
	Local cCodEmp   := ''
	Local cCodFil	:= ''
	Local cCargo	:= ''
	Local cMat		:= ''

	default nOrigem := 1
	
	RpcSetType(3)      
	lRetEnv := RpcSetEnv(_cEmp,_cFil,,,'FAT',, aTables, , , ,  )
	
	/*Carrega tabela SRA*/
	lRet := fCarregaSRA(nOrigem)

	if !lRet
		return
	endif

	While  ! TRB->(EOF())

		cCodEmp:= cEmpAnt
		cCodFil:= TRB->RA_FILIAL 
		cCargo := TRB->RA_CODFUNC
		cMat   := TRB->RA_MAT

		cSJson := '{'
		cSJson += '"idLote": -1,
		cSJson += '"flFinaliza":"True",'	
		cSJson += '"lista":['
		cSJson += '{'

		/*Nome do aluno 	-255*/		cSJson += '"nome":"'+SubStr(AllTrim(TRB->RA_NOME),1,250)+'",'
		/*Cpf do aluno  	-255*/		cSJson += '"numDocIdentificacao":"'+SubStr(AllTrim(TRB->RA_CIC),1,11)+'",'					  
		/*RG do aluno   	-020*/		cSJson += '"rg":"' +SubStr(AllTrim(TRB->RA_RG),1,20)+'",'
		/*Endereço do aluno -255*/		cSJson += '"Endereco":"'+SubStr(AllTrim(TRB->RA_ENDEREC) + "," + AllTrim(TRB->RA_NUMENDE) + ", " +  AllTrim(TRB->RA_COMPLEM),1,250)+'",'
		/*Bairro do aluno	-255*/		cSJson += '"Bairro":"'+SubStr(AllTrim(TRB->RA_BAIRRO),1,100)+'",'
		/*Cidade do aluno	-255*/		cSJson += '"Cidade":"'+SubStr(AllTrim(TRB->RA_MUNICIP),1,50)+'",'
		/*Estado do aluno	-002*/		cSJson += '"Estado":"'+SubStr(AllTrim(TRB->RA_ESTADO),1,2)+'",'
		/*Cep do aluno		-010*/		cSJson += '"Cep":"'+SubStr(AllTrim(TRB->RA_CEP),1,10)+'",'
		/*Data Nascimento	-010*/		cSJson += '"dataNascimento":"'+DtoC(TRB->RA_NASC)+'",' 	//Formato dd/mm/aaaa
		/*Data Admissão 	-010*/		cSJson += '"dataAdmissao":"'+Dtoc(TRB->RA_ADMISSA)+'",' //formato dd/mm/aaaa
		/*Cód ext unidade	-050*/		cSJson += '"codExternoUnidade":"'+'1'+'",'
		/*Cód ext pai setor -050*/		cSJson += '"codExternoUnidadePai":"'+'2'+'",'
		/*Cód Ext cargo 	-050*/		cSJson += '"codExternoCargo":"'+AllTrim(TRB->RA_CODFUNC)+'",'
		/*Código matricula 	-050*/		cSJson += '"matricula":"'+SubStr(AllTrim(TRB->RA_MAT),1,10)+'",'
		/*Email do aluno 	-050*/		cSJson += '"Email":"'+SubStr(AllTrim(TRB->RA_EMAIL2),1,100)+'"'

		cSJson +='}'
		cSJson += ']'
		cSJson += '}'

		aHttpPost	:= u_PostJson(cURLBase,cSJson)
		cCodHttp    := aHttpPost[1]
		cRJson		:= aHttpPost[2]
		cError 		:= aHttpPost[3] 

		FWJsonDeserialize(cRJson,@oResponse)

		If "200" $ cCodHttp .AND. "OK" $ cError .AND. oResponse:QTDEERRO == 0
			lOk := .T.
			u_fGravaSZW( ALUNO, cSJson ,cRJson, lOk, cCodEmp, cCodFil, cCargo, cMat)
		Else
			lOk := .F.
			u_fGravaSZW( ALUNO, cSJson ,cError +cEoL+ U_fRetErro(cRJson), lOk, cCodEmp, cCodFil, cCargo, cMat)
		endif

		TRB->(DbSkip())
	enddo

	IF nOrigem = 3
		Reset Environment
	ENDIF 	

return


static function fCarregaSRA(nOrigem)
	/*Parametros */
	Local cFilialDe    	:= "  "
	Local cFilialAte   	:= "ZZ"
	Local cMatriDe   	:= "      "
	Local cMatriAte 	:= "ZZZZZZ"
	Local cFuncaoDe    	:= "      "
	Local cFuncaoAte   	:= "ZZZZZZ"
	Local cCcDe			:= "         "
	Local cCcAte		:= "ZZZZZZZZZ"	
	Local cDepDe  		:= "      "
	Local cDepAte 		:= "ZZZZZZ"			
	Local dDataDe	   	:= "20100101"
	Local dDataAte		:= "20491231"
	Local cSitFol		:= "(' ','A','D','F','T')"
	Local cCateg		:= "('A','C','D','E','G','H','I','J','M','P','S','T')"

	local cQry := ""
	local cEOL := chr(13)+chr(10)

	cQry+=" SELECT    "+cEOL
	cQry+="  RA_NOME "+cEOL
	cQry+="	,RA_ENDEREC "+cEOL
	cQry+="	,RA_NUMENDE "+cEOL
	cQry+="	,RA_COMPLEM "+cEOL 
	cQry+="	,RA_BAIRRO "+cEOL
	cQry+=" ,RA_MUNICIP "+cEOL
	cQry+="	,RA_ESTADO "+cEOL
	cQry+="	,RA_CEP "+cEOL
	cQry+="	,RA_DDDFONE "+cEOL
	cQry+="	,RA_TELEFON "+cEOL
	cQry+="	,RA_EMAIL2 "+cEOL
	cQry+="	,RA_RG "+cEOL
	cQry+="	,RA_MAT "+cEOL
	cQry+="	,RA_CODFUNC "+cEOL
	cQry+="	,RA_NACIONC "+cEOL
	cQry+="	,RA_FILIAL "+cEOL
	cQry+="	,RA_ADMISSA "+cEOL
	cQry+="	,RA_NASC "+cEOL
	cQry+="	,RA_CIC "+cEOL	
	cQry+=" ,RA_CODFUNC "+cEOL
	cQry+=" FROM "+RetSqlName("SRA")+" SRA "+cEOL
	cQry+=" WHERE SRA.D_E_L_E_T_ <> '*' "+cEOL	
	cQry+="		AND SRA.RA_FILIAL BETWEEN '"+cFilialDe+"' AND  '"+cFilialAte+"'"+cEOL
	cQry+="		AND SRA.RA_MAT BETWEEN '"+cMatriDe+"' AND '"+cMatriATE+"'"+cEOL
	cQry+="		AND SRA.RA_CODFUNC BETWEEN '"+cFuncaoDe+"' AND '"+cFuncaoAte+"'"+cEOL
	cQry+="		AND SRA.RA_ADMISSA BETWEEN '"+dDataDe+"' AND '"+dDataAte+"' "+cEOL
	cQry+="		AND SRA.RA_CC BETWEEN '"+cCcDe+"' AND '"+cCcAte+"'"+cEOL
	cQry+="		AND SRA.RA_DEPTO BETWEEN '"+cDepDe   +"' AND '"+cDepAte +"'"+cEOL 	

	if Len(cSitFol) > 4
		cQry+="		AND SRA.RA_SITFOLH IN "+cSitFol+" "+cEOL
	endif   

	if Len(cCateg) > 4
		cQry+="		AND SRA.RA_CATFUNC IN "+cCateg+" "+cEOL
	endif		

	// ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO		
	cQry+= "  AND ( (SELECT COUNT(*) FROM "+RetSqlName("SRE")+" WHERE RE_MATP = RA_MAT AND D_E_L_E_T_ <> '*'  AND RE_EMPP = '"+cEmpAnt+"'   ) = 0 OR '"+cEmpAnt+"'+RA_FILIAL+RA_MAT IN  ( " 
	cQry+= "  	 SELECT TOP 1 LTRIM(RTRIM(RE_EMPP))+LTRIM(RTRIM(RE_FILIALP))+LTRIM(RTRIM(RE_MATP)) " 
	cQry+= "  	 FROM " +RetSqlName("SRE")+" SRE  "
	cQry+= " 	  WHERE RE_MATP = RA_MAT AND SRE.D_E_L_E_T_ <> '*' AND RE_EMPP = '"+cEmpAnt+"' "
	cQry+= "	  ORDER BY RE_DATA DESC )  ) "
	///FIM DA ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO	

	cQry+="ORDER BY SRA.RA_MAT"

	//MemoWrite("C:\temp\fWLAlunos.txt",cQry)
	//cQry := ChangeQuery(cQry)

	if Select("TRB") > 0
		TRB->(DbCloseArea())
	endif

	TcQuery cQry New Alias "TRB"
	
	TcSetField("TRB","RA_ADMISSA","D",8,0)
	TcSetField("TRB","RA_NASC","D",8,0)	

	dbSelectArea("TRB")
	TRB->(dbGoTop())

	lRet := ! TRB->(EOF()) 
	if !lRet
		conout("Nenhum funcionario encontrado, por favor verifique os parametros.")
	endif

return lRet
