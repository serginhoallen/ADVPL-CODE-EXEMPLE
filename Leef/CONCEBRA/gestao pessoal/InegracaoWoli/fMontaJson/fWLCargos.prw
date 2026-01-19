#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.ch"

#DEFINE CARGO           '1'

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fWLCargos  ¦ Autor ¦ Joao Elso   ¦ Data ¦ 2018/08/29  	  ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Finalidade¦ Fonte para integracao do cadastro de cargos no WOLI	      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User function fWLCargos()
	/*Query*/	
	local cQuery := ""
	Local   cEoL         := chr(13)+chr(10)
	/*HTTP*/
	Local cURLBase := GetMV("MV_XWLCARG",,"")
	local cSJson := ""
	Local aHttpPost     := {}	
	local cRJson := ""
	Local cCodHttp      := ""
	local cError := ""
	
	/* SZW */
	Local cCodEmp   := ''
	Local cCodFil	:= ''
	Local cCargo	:= ''
	Local cMat		:= ''

	Local oResponse

	if !Pergunte("WSGPE01A",.T.)
		Return
	endif
	

	cQuery := "SELECT SRJ.RJ_FUNCAO,SRJ.RJ_DESC" +cEoL
	cQuery += "FROM " +RetSQLName("SRJ")+ " SRJ " + cEoL
	cQuery += "WHERE SRJ.D_E_L_E_T_<> '*' " +cEoL
	cQuery += "AND SRJ.RJ_FUNCAO BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"+cEoL

	MemoWrite("C:\temp\fCargos.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("CARGOS") > 0
		CARGOS->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "CARGOS"

	dbSelectArea("CARGOS") 
	CARGOS->(dbGoTop())

	while CARGOS->(!EoF())
		cCargo := CARGOS->RJ_FUNCAO
		
		cSJson := '{'
		cSJson += '"idLote": -1,
		cSJson += '"flFinaliza":"True",'	
		cSJson += '"lista":['
		cSJson += '{'
		cSJson +='"Codigo":"'+alltrim(cCargo)+'",'
		cSJson +='"Nome":"'+ alltrim(CARGOS->RJ_DESC)+'"'
		cSJson +='}'
		cSJson += ']'
		cSJson += '}'

		aHttpPost		:= u_PostJson(cURLBase,cSJson)
		cCodHttp      := aHttpPost[1]
		cRJson		 := aHttpPost[2]
		cError := aHttpPost[3] 

		FWJsonDeserialize(cRJson,@oResponse)
		
		If "200" $ cCodHttp .AND. "OK" $ cError .AND. oResponse:QTDEERRO == 0
			lOk := .T.
			u_fGravaSZW( CARGO, cSJson ,cRJson, lOk, cCodEmp, cCodFil, cCargo, cMat)
		Else
			lOk := .F.
			u_fGravaSZW( CARGO, cSJson ,cError +cEoL+ U_fRetErro(cRJson), lOk, cCodEmp, cCodFil, cCargo, cMat)
		endif


		CARGOS->(DbSkip())
	enddo

return

