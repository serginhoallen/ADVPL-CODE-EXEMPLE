#Include 'Protheus.ch'
#include "tbiconn.ch"
#INCLUDE "RWMAKE.CH"  

USER Function HDPFAT02()

	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "0101" tables "SA1","SE1"
	
	EnvMail02()
	
	RESET ENVIRONMENT
	
Return

Static Function EnvMail02()		
	//Carrega informações dos títulos
	_sQuery := " SELECT " 
	_sQuery += " E1_VEND1, "
	_sQuery += " E1_CLIENTE, A1_CGC, A1_NREDUZ, A1_LOJA, A1_DDD, A1_TEL, A1_COD, A1_NOME, A1_EMAIL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_VENCREA, E1_VALOR, "
	_sQuery += " E1_SALDO, E1_PORTADO, E1_CONTA, E1_AGEDEP,"
	_sQuery += " (CASE "
    _sQuery += " WHEN E1_SITUACA = '0' THEN 'CARTEIRA' "
    _sQuery += " WHEN E1_SITUACA = '1' THEN 'COB SIMPLES' "
    _sQuery += " WHEN E1_SITUACA = 'F' THEN 'PROTESTO' "
    _sQuery += " WHEN E1_SITUACA = 'H' THEN 'CARTORIO' "
    _sQuery += " END) AS SITUACAO, E1_HIST "
	_sQuery += " FROM " + RetSQLName ("SE1") + " SE1, " + RetSQLName ("SA1") + " SA1, " + RetSQLName ("SA3") + " SA3 "
	_sQuery += " WHERE SE1.D_E_L_E_T_ = '' "
	_sQuery += " AND SA1.D_E_L_E_T_ = '' "
	_sQuery += " AND SA3.D_E_L_E_T_ = '' "
	_sQuery += " AND A1_COD = E1_CLIENTE AND A1_LOJA = E1_LOJA"
	_sQuery += " AND A3_COD = E1_VEND1 "
	_sQuery += " AND E1_SALDO > 0 "
	_sQuery += " AND E1_TIPO <> 'RA' "
	_sQuery += " AND E1_VENCREA = '"+ dtos(DaySum(ddatabase,3))+"'" //voltar para 3 dias  
	//_sQuery += " AND DATEDIFF(DD, E1_VENCREA, "+_cDATA+") >= 30 " // ALTERADO PARA 3 DIAS 
	_sQuery += " ORDER BY E1_VEND1, E1_VENCREA DESC,E1_CLIENTE, E1_LOJA, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_VALOR "


	DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), "TMP", .F., .T.)
	dbselectarea("TMP")
	dbgotop()
	
	_cHtml := "<p>Gerado dia "+ Dtoc((ddatabase)) +"</P>"
	_cHtml += '<table border="1" width="100%" id="table9"'	
	_cHtml += '<tr>'
	_cHtml += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Cod Vend</b></font></td>'
	_cHtml += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Nome Vend</b></font></td>'
	_cHtml += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Cod Cliente</b></font></td>'
	_cHtml += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Nome Cliente</b></font></td>'
	_cHtml += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Telefone</b></font></td>'
	_cHtml += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Email</b></font></td>'
	_cHtml += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Num Titulo</b></font></td>'
	_cHtml += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Parcela</b></font></td>'
	_cHtml += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Valor</b></font></td>'
	_cHtml += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Banco</b></font></td>'
	_cHtml += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Situacao</b></font></td>'
	_cHtml += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Vencimento</b></font></td>'
	_cHtml += '		<td bgcolor=" #004080"><font color="#FFFFFF"><b>Historico</b></font></td>'
	_cHtml += '</tr>'
	
				
	_lEnviar := .F.
	//Loop para mandar para o setor financeiro com um extrato de títulos a vencer
	Do While TMP->(!Eof())
		_cHtml += '<tr>'
		_cHtml += '	<td style="width:20%;">'+Alltrim(TMP->E1_VEND1)+"</td>"
		_cHtml += ' <td width="150">'+POSICIONE("SA3",1,XFILIAL("SA3")+TMP->E1_VEND1,"A3_NOME")+"</td>"
		_cHtml += ' <td width="50">'+Alltrim(TMP->E1_CLIENTE)+"</td>"
		_cHtml += ' <td width="150">'+Alltrim(TMP->(A1_CGC)+" - "+TMP->(A1_NOME))+"</td>"
		_cHtml += ' <td width="50">'+Alltrim(TMP->A1_DDD) + "-"+ Alltrim(TMP->A1_TEL)+"</td>"
		_cHtml += ' <td width="50">'+Alltrim(TMP->A1_EMAIL)+"</td>"
		_cHtml += ' <td width="50">'+TMP->(E1_NUM)+"</td>"
		_cHtml += ' <td width="50">'+TMP->(E1_PARCELA)+"</td>"
		_cHtml += ' <td width="50">'+Transform(TMP->(E1_SALDO),PesqPict("SE1","E1_VALOR"))+"</td>"
		_cHtml += ' <td width="50">'+FBuscaCpo("SA6",1,xFilial("SA6")+TMP->(E1_PORTADO+E1_AGEDEP+E1_CONTA), "A6_NOME")+"</td>"
		_cHtml += ' <td width="50">'+TMP->SITUACAO+"</td>"
		_cHtml += ' <td width="50">'+cvaltochar(Stod(TMP->E1_VENCREA))+"</td>"
		_cHtml += ' <td width="50">'+TMP->E1_HIST+"</td>"
		_cHtml += '</tr>'
		
		// 20181101 - Envia o email para o cliente avisando que está por vencer o título
		EMAILCLI02(TMP->(A1_CGC)+" - "+TMP->(A1_NOME),TMP->A1_EMAIL, TMP->E1_NUM, TMP->E1_PARCELA, TMP->E1_SALDO, TMP->E1_VENCREA)
		//EMAILCLI02(TMP->(A1_CGC)+" - "+TMP->(A1_NOME),"thiago.nunes@dwtti.com.br", TMP->E1_NUM, TMP->E1_PARCELA, TMP->E1_SALDO, TMP->E1_VENCREA)
		
		
		_lEnviar := .T.
		
		TMP->(DbSkip())
	End do
	_cHtml += "</table>"
	
	if _lEnviar
		cSubject := "Lembrete de titulos a vencer"
		_para := "taila@hda.ind.br"
		//_para := "marco.aurelio@dwtti.com.br"
		U_SendMail (_para, cSubject, _cHtml)
	endif

	
