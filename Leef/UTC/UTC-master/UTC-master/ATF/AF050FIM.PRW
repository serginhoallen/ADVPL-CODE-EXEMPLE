
// ##################################################################################
// LEEF TECNOLOGIA                                                                 ##
// ------------------------------------------------------------------------------- ##
// Referencia: MA280FIM.PRW                                                      ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | JP                                                ##
// Data......: 18/05/2022                                                          ##
// Objetivo..: Enviar email com dados da Virada de saldos de estoque.              ##
//           :                                                                     ##
// #################################################

user function ATF050FIM

	//Local dUltDepr := Paramixb[1] //data recebida pelo GetNewPar("MV_ULTDEPR", STOD("19800101"))
	Local cMsg := "Ponto de entrada AF050FIM executado"
//Local dDataRet := "12/12/2014" //manipula a data recebida por parametro
	local cGetFil := cFilant //cEmpant




	If !Empty(dUltDepr)
		Alert(cMsg)
		//Alert('entrou no envio de email')
        //Utilizando parte do codigo do Machado para envio de email (adaptado)
		//---------------------------------------------------------
		// Leef - Machado - 17/09/21 - Chamado 56249
		// envia email
		msg:="<html>NOTIFICACAO DE DATA DE DEPRECIAÇÃO ALTERADA MV_ULTDEPR<br><br>"
		msg+=" EM..........: "+dtoc(date())+" as "+time()+"<br>"
		msg+=" Usuario.....: "+retcodusr()+"-"+usrRetName(retcodusr())+"<br>"
		msg+=" PERIODO  ...: "+cvaltochar(dUltDepr)+"<br>"
		msg+=" Na Filial...: "+cGetFil+"<br>"+"<br>"

		msg+=" ATUALIZADA DEPRECIAÇÃO "+"<br><br>"


		msg+="</html>"
		vDest:="alt.parametros@utcleaf.com.br"
		// LF_EMAILTO email para envio
		//vdest:= getmv("LF_EMAILTO")
		_aArq := {}
		pTit  := "Notificacao de Calculo de Depreciação"
		_cFrom:= getmv("MV_RELFROM")
		u_dz_enmail(msg,pTit,vDest,,,_aArq,_cFrom)
		//---------------------------------------------------------

	Endif


Return dUltDepr
