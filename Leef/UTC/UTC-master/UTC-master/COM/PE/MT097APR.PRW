
// ##################################################################################
// LEEF TECNOLOGIA                                                                 ##
// ------------------------------------------------------------------------------- ##
// Referencia: PE_MT097.PRW                                                      ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | JP                                                ##
// Data......: 18/04/2022                                                          ##
// Objetivo..: Enviar email com dados do pedido aprovado.                          ##
//           :                                                                     ##
// #################################################

User Function MT097APR

local cPedido := SC7->C7_NUM
local cGetFil := SC7->C7_FILIAL

//verificando se o pedido de compras está totalmente liberado
	If SC7->C7_CONAPRO = 'L'
//Utilizando parte do codigo do Machado para envio de email (adaptado)
                //--------------------------------------------------------- 
                // Leef - Machado - 17/09/21 - Chamado 56249
                // envia email
                msg:="<html>NOTIFICACAO DE APROVAÇÃO DE PEDIDO DE COMPRAS<br><br>"
                msg+=" EM..........: "+dtoc(date())+" as "+time()+"<br>"
                msg+=" Usuario.....: "+retcodusr()+"-"+usrRetName(retcodusr())+"<br>"
                msg+=" Pedido   ...: "+cPedido+"<br>"
                msg+=" Na Filial...: "+cGetFil+"<br>"+"<br>"

                   msg+=" LIBERADO "+"<br><br>"


                msg+="</html>"
                //vDest:="alt.parametros@utcleaf.com.br"
                // LF_EMAILTO email para envio
                vdest:= getmv("LF_EMAILTO")
                _aArq := {}
	            pTit  := "Notificacao de Aprovação de Pedido de Compras"
	            _cFrom:= getmv("MV_RELFROM")
                u_dz_enmail(msg,pTit,vDest,,,_aArq,_cFrom)	
                //--------------------------------------------------------- 

    Endif 
Return 
