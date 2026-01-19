#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"

#DEFINE DESATIVA           '4'

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fWLDAluno  ¦ Autor ¦ Joao Elso   ¦ Data ¦ 2018/08/29  	  ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Finalidade¦ Fonte para desativacao de aluno no WOLI	      			  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fWLDAluno(nOrigem)
	Local cURLBase := GetMV("MV_XWLDALU",,"")
	local cSJson := ""
	Local aHttpPost     := {}	
	local cRJson := ""
	Local cCodHttp      := ""
	local cError := ""

	local cQry := ""
	Local   cEoL         := chr(13)+chr(10)

	local cPerg := "fWLDAluno"
	local gwFilial := ""
	local gwMat := ""

	local oResponse

	/* SZW */
	Local cCodEmp   := ''
	Local cCodFil	:= ''
	Local cCargo	:= ''
	Local cMat		:= ''

	Local cFilialDe    	:= ""
	Local cFilialAte   	:= ""
	Local cMatriDe   	:= ""
	Local cMatriAte 	:= ""

	ValPer01(cPerg)

	if nOrigem == 1
		if ! Pergunte(cPerg,.T.)
			Return
		endif
		cFilialDe     	:= mv_par01
		cFilialAte    	:= mv_par02
		cMatriDe  	 	:= mv_par03
		cMatriAte   	:= mv_par04

		cQry :="SELECT    "+cEOL
		cQry+="RA_MAT "+cEOL
		cQry+=",RA_CIC "+cEOL
		cQry+=",RA_DEMISSA "+cEOL
		cQry+=" FROM "+RetSqlName("SRA")+" SRA "+cEOL
		cQry+=" WHERE SRA.D_E_L_E_T_ <> '*' "+cEOL	
		cQry+="	AND SRA.RA_FILIAL BETWEEN '"+cFilialDe+"' AND  '"+cFilialAte+"'"+cEOL
		cQry+="	AND SRA.RA_MAT BETWEEN '"+cMatriDe+"' AND '"+cMatriATE+"'"+cEOL
		cQry+="	AND SRA.RA_SITFOLH = 'D' " +cEOL 

		MemoWrite("C:\temp\fWLDAluno.txt",cQry)
		cQry := ChangeQuery(cQry)

		if Select("TRB") > 0
			TRB->(DbCloseArea())
		endif

		TcQuery cQry New Alias "TRB"

		dbSelectArea("TRB")
		TRB->(dbGoTop())

		lRet := ! TRB->(EOF()) 
		if !lRet
			MsgStop("Nenhum funcionario encontrado, por favor verifique os parametros.","Verifique os Parametros (fWLDAluno)")
		endif

		TcSetField("TRB","RA_DEMISSA","D",8,0)

		while !TRB->(EoF())
			if Empty(TRB->RA_MAT)
				AVISO( "Numero do Documento vazio (fWLDAluno)", "O parametro Numero do Documento esta vazio por favor verificar parametros da funcao fWLDAluno", {"Fechar"}, 1 )
				return
			endif

			cSJson := "{"
			cSJson += '"idLote": "-1",'
			cSJson += '"flFinaliza":"True",'	
			cSJson += '"lista":['
			cSJson += '{'
			cSJson +='"numDocIdentificacao":"'+alltrim(TRB->RA_CIC)+'",'
			cSJson +='"dataDemissao":"'+DtoC(TRB->RA_DEMISSA)+'" '
			cSJson +='}'
			cSJson += ']'
			cSJson += "}"

			aHttpPost  := u_PostJson(cURLBase,cSJson)
			cCodHttp   := aHttpPost[1]
			cRJson	   := aHttpPost[2]
			cError     := aHttpPost[3] 

			FWJsonDeserialize(cRJson,@oResponse)

			If "200" $ cCodHttp .AND. "OK" $ cError .AND. oResponse:QTDEERRO == 0
				lOk := .T.
				u_fGravaSZW( DESATIVA, cSJson ,cRJson, lOk, cCodEmp, cCodFil, cCargo, cMat)
			Else
				lOk := .F.
				u_fGravaSZW( DESATIVA, cSJson ,cError +cEoL+ U_fRetErro(cRJson), lOk, cCodEmp, cCodFil, cCargo, cMat)
			endif
			TRB->(DbSkip())
		enddo



	elseif nOrigem == 2
		gwDocumento := alltrim(SRA->RA_CIC)

		if SRG->RG_EFETIVA == 'S'
			gwDtDemi := SRG->RG_DATADEM
		endif

		cSJson := "{"
		cSJson += '"idLote": "-1",'
		cSJson += '"flFinaliza":"True",'	
		cSJson += '"lista":['
		cSJson += '{'
		cSJson +='"numDocIdentificacao":"'+gwDocumento+'",'
		cSJson +='"dataDemissao":"'+DtoC(gwDtDemi)+'" '
		cSJson +='}'
		cSJson += ']'
		cSJson += "}"

		aHttpPost  := u_PostJson(cURLBase,cSJson)
		cCodHttp   := aHttpPost[1]
		cRJson	   := aHttpPost[2]
		cError     := aHttpPost[3] 

		FWJsonDeserialize(cRJson,@oResponse)

		If "200" $ cCodHttp .AND. "OK" $ cError .AND. oResponse:QTDEERRO == 0
			lOk := .T.
			u_fGravaSZW( DESATIVA, cSJson ,cRJson, lOk, cCodEmp, cCodFil, cCargo, cMat)
			AVISO( "Enviado com sucesso (fWLDAluno)", "Foi enviado com sucesso para WOLI!", {"Fechar"}, 1 )

		Else
			lOk := .F.
			u_fGravaSZW( DESATIVA, cSJson ,cError +cEoL+ U_fRetErro(cRJson), lOk, cCodEmp, cCodFil, cCargo, cMat)
			AVISO( "Envio com erro (fWLDAluno)", "Nao foi possivel enviar para o WOLI" + iif( nOrigem == 2,", por favor verificar na rotina de integracao.","."), {"Fechar"}, 1 )

		endif

	endif

return


Static Function ValPer01(cPerg)
	cPerg 	:=	PADR(cPerg,10)

	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)


	u_xputSx1(     cPerg,"01","Filial De     ?","."     ,"."       ,"mv_CH1","C",02,0,0,"G","","SM0","","","MV_PAR01","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"02","Filial Ate    ?","."     ,"."       ,"mv_CH1","C",02,0,0,"G","","SM0","","","MV_PAR02","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"03","Matricula De  ?","."     ,"."       ,"mv_CH2","C",06,0,0,"G","","SRA","","","MV_PAR03","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"04","Matricula Ate ?","."     ,"."       ,"mv_CH2","C",06,0,0,"G","","SRA","","","MV_PAR04","","","","","","","","","","","","","","","","")


	dbSelectArea(_sAlias)

Return 