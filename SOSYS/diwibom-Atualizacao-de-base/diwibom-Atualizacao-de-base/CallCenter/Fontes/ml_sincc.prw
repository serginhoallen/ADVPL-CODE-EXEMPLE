#include "rwmake.ch"

User Function ML_SINCC(_xCgc)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_SINCC  ³ Autor ³ Eleandro Casagrande  ³ Data ³ Nov/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Consulta automatica com o site do sintegra call center     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ EspecIfico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
                 

LOCAL _nCpf    := "23592150006"   //GetMv("ML_CSINTCP")
LOCAL _nSenha  := "892524"        //GetMv("ML_CSINTPW")
LOCAL _cStatus := " "
LOCAL _xOk     := "Sit = Ativo"
LOCAL _xCgc    := m -> us_cgc

if Inclui
	//Monta Endereço
	if len(alltrim(_xCgc))==14  
	    //Juridica
		_cUrl := "http://www.sefaz.rs.gov.br/webservice/CadastroContribuintesRSGeral_HTML.asp?IE=&cnpj="+_xCgc+"&cpf="+ _nCpf+"&cpftitular=&senha="+_nSenha
	else
	   //Fisica 
		_cUrl := "http://www.sefaz.rs.gov.br/webservice/CadastroContribuintesRSGeral_HTML.asp?IE=&cnpj=&cpf="+_nCpf+"&cpftitular="+_xCgc+"&senha="+_nSenha
	endIf
		
	//Busca a Informação do SINTEGRA.
	_xRet:= HttpGet(_cUrl,,)
	_cStatus:=SubStr(_xRet,1,2)
		
	if _cStatus <> "00"
		Msgalert("Conexão com o Sintegra FALHOU, verifique conexão da internet ou campo Física/Juridica em relação ao CPF/CNPJ")
	else
		//Pergunta se Concorda ou não.
		if subStr(_xRet,73,1) == "B"
			if !MsgBox("Este Cliente esta em situação de BAIXADO junto ao Sintegra. Continua inclusão?","Escolha","YESNO")
				return(.F.)
			endIf
			_xOk :="Baixado/Aceitou"
		endif
		
		//Grava LOG's
		M->US_LOGSINT := "Status:" + _cStatus+" - "+_xOk + " - " + "User=" + Alltrim(Substr(cUsuario,7,15))
	endIf
endif

return(.t.)