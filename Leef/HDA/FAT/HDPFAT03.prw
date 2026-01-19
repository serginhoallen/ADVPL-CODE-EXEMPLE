#Include 'Protheus.ch'
#include "tbiconn.ch"
#INCLUDE "RWMAKE.CH"  

USER Function HDPFAT03()

	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "0101" tables "SA1","SE1"
	
	EnvMail03()
	
	RESET ENVIRONMENT
	
Return

Static Function EnvMail03()		
	//Carrega informações dos títulos
	_sQuery := " SELECT " 
	_sQuery += "E1_VEND1, "
	_sQuery += " E1_CLIENTE, A1_NREDUZ, A1_DDD,A1_TEL, A1_COD, A1_NOME, A1_EMAIL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_VENCREA, E1_VALOR, "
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
	//conout(DIASEMANA(ddatabase))
	//if DIASEMANA(ddatabase) == "Sexta"
	//	_sQuery += " AND E1_VENCREA >='"+ dtos(DaySub(ddatabase,4))+"' AND E1_VENCREA < '"+ Dtos(ddatabase)+"'" 
	//elseif DIASEMANA(ddatabase) == "Segunda"
	//	_sQuery += " AND E1_VENCREA >='"+ dtos(DaySub(ddatabase,3))+"' AND E1_VENCREA < '"+ Dtos(ddatabase)+"'"
	//else
	_sQuery += " AND E1_VENCREA >='"+ dtos(DaySub(ddatabase,3))+"' AND E1_VENCREA < '"+ Dtos(ddatabase)+"'"  
	//endif
	//_sQuery += " AND DATEDIFF(DD, E1_VENCREA, "+_cDATA+") >= 30 " // ALTERADO PARA 3 DIAS 
	_sQuery += " ORDER BY E1_VEND1, E1_VENCREA DESC,E1_CLIENTE, E1_LOJA, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_VALOR "


	DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), "TMP", .F., .T.)
	dbselectarea("TMP")
	dbgotop()
	
	_cHtml := "<p>Gerado dia "+ Dtoc((ddatabase)) +"</P>"
	_cHtml += '<table border="1" width="100%" id="table9"'	
	_cHtml += '<tr>'
	_cHtml += '		<td bgcolor="#FF1C1C"><b>Cod Vend</b></td>'
	_cHtml += '		<td bgcolor="#FF1C1C"><b>Nome Vend</b></td>'
	_cHtml += '		<td bgcolor="#FF1C1C"><b>Cod Cliente</b></td>'
	_cHtml += '		<td bgcolor="#FF1C1C"><b>Nome Cliente</b></td>'
	_cHtml += '		<td bgcolor="#FF1C1C"><b>Telefone</b></td>'
	_cHtml += '		<td bgcolor="#FF1C1C"><b>Email</b></td>'
	_cHtml += '		<td bgcolor="#FF1C1C"><b>Num Titulo</b></td>'
	_cHtml += '		<td bgcolor="#FF1C1C"><b>Parcela</b></td>'
	_cHtml += '		<td bgcolor="#FF1C1C"><b>Valor</b></td>'
	_cHtml += '		<td bgcolor="#FF1C1C"><b>Banco</b></td>'
	_cHtml += '		<td bgcolor="#FF1C1C"><b>Situacao</b></td>'
	_cHtml += '		<td bgcolor="#FF1C1C"><b>Vencimento</b></td>'
	_cHtml += '		<td bgcolor="#FF1C1C"><b>Historico</b></td>'
	_cHtml += '</tr>'
				
	_lEnviar := .F.
	//Loop para mandar para o setor financeiro com um extrato de títulos a vencer
	Do While TMP->(!Eof())
		_cHtml += '<tr>'
		_cHtml += '	<td style="width:20%;">'+Alltrim(TMP->E1_VEND1)+"</td>"
		_cHtml += ' <td width="150">'+POSICIONE("SA3",1,XFILIAL("SA3")+TMP->E1_VEND1,"A3_NOME")+"</td>"
		_cHtml += ' <td width="50">'+Alltrim(TMP->E1_CLIENTE)+"</td>"
		_cHtml += ' <td width="150">'+Alltrim(TMP->A1_NREDUZ)+"</td>"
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
		
		_lEnviar := .T.
		
		TMP->(DbSkip())
	End do
	_cHtml += "</table>"
	
	if _lEnviar
		cSubject := "Títulos vencidos nos últimos 3 dias"
		_para := "taila@hda.ind.br"
		//_para := "marcelo.andreollo@dwtti.com.br"
		U_SendMail (_para, cSubject, _cHtml)
	endif

	
Return
       

