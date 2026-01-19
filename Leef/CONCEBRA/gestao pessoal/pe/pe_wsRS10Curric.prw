#include "RWMAKE.CH"    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ WsRS10Curric  บAutor ณ Diego Bueno    บ Data ณ  21/09/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de entrada apos a gravacao do curriculo pelo portal.  ฑฑ
ฑฑบ          ณ Utilizado para enviar e-mail para candidato.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
    
User Function WsRS10Curric()
Local oCurric	:= Paramixb[1]   
Local cNome  	:= oCurric:Name
Local cCv	 	:= oCurric:Curriculum 
Local cEmail 	:= oCurric:email    
Local aFormacao	:= oCurric:LISTOFGRADUATION
Local aHistorico:= oCurric:LISTOFHISTORY    
Local cEol		:= '<br>'
Local cMensagem := ""

cMensagem += "Caro "+AllTrim(cNome)+", "+cEol
cMensagem += " "+cEol
cMensagem += "Confirmamos o cadastramento de seu Currํculo! "+cEol
cMensagem += " "+cEol
cMensagem += "Informamos que seus dados profissionais serใo considerados para nossas oportunidades em aberto. "+cEol
cMensagem += " "+cEol

if Len(aFormacao) == 0 .Or. Len(aHistorico) == 0    

	cMensagem += "Mas gostarํamos que acesse o Portal do Candidato novamente para preencher: "+cEol
	cMensagem += " "+cEol

	if Len(aFormacao) == 0
		cMensagem += " - Forma็ใo Acad๊mica, seja Ensino Fundamental, M้dio ou Superior"+cEol
	endif	

	If Len(aHistorico) == 0
		cMensagem += " - Hist๓rico de Carreira, seja estแgio, contrato de trabalho por CLT ou Pessoa Jurํdica"+cEol
	endif

Endif

cMensagem += " "+cEol
cMensagem += " "+cEol
cMensagem += "Agradecemos seu interesse. "+cEol
cMensagem += " "+cEol
cMensagem += "Recursos Humanos "+cEol
cMensagem += "Triunfo Concebra "+cEol

if !Empty(cEmail)
	u_sendMail(cEmail,'','Portal do Candidato da Triunfo Concebra',cMensagem)
endif

return Nil