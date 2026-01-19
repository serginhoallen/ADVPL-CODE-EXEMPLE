#include 'protheus.ch'
#include 'parmtype.ch'
#include 'Totvs.ch'

user Function EmailWay(_sCodCli, _sNomeCli) 
	Local _sNomeFrom := ""
	Local _sFrom := SuperGetMv("DW_MEDIFRO")
	Local _sDest := "cadastro@diwibom.com.br;ti@diwibom.com.br;marcelo.andreollo@dwtti.com.br"	
	Local oProcess := Nil
	
	if FwCodEmp() == '01'

		_sNomeFrom := "Diwibom - Falha Integração Clientes X Way."		

		_sSubject  := "Diwibom - Falha Integração Clientes X Way. "
		
		oProcess := TWFProcess():New( "WAY", "Integração de Clientes" )
		oProcess:NewTask("B2B", "\workflow\fontes\wayimpcliente.html") 
		oHtml := oProcess:oHTML

		AAdd( (oHtml:ValByName( "p.codcli"  )), Alltrim(_sCodCli))
		AAdd( (oHtml:ValByName( "p.nomecli" )), Alltrim(_sNomeCli))
	
	endIf

	oProcess:cSubject := _sSubject
	oProcess:cFromName:= _sNomeFrom
	oProcess:cFromAddr:= _sFrom
	oProcess:cTo      := _sDest
	oProcess:Start()

	oProcess:Free()  

Return