Return
       
static function EMAILCLI02(_cCliente ,_cEmail , _cNumTit, _cParcela, _cSaldo, _dDataVenc)

		
	_cHtmlCli := ''
	_cHtmlCli += '	<font color="#004080" face="Verdana"><p>Prezado Cliente, <br><br>'
	_cHtmlCli += '	Este é um e-mail automático apenas para lembrar a data de vencimento do(s) título(s) relacionado(s) abaixo:<br><br>'
	_cHtmlCli += '	Caso não tenha recebido o boleto, solicite segunda via através do email <b><a href="mailto:financeiro@hda.ind.br">financeiro@hda.ind.br</a></b></font><br><br>'
	
	_cHtmlCli += '<table border="1" width="100%" id="table9"'	
	_cHtmlCli += '	<tr>'
	_cHtmlCli += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Cliente</b></font></td>'
	_cHtmlCli += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Número Título</b></font></td>'
	_cHtmlCli += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Parcela</b></font></td>'
	_cHtmlCli += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Valor</b></font></td>'
	_cHtmlCli += '		<td bgcolor="#004080"><font color="#FFFFFF"><b>Vencimento</b></font></td>'
	_cHtmlCli += '	</tr>'
	_cHtmlCli += '	<tr>'
	_cHtmlCli += ' 		<td width="150">'+_cCliente+'</td>'
	_cHtmlCli += ' 		<td width="50">'+_cNumTit+'</td>'
	_cHtmlCli += ' 		<td width="50">'+_cParcela+'</td>'
	_cHtmlCli += ' 		<td width="50">'+Transform(_cSaldo,PesqPict("SE1","E1_VALOR"))+'</td>'
	_cHtmlCli += ' 		<td width="50">'+cvaltochar(Stod(_dDataVenc))+'</td>'
	_cHtmlCli += '	</tr>'
	_cHtmlCli += '</table>'
	_cHtmlCli += '<p align="left"><font color="#004080" size="2" face="Verdana">Cordialmente,</font></p>'
	_cHtmlCli += '<p align="left"><font color="#004080" size="2" face="Verdana">Departamento Financeiro HDA</font></p>'
	_cHtmlCli += '<p align="left"><font color="#004080" size="2" face="Verdana">Fone 54 3298-2105</font></p>'	
		
	if !empty(_cHtmlCli)
		cSubject := "HDA Iluminacao LED - Lembrete de titulo a vencer"
		_para := alltrim(_cEmail)//+";"+"adaljan.marques@dwtti.com.br"
		//_para := "thiago.nunes@dwtti.com.br"
		U_SendMail (_para, cSubject, _cHtmlCli)
	endif
		
return

