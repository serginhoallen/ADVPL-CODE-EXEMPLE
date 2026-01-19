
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

user function MA280FIM

local dData   := ParamIxb
local cGetFil := cFilant //cEmpant

//Alert(dData)

//verificando se a data esta preenchida
	If !Empty(dData) 
    //Alert('entrou no envio de email')
//Utilizando parte do codigo do Machado para envio de email (adaptado)
                //--------------------------------------------------------- 
                // Leef - Machado - 17/09/21 - Chamado 56249
                // envia email
                msg:="<html>NOTIFICACAO DE DATA DE VIRADA DE SALDOS MV_ULMES<br><br>"
                msg+=" EM..........: "+dtoc(date())+" as "+time()+"<br>"
                msg+=" Usuario.....: "+retcodusr()+"-"+usrRetName(retcodusr())+"<br>"
                msg+=" PERIODO  ...: "+cvaltochar(dData)+"<br>"
                msg+=" Na Filial...: "+cGetFil+"<br>"+"<br>"

                   msg+=" ATUALIZADA VIRADA DE SALDOS "+"<br><br>"


                msg+="</html>"
                vDest:="alt.parametros@utcleaf.com.br"
                // LF_EMAILTO email para envio
                //vdest:= getmv("LF_EMAILTO")
                _aArq := {}
	            pTit  := "Notificacao de Virada de Saldos MV_ULMES"
	            _cFrom:= getmv("MV_RELFROM")
                u_dz_enmail(msg,pTit,vDest,,,_aArq,_cFrom)	
                //--------------------------------------------------------- 

    Endif 





Return
