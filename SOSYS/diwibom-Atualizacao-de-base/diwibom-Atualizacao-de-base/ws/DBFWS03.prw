#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"

//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
//Â   EXEMPLO DE URL: http://localhost:8080/clientes/aURLParms[1]/aURLParms[2]         Â
//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
//Â - Essa função foi desenvolvida para retornar os clientes atraves do código do	   Â
//Â cliente + loja do cliente                                                          Â
//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
//Â - PARAMETROS 																	   Â
//Â - -------------------------------------------------------------------------------- Â
//Â - PARAMETRO 1 DA URI (É O CODIGO DO CLIENTE + LOJA )							   Â
//Â - PARAMETRO 2 DA URI (É O CODIGO DO ULTIMO REGISTRO RETORNADO {DEFAULT É 1} )      Â
//Â - -------------------------------------------------------------------------------- Â
//Â - OBS : 																		   Â
//Â 	   A CONSULTA RETORNARÁ NO MAX 500 REGISTROS POR VEZ, CASO NÃO SEJA INFORMADO  Â
//Â NENHUM PARAMETRO, A CONSULTA RETORNARA NAO RETORNARA NENHUM 					   Â
//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ


WSRESTFUL defeitos DESCRIPTION "Classe para os Defeitos

WSDATA count AS INTEGER
WSDATA startIndex AS INTEGER


WSMETHOD GET DESCRIPTION "Envia lista de defeitos" WSSYNTAX "/defeitos || /defeitos/{id}"

END WSRESTFUL

WSMETHOD GET WSRECEIVE startIndex, count WSSERVICE defeitos
	
	LOCAL 	i
	LOCAL   sQry   		:=  ""
	LOCAL 	RetProd  	:= 	{}
	
	//DEFINE O TIPO DE ROTORNO
	::SetContentType("application/json")
	cTmpAlias := GetNextAlias()	
	sQry  := ""
	sQry  += " Select * FROM "+ RetSqlName("TTB")+" WHERE D_E_L_E_T_ = '' and TTB_PRIORI > 0  "
	
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,sQry),cTmpAlias,.F.,.T.)
	
	Count to _nRec
	(cTmpAlias)->(dbgoTop())
	
	If _nRec > 0
		
		DEFAULT ::startIndex := 1
		
		::SetResponse('[')
		i:=1
		Do While !(cTmpAlias)->(EOF())
			
			
			If i > ::startIndex
				::SetResponse(',')
			EndIf
			
			
			sJson   :=''
			sJson 	+='{'
			sJson 	+='"codigo": "'+Alltrim((cTmpAlias)->TTB_CDSINT ) +'",'
			sJson 	+='"descricao": "'+Alltrim((cTmpAlias)->TTB_DESSIN ) +'",'
			sJson 	+='"prioridade": "'+Alltrim(str((cTmpAlias)->TTB_PRIORI) ) +'"'
			sJson 	+='}'
			
			::SetResponse( sJson )
			
			(cTmpAlias)->(DbSkip())
			i++
		Enddo
		::SetResponse(']')
	Else
		::SetResponse('{"cod_erro":101, "desc_erro":"Nenhum defeito encontrado"}')
	ENdif
	(cTmpAlias)->(DbCloseArea())
	
	
Return .T.


