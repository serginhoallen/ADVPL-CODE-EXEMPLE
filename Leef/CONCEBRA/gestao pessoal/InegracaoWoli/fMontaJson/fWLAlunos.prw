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

user function fWLAlunos(nOrigem)//nOrigem 1 - Rotina WOLI; 2 - Ponto de Entrada
	
	local lRet := .T.
	Local cEoL := chr(13)+chr(10)
	/*HTTP*/
	Local cURLBase := GetMV("MV_XWLALUN",,"")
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

return


static function fCarregaSRA(nOrigem) //nOrigem 1 - Rotina WOLI; 2 - Ponto de Entrada
	/*Parametros */
	Local cFilialDe    	:= ""
	Local cFilialAte   	:= ""
	Local cMatriDe   	:= ""
	Local cMatriAte 	:= ""
	Local cFuncaoDe    	:= ""
	Local cFuncaoAte   	:= ""
	Local cCcDe			:= ""
	Local cCcAte		:= ""	
	Local cDepDe  		:= ""
	Local cDepAte 		:= ""		
	Local dDataDe	   	:= ""
	Local dDataAte		:= ""

	Local 	cSitFol := " ("
	Local 	cCateg   := " ("

	local I := 1

	local cQry := ""
	local cEOL := chr(13)+chr(10)

	if nOrigem == 1
		if ! Pergunte("WSGPE01C",.T.)
			Return
		endif

		cFilialDe     	:= mv_par01
		cFilialAte    	:= mv_par02
		cMatriDe  	 	:= mv_par03
		cMatriAte   	:= mv_par04
		cFuncaoDe     	:= mv_par05
		cFuncaoAte    	:= mv_par06
		cCcDe			:= mv_par07
		cCcAte			:= mv_par08	
		cDepDe  		:= mv_par09
		cDepAte 		:= mv_par10		
		dDataDe	    	:= DtoS(mv_par11)
		dDataAte	   	:= DtoS(mv_par12)

		For I := 1 To Len(AllTrim(mv_par13))
			cSitFol += "'"+SubSTr(mv_par13,I,1)+"'"
			If I <> Len(AllTrim(mv_par13))
				cSitFol += ","
			EndIf
		Next     
		cSitFol += ")"

		For I := 1 To Len(AllTrim(mv_par14))
			cCateg += "'"+SubSTr(mv_par14,I,1)+"'"
			If I <> Len(AllTrim(mv_par14))
				cCateg += ","
			EndIf
		Next         
		cCateg += ")"

	elseif nOrigem == 2 // SRA esta posicionado
		cFilialDe     	:= SRA->RA_FILIAL
		cFilialAte    	:= SRA->RA_FILIAL
		cMatriDe  	 	:= SRA->RA_MAT
		cMatriAte   	:= SRA->RA_MAT
		cFuncaoDe     	:= "     "
		cFuncaoAte    	:= "ZZZZZZ"
		cCcDe			:= "         "
		cCcAte			:= "ZZZZZZZZZ"
		cDepDe  		:= "      "
		cDepAte 		:= "ZZZZZZ"		
		dDataDe	    	:= SRA->RA_ADMISSA
		dDataAte	   	:= SRA->RA_ADMISSA	
		cSitFol			:= "(' ','A','D','F','T')"
		cCateg			:= "('A','C','D','E','G','H','I','J','M','P','S','T')"

	endif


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
	cQry+="		AND SRA.RA_ADMISSA BETWEEN '"+iif(nOrigem == 2,DtoS(dDataDe),dDataDe)+"' AND '"+iif(nOrigem == 2,DtoS(dDataAte),dDataAte)+"' "+cEOL
	cQry+="		AND SRA.RA_CC BETWEEN '"+cCcDe+"' AND '"+cCcAte+"'"+cEOL
	cQry+="		AND SRA.RA_DEPTO BETWEEN '"+cDepDe   +"' AND '"+cDepAte +"'"+cEOL 	

	if Len(cSitFol) > 4
		cQry+="		AND SRA.RA_SITFOLH IN "+cSitFol+" "+cEOL
	elseif ! MsgYesNo("Realmente deseja não filtrar por Situação?","SITUAÇAO NA FOLHA") 
		return
	endif   

	if Len(cCateg) > 4
		cQry+="		AND SRA.RA_CATFUNC IN "+cCateg+" "+cEOL
	elseif ! MsgYesNo("Realmente deseja não filtrar por Categoria?","CATEGORIA") 
		return
	endif		

	// ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO		
	cQry+= "  AND ( (SELECT COUNT(*) FROM "+RetSqlName("SRE")+" WHERE RE_MATP = RA_MAT AND D_E_L_E_T_ <> '*'  AND RE_EMPP = '"+cEmpAnt+"'   ) = 0 OR '"+cEmpAnt+"'+RA_FILIAL+RA_MAT IN  ( " 
	cQry+= "  	 SELECT TOP 1 LTRIM(RTRIM(RE_EMPP))+LTRIM(RTRIM(RE_FILIALP))+LTRIM(RTRIM(RE_MATP)) " 
	cQry+= "  	 FROM " +RetSqlName("SRE")+" SRE  "
	cQry+= " 	  WHERE RE_MATP = RA_MAT AND SRE.D_E_L_E_T_ <> '*' AND RE_EMPP = '"+cEmpAnt+"' "
	cQry+= "	  ORDER BY RE_DATA DESC )  ) "
	///FIM DA ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO	

	cQry+="ORDER BY SRA.RA_MAT"

	MemoWrite("C:\temp\fWLAlunos.txt",cQry)
	cQry := ChangeQuery(cQry)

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
		MsgStop("Nenhum funcionario encontrado, por favor verifique os parametros.","Verifique os Parametros (fWLAlunos)")
	endif

return lRet
