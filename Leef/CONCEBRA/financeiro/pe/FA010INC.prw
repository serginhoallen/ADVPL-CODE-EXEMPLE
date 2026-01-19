#include "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FA010INC º Autor ³ Diego Bueno       º Data ³  24/09/16    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de Entrada no Ok da inclusão da Natureza.            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Concebra                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


User Function FA010INC()
Local cHtml := ""
Local cEmail:= ""
Local aArea := GetArea()
Local cEOL  := chr(13) + chr(10)

if GetMV("MV_XFA010I",,.T.) .And. M->ED_TIPO == '2' .And. Empty(M->ED_CONTA) .And. Empty(M->ED_XCLACTB)

	DbSelectArea("SAN")
	SAN->(DbSetOrder(3))
	If SAN->(DbSeek(xFilial("SAN") + '999' )) // 999 é o evento customizado para cadastro de Naturezas 
		
		While ! SAN->(EOF()) .And. SAN->AN_FILIAL + SAN->AN_EVENTO == xFilial("SAN") + '999'
		
			cEmail := AllTrim(UsrRetMail(SAN->AN_USER))
		
			if ! Empty(cEmail)
			
				cHtml := '<html> '+cEol
				cHtml += '<head> '+cEol
				cHtml += '<meta name=Title content=""> '+cEol
				cHtml += '<meta name=Keywords content=""> '+cEol
				cHtml += '<meta http-equiv=Content-Type content="text/html; charset=macintosh"> '+cEol
				cHtml += '</head> '+cEol
				cHtml += "<body lang=PT-BR style='tab-interval:36.0pt'> "+cEol
				cHtml += '<div> '+cEol
				cHtml += ' '+cEol
				cHtml += '<p><o:p>&nbsp;</o:p></p> '+cEol
				cHtml += ' '+cEol
				cHtml += '<p>Por favor, informe a Conta Contábil ou Classificação Contábil da Natureza'+cEol
				cHtml += ' '+ AllTrim(M->ED_CODIGO)+' - ' + AllTrim(M->ED_DESCRIC) + '</p> '+cEol
				cHtml += ' '+cEol
				cHtml += '<p><o:p>&nbsp;</o:p></p> '+cEol
				cHtml += ' '+cEol
				cHtml += '<i >e-mail enviado automaticamento para '+AllTrim(UsrFullName(SAN->AN_USER))+'. Não há necessidade de resposta. '+cEol
				cHtml += '</i> '+cEol
				cHtml += ' '+cEol
				cHtml += '</div> '+cEol
				cHtml += ' '+cEol
				cHtml += '</body> '+cEol
				cHtml += '</html> '+cEol
			
				if ! u_sendMail(cEmail,"","Classificação Contábil da Natureza Financeira " + AllTrim(M->ED_CODIGO),cHtml)
					MsgInfo("Falha ao tentar enviar e-mail para Controladoria realizar a Classificação Contábil da Natureza Financeira para o usuario "+AllTrim(UsrFullName(SAN->AN_USER))+" ...","FA010INC")
				endif
				
			endif
			
			SAN->(DbSkip())
				
		End
	
	Endif
	
endif

RestArea(aArea)
return(.T.)



