#INCLUDE "totvs.ch"
#INCLUDE "protheus.ch"                            
#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"


USER FUNCTION HDGFAT01(_Prod)
	Local aarea := getarea()
	cRet := _Prod
	dbSelectArea("SB1")
	SB1->(dbSetOrder(1))
	SB1->(MsSeek(xFilial("SB1") + _Prod))
	If Found()
		IF SB1->B1_TIPO == "PA"
			DbSelectArea("SG1")
			DbSetOrder(1)
			SG1->(MSseek(xFilial("SG1")+SB1->B1_COD))
			If ! Found()

				_cHtml := ''
				//_cHtml += '	<p><b>PRODUTO SEM ESTRUTURA</b><br><br>'
				_cHtml += '	O produto abaixo é um PA, está sendo incluido em um pedido e não possui estrutura Cadastrada! <br><br>'
				
				_cHtml += '<table border="1" width="100%" id="table9"'	
				_cHtml += '	<tr>'
				_cHtml += '		<td bgcolor="#FF1C1C"><b>Produto</b></td>'
				_cHtml += '	</tr>'
				_cHtml += '	<tr>'
				_cHtml += ' 	<td width="150">' + AllTrim(SB1->B1_COD) + "  -  " + AllTrim(SB1->B1_DESC) + '</td>'
				_cHtml += '	</tr>'
				_cHtml += '</table>'
				_para := AllTrim(GetMv("UV_PRODPA")) //"marcos.santin@dwtti.com.br"
				cSubject := "Produto sem Estrutura"
				Alert("O produto selecionado nao possui estrutura cadastrada, contate o setor de engenharia.")
				U_SendMail (_para, cSubject, _cHtml)
			EndIf
		ENDIF	
	EndiF
	RestArea(aarea)
RETURN(cRet)


