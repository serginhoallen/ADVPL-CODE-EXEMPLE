#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEV_OSCONS บAutor  ณMicrosiga           บ Data ณ  02/26/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function EV_OSCONS()

//ฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para parametro         ณ
//ณ mv_par01              Da OS                 ณ
//ณ mv_par02              Ate OS                ณ
//ณ mv_par03              Da Data OS            ณ
//ณ mv_par04              Ate Data OS           ณ
//ณ mv_par05              Aberta/Fechada/Todas  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private cPerg := "MLOSCL" //APAGAR DO SX1 PERGUNTAS DO PROGRAMA EV_OSC

//_ValidPerg()

If !Pergunte(cPerg, .T.)
	Return
Endif

//RPTSTATUS monta janela com a regua de processamento.
Processa({|| GeraRelato() })

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  03/03/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function GeraRelato()

Local _sQuery   := ""
Local cLogo     := FisxLogo("1")
Local _aArea    := GetArea()
Local cAliasTmp := GetNextAlias()
Local _aMemo    := {}
Local i         := 0
Local _liIni    := 0
Local nCont     := 0
Local _liCol1   := 0
Local	_liCol2   := 0
Local	_liCol3   := 0

// Maximo de 'linhas' (pontos) por folha, para testar o momento de gerar quebra de folha.
Local   _nMaxLin := 3300

// Objetos para tamanho e tipo das fontes
oTimes8   := TFont():New("Times New Roman",,08,,.F.,,,,,.F.)
oTimes10  := TFont():New("Times New Roman",,10,,.F.,,,,,.F.)
oTimes10N := TFont():New("Times New Roman",,10,,.T.,,,,,.F.)
oTimes12  := TFont():New("Times New Roman",,12,,.F.,,,,,.F.)
oTimes12N := TFont():New("Times New Roman",,12,,.T.,,,,,.F.)
oTimes13  := TFont():New("Times New Roman",,13,,.F.,,,,,.F.)
oTimes13N := TFont():New("Times New Roman",,13,,.T.,,,,,.F.)
oTimes14  := TFont():New("Times New Roman",,14,,.F.,,,,,.F.)
oTimes14N := TFont():New("Times New Roman",,14,,.T.,,,,,.F.)
oTimes16  := TFont():New("Times New Roman",,16,,.F.,,,,,.F.)
oTimes16N := TFont():New("Times New Roman",,16,,.T.,,,,,.F.)
oTimes18N := TFont():New("Times New Roman",,18,,.T.,,,,,.F.)
oArial18N := TFont():New("Arial Black",,18,,.T.,,,,,.F.)

oPrn:=TMSPrinter():New(" Ordem de Servico ")
oPrn:Setup()           // Impressora Padrใo
oPrn:SetPortrait()     // ou SetLanscape()

li := _nMaxLin + 1  // Para obrigar a fazer uma quebra de folha logo de inicio.
_nPag  := 1

//Cria Query temporแria para impressao do relatorio
_sQuery := ""
_sQuery += " SELECT STJ.TJ_ORDEM, "
_sQuery += "        STJ.TJ_PLANO, "
_sQuery += "        STJ.TJ_TIPOOS, "
_sQuery += "        STJ.TJ_SERVICO, "
_sQuery += "        STJ.TJ_SEQRELA, "
_sQuery += "        STJ.TJ_CODBEM, "
_sQuery += "        STJ.TJ_CLIENTE, "
_sQuery += "        STJ.TJ_LOJA, "
_sQuery += "        STJ.TJ_DTORIGI, "
_sQuery += "        STJ.TJ_DTMPINI, "
_sQuery += "        STJ.TJ_HOMPINI, "
_sQuery += "        ST9.T9_CODIMOB, "
_sQuery += "        ST9.T9_NOME, "
_sQuery += "        ST9.T9_FABRICA, "
_sQuery += "        SA1.A1_NOME, "
_sQuery += "        SA1.A1_END, "
_sQuery += "        SA1.A1_NREDUZ, "
_sQuery += "        SA1.A1_BAIRRO, "
_sQuery += "        SA1.A1_CEP, "
_sQuery += "        SA1.A1_MUN, "
_sQuery += "        SA1.A1_EST, "
_sQuery += "        SA1.A1_TEL, "
_sQuery += "        SA1.A1_TEL1, "
_sQuery += "        SA1.A1_VEND, "
_sQuery += "        SA1.A1_KPOTEN1, "
_sQuery += "        SA1.A1_KPOTEN2, "
_sQuery += "        SA1.A1_CODCAN, "
_sQuery += "        SA1.A1_CONTATO "
_sQuery += "   FROM "+RetSqlName("STJ")+" STJ, "
_sQuery += "        "+RetSqlName("ST9")+" ST9, "
_sQuery += "        "+RetSqlName("SA1")+" SA1 "
_sQuery += "  WHERE STJ.TJ_DTORIGI BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
_sQuery += "    AND STJ.TJ_ORDEM   BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
If mv_par05 == 1 // OS Abertas
	_sQuery += "    AND STJ.TJ_TERMINO <> 'S' "
ElseIf mv_par05 == 2 // OS Fechadas
	_sQuery += "    AND STJ.TJ_TERMINO = 'S' "
EndIf
_sQuery += "    AND STJ.TJ_SITUACA = 'L' "
_sQuery += "    AND STJ.TJ_FILIAL  = '"+xFilial("STJ")+"'"
_sQuery += "    AND STJ.D_E_L_E_T_ = '' "
_sQuery += "    AND STJ.TJ_CODBEM  = ST9.T9_CODBEM "
_sQuery += "    AND ST9.T9_FILIAL  = '"+xFilial("ST9")+"' "
_sQuery += "    AND ST9.D_E_L_E_T_ = '' "
_sQuery += "    AND SA1.A1_COD     = STJ.TJ_CLIENTE "
_sQuery += "    AND SA1.A1_LOJA    = STJ.TJ_LOJA "
_sQuery += "    AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
_sQuery += "    AND SA1.D_E_L_E_T_ = '' "
_sQuery += " ORDER BY STJ.TJ_ORDEM "
DbUseArea(.T.,"TOPCONN",TCGenQry(,,_sQuery),cAliasTmp,.f.,.f.)

ProcRegua((cAliasTmp)->(RecCount()))

(cAliasTmp)->(DbGoTop())
Do While !(cAliasTmp)->(Eof())
	
	// Verifica se precisa quebrar pagina
	If li >= (_nMaxLin - 100)
		oPrn:StartPage()    //INICIA UMA NOVA PAGINA
		If _nPag != 1
			oPrn:EndPage()   //FINALIZA PAGINA
			oPrn:StartPage() //INICIA UMA NOVA PAGINA
		EndIf
		li := 200           //LINHA INICIAL
		_nPag++             //INCREMENTA O NUMERO DE PAGINAS PARA IMPRESSAO
	EndIf
	
	//IMPRIME BOX NAS MARGENS DA OS
	oPrn:Box(0010, 0010, 3300, 2340)
	
	//BITMAP
	oPrn:SayBitmap(0035, 0035, cLogo, 0280, 0100)
	
	//CABECALHO DA OP - TITULO
	oPrn:SAY(0030, 0850, " ORDEM DE SERVIวO ", oTimes18N, 100)
	
	//NUMERO DA ORDEM DE SERVICO
	//oPrn:SAY(0110, 0550,"NUMERO "+(cAliasTmp)->TJ_ORDEM + space(08) + "DATA: "+dtoc(DDATABASE) + space(08) + "HORA: "+LEFT(TIME(),5), oTimes16N, 100)
	oPrn:SAY(0110, 0550,"NUMERO "+(cAliasTmp)->TJ_ORDEM + space(08) + "DATA: "+dtoc(STOD((cAliasTmp)->TJ_DTMPINI)) + space(08) + "HORA: "+LEFT((cAliasTmp)->TJ_HOMPINI,5), oTimes16N, 100)
	
	//LINHA SEPARADORA
	oPrn:Line(0175, 0010, 0175, 2340 )
	
	//EMPRESA
	oPrn:SAY(0190, 0100, "DIWIBOM DISTRIBUIDORA DE PRODUTOS ALIMENTICIOS LTDA. - FONE:(54)3218-3300  FAX:(54)3218-3318", oTimes12N, 100)
	
	//LINHA SEPARADORA
	oPrn:Line(0245, 0010, 0245, 2340 )
	
	oPrn:SAY(0250, 0025,"MARCA: "+ALLTRIM(fBuscaCpo("ST7",1,xFilial("ST7")+(cAliasTmp)->T9_FABRICA, "T7_NOME")), oTimes12, 100)
	oPrn:SAY(0295, 0025,"MODELO: "+(cAliasTmp)->T9_NOME, oTimes12, 100)
	oPrn:SAY(0340, 0025,"ATIVO FIXO: "+(cAliasTmp)->TJ_CODBEM, oTimes12, 100)
	oPrn:SAY(0385, 0025,"TIPO: "+ALLTRIM((cAliasTmp)->T9_NOME), oTimes12, 100)
	oPrn:SAY(0430, 0025,"TEMPERATURA: ", oTimes12, 100)
	
	oPrn:SAY(0610, 0025,"VENDEDOR: "+ALLTRIM((cAliasTmp)->A1_VEND)+" - "+fBuscaCpo("SA3",1,xFilial("SA3")+(cAliasTmp)->A1_VEND,"A3_NOME"), oTimes12, 100)
	oPrn:SAY(0655, 0025,"CONTATO: "+ALLTRIM((cAliasTmp)->A1_CONTATO), oTimes12, 100)
	
	oPrn:Line(0245, 1100, 0720, 1100) //linha vertical para separar as colunas
	
	oPrn:SAY(0250, 1110,"CLIENTE: "+(cAliasTmp)->TJ_CLIENTE+" - "+ALLTRIM((cAliasTmp)->A1_NOME), oTimes12, 100)
	oPrn:SAY(0295, 1110,"FANTASIA: "+ALLTRIM((cAliasTmp)->A1_NREDUZ), oTimes12, 100)
	oPrn:SAY(0340, 1110,"ENDERECO: "+(cAliasTmp)->A1_END, oTimes12, 100)
	oPrn:SAY(0385, 1110,"BAIRRO: "+(cAliasTmp)->A1_BAIRRO, oTimes12, 100)
	oPrn:SAY(0430, 1110,"CIDADE: "+(cAliasTmp)->A1_MUN, oTimes12, 100)
	oPrn:SAY(0475, 1110,"FONE 1: "+(cAliasTmp)->A1_TEL, oTimes12, 100)
	oPrn:SAY(0520, 1110,"FONE 2: "+(cAliasTmp)->A1_TEL1, oTimes12, 100)
	
	If !Empty((cAliasTmp)->A1_KPOTEN1)
	   oPrn:SAY(0565, 1110,"POTENCIAL: "+(cAliasTmp)->A1_KPOTEN1, oTimes12, 100)
	Else
	   oPrn:SAY(0565, 1110,"POTENCIAL: "+(cAliasTmp)->A1_KPOTEN2, oTimes12, 100)
	EndIf
	oPrn:SAY(0655, 1110,"CANAL: "+ALLTRIM(LEFT(fBuscaCpo("SX5",1,XFILIAL("SX5")+"ZE"+(cAliasTmp)->A1_CODCAN,"X5_DESCRI"),20)), oTimes12, 100)
	
	//LINHA SEPARADORA
	oPrn:Line(0720, 0010, 0720, 2340)
	
	oPrn:SAY(0740, 0550, "DEFEITO(S) EXPOSTO(S) PELO CLIENTE", oTimes14N, 100)
	
	li := 0805
	
	//IMPRESSAO DAS OBSERVACOES
	cOBSERVA := fBuscaCpo("STJ",1,xFilial("STJ")+(cAliasTmp)->TJ_ORDEM+(cAliasTmp)->TJ_PLANO+(cAliasTmp)->TJ_TIPOOS+(cAliasTmp)->TJ_CODBEM+(cAliasTmp)->TJ_SERVICO+(cAliasTmp)->TJ_SEQRELA,"TJ_OBSERVA")
	
	If !Empty(cOBSERVA)
		If Len(ALLTRIM(cOBSERVA))>90
			_aMemo := u_quebratxt(cOBSERVA, 90)
		EndIf
		If Len(_aMemo) > 0
			For i:=1 To Len(_aMemo)
				oPrn:SAY(li, 0070, _aMemo[i], oTimes10, 100)
				li+=45
			Next i
		Else
			oPrn:SAY(li, 0070, ALLTRIM(cOBSERVA), oTimes10, 100)
			li+=45
		EndIf
	EndIf
	
	li+=25
	
	//LINHA SEPARADORA
	oPrn:Line(li, 0010, li, 2340)
	
	_liIni := li
	
	li+=15
	
	oPrn:SAY(li, 0070, "CODIGO", oTimes14N, 100)
	oPrn:SAY(li, 0440, "DESCRIวรO DAS PEวAS UTILIZADAS", oTimes14N, 100)
	oPrn:SAY(li, 1920, "QUANTIDADE", oTimes14N, 100)
	
	li+=60
	
	//LINHA SEPARADORA DO CABECALHO
	oPrn:Line(li, 0010, li, 2340)
	
	For i:=1 To 8
		//IMPRIME AS LINHAS PARA A DESCRICAO DOS PRODUTOS UTILIZADOS
		oPrn:Line(li, 0010, li, 2340)
		li+=60
	Next i
	
	//IMPRIME AS LINHAS VERTICAIS (COLUNA DESCRICAO E QUANTIDADE)
	oPrn:Line(_liIni, 0435, li-60, 0435) //LINHA VERTICAL
	oPrn:Line(_liIni, 1865, li-60, 1865) //LINHA VERTICAL
	
	_liIni := li-60
	
	li-=40
	
	//PRIMEIRA COLUNA
	oPrn:SAY(li, 0300, "AUTORIZAวรO DO CLIENTE", oTimes12N, 100)
	
	//SEGUNDA COLUNA
	oPrn:SAY(li, 1400, "PEวAS UTILIZADAS", oTimes12N, 100)
	oPrn:Line(_liIni, 1865, li+60, 1865)
	oPrn:Line(li+60, 1865, li+60, 2340)
	
	li+=80
	
	//PRIMEIRA COLUNA
	oPrn:Line(li+53, 0100, li+53, 1000) //LINHA DO NOME
	
	//SEGUNDA COLUNA
	oPrn:SAY(li, 1300, "MรO DE OBRA E SERVIวO", oTimes12N, 100)
	oPrn:Line(_liIni, 1865, li+60, 1865)
	oPrn:Line(li+60, 1865, li+60, 2340)
	
	li+=80
	
	//PRIMEIRA COLUNA
	oPrn:SAY(li, 0500, "NOME", oTimes12N, 100)
	
	//SEGUNDA COLUNA
	oPrn:SAY(li, 1415, "QUILOMETRAGEM", oTimes12N, 100)
	oPrn:Line(_liIni, 1865, li+60, 1865)
	oPrn:Line(li+60, 1865, li+60, 2340)
	
	li+=80
	
	//SEGUNDA COLUNA
	oPrn:SAY(li, 1595, "VISITA", oTimes12N, 100)
	oPrn:Line(_liIni, 1865, li+60, 1865)
	oPrn:Line(li+60, 1865, li+60, 2340)
	
	li+=80
	
	//PRIMEIRA COLUNA
	oPrn:Line(li+53, 0100, li+53, 1000) //LINHA DA ASSINATURA
	
	//SEGUNDA COLUNA
	oPrn:SAY(li, 1570, "AJUSTES", oTimes12N, 100)
	oPrn:Line(_liIni, 1865, li+60, 1865)
	oPrn:Line(li+60, 1865, li+60, 2340)
	
	li+=80
	
	//PRIMEIRA COLUNA
	oPrn:SAY(li, 0450, "ASSINATURA", oTimes12N, 100)
	
	//SEGUNDA COLUNA
	oPrn:SAY(li, 1570, "OUTROS", oTimes12N, 100)
	oPrn:Line(_liIni, 1865, li+60, 1865)
	oPrn:Line(li+60, 1865, li+60, 2340)
	
	li+=110
	
	//PRIMEIRA COLUNA
	oPrn:SAY(li, 0070, "DATA: _______ /________ /____________", oTimes12N, 100)
	
	//SEGUNDA COLUNA
	oPrn:SAY(li, 1595, "TOTAL", oTimes12N, 100)
	oPrn:Line(_liIni, 1865, li+60, 1865)
	oPrn:Line(li+60, 1865, li+60, 2340)
	
	li+=65
	
	//IMPRIME LINHA VERTICAL PARA SEPARAR AS DUAS COLUNAS DE DETALHE
	oPrn:Line(_liIni, 1250, li, 1250)
	
	//LINHA SEPARADORA
	oPrn:Line(li, 0010, li, 2340)
	
	li+=35
	
	oPrn:SAY(li, 0400, "LIGA COM:______________________ GRAUS / DESLIGA COM _____________________ GRAUS", oTimes10N, 100)
	
	li+=65
	
	//PECAS DE REPOSICAO
	oPrn:SAY(li, 0070, "PEวAS A SEREM REPOSTAS A ASSISTสNCIA:", oTimes12N, 100)
	li+=90
	oPrn:SAY(li, 0070, Replicate("_",120), oTimes10N, 100)
	li+=90
	oPrn:SAY(li, 0070, Replicate("_",120), oTimes10N, 100)
	
	li+=90
	
	//LINHA SEPARADORA
	oPrn:Line(li, 0010, li, 2340)
	
	li+=15
	
	//HISTORICO
	oPrn:SAY(li, 0500, "HISTำRICO DE SERVIวOS REALIZADOS NO EQUIPAMENTO", oTimes12N, 100)
	_liIni := li+45
	li+=45
	nCont := 0
	_liCol1 := li
	_liCol2 := li
	_liCol3 := li
	
	_aArea := GetArea()
	DbSelectArea("STJ")
	DbSetOrder(18)
	DbSeek(xFilial("STJ")+(cAliasTmp)->TJ_CLIENTE+(cAliasTmp)->TJ_LOJA)
	Do While !Eof() .And. STJ->TJ_FILIAL == xFilial("STJ") .And. STJ->TJ_CLIENTE == (cAliasTmp)->TJ_CLIENTE .And. STJ->TJ_LOJA == (cAliasTmp)->TJ_LOJA
	   
	   If (cAliasTmp)->TJ_CODBEM != STJ->TJ_CODBEM
			DbSelectArea("STJ")
			DbSkip()
			LOOP
		EndIf
		
		If ALLTRIM(STJ->TJ_CODBEM) == "C"
		   DbSelectArea("STJ")
			DbSkip()
			LOOP
		EndIf
		
		If nCont <= 6
			oPrn:SAY(li, 0070, "OS: "+STJ->TJ_ORDEM+" - "+DTOC(STJ->TJ_DTORIGI), oTimes10, 100)
			li+=35
		ElseIf nCont <= 12 
			oPrn:SAY(_liCol1, 0500, "OS: "+STJ->TJ_ORDEM+" - "+DTOC(STJ->TJ_DTORIGI), oTimes10, 100)
			_liCol1+=35
		ElseIf nCont <= 18
		   oPrn:SAY(_liCol2, 1125, "OS: "+STJ->TJ_ORDEM+" - "+DTOC(STJ->TJ_DTORIGI), oTimes10, 100)
			_liCol2+=35
		ElseIf nCont <= 24
		   oPrn:SAY(_liCol3, 1600, "OS: "+STJ->TJ_ORDEM+" - "+DTOC(STJ->TJ_DTORIGI), oTimes10, 100)
			_liCol3+=35
		EndIf
	
		DbSelectArea("STJ")
		DbSkip()
		
		nCont++
	EndDo
	RestArea(_aArea)
	
	li+=30
	
	//CASO TENHA MAIS DE UMA OS
	//IMPRIME A LINHA PARA SEPARAR AS
	//COLUNAS CONFORME LAYOUT
	If nCont > 1
	   If nCont > 6 .And. nCont <= 12
			oPrn:Line(_liIni, 0490, li, 0490)
	   ElseIf nCont > 12 .And. nCont <= 18
	      oPrn:Line(_liIni, 0490, li, 0490)
	      oPrn:Line(_liIni, 1100, li, 1100)
	   ElseIf nCont > 18 .And. nCont <= 24
	      oPrn:Line(_liIni, 0490, li, 0490)
	      oPrn:Line(_liIni, 1100, li, 1100)
	      oPrn:Line(_liIni, 1580, li, 1580)
	   EndIf
	EndIf
	
	//LINHA SEPARADORA
	oPrn:Line(li, 0010, li, 2340)
	
	li+=15
	
	//INDENIZACOES
	oPrn:SAY(li, 0850, "HISTำRICO DE INDENIZAวีES", oTimes12N, 100)
	_liIni := li+45
	li+=50
	nCont := 0
	_liCol1 := li
	_liCol2 := li
	_liCol3 := li
	
	DbSelectArea("SZB")
	DbSetOrder(2)
	DbSeek(xFilial("SZB")+(cAliasTmp)->TJ_CLIENTE+(cAliasTmp)->TJ_LOJA)
	Do While !EOF() .and. xFilial("SZB") == SZB->ZB_FILIAL .And. SZB->ZB_CLIENTE == (cAliasTmp)->TJ_CLIENTE .And. (cAliasTmp)->TJ_LOJA == SZB->ZB_LOJA
		
		If (cAliasTmp)->TJ_CODBEM != SZB->ZB_AFIXO
			DbSelectArea("SZB")
			DbSkip()
			LOOP
		EndIf
		
		If nCont <= 2
			oPrn:SAY(li, 0070, SZB->ZB_CODIGO+" - "+DTOC(SZB->ZB_DATA) + " - R$" + Transform(SZB->ZB_TOTAL, "9,999.99"), oTimes10, 100)
			li+=35
		ElseIf nCont <= 4 
			oPrn:SAY(_liCol1, 0570, SZB->ZB_CODIGO+" - "+DTOC(SZB->ZB_DATA) + " - R$" + Transform(SZB->ZB_TOTAL, "9,999.99"), oTimes10, 100)
			_liCol1+=35
		ElseIf nCont <= 6
		   oPrn:SAY(_liCol2, 1125, SZB->ZB_CODIGO+" - "+DTOC(SZB->ZB_DATA) + " - R$" + Transform(SZB->ZB_TOTAL, "9,999.99"), oTimes10, 100)
			_liCol2+=35
		ElseIf nCont <= 8
		   oPrn:SAY(_liCol3, 1600, SZB->ZB_CODIGO+" - "+DTOC(SZB->ZB_DATA) + " - R$" + Transform(SZB->ZB_TOTAL, "9,999.99"), oTimes10, 100)
			_liCol3+=35
		EndIf
		
		DbSelectArea("SZB")
		DbSkip()
		
		nCont++
	EndDo
	
	li+=30
	
	//CASO TENHA MAIS DE UMA INDENIZACAO
	//IMPRIME UMA LINHA PARA SEPARAR AS
	//DUAS COLUNAS
	If nCont > 1
	   If nCont > 2 .And. nCont <= 4
			oPrn:Line(_liIni, 0550, li, 0550)
	   ElseIf nCont > 4 .And. nCont <= 6
	      oPrn:Line(_liIni, 0550, li, 0550)
	      oPrn:Line(_liIni, 1100, li, 1100)
	   ElseIf nCont > 6 .And. nCont <= 8
	      oPrn:Line(_liIni, 0550, li, 0550)
	      oPrn:Line(_liIni, 1100, li, 1100)
	      oPrn:Line(_liIni, 1580, li, 1580)
	   EndIf
	EndIf
	
	//LINHA SEPARADORA
	oPrn:Line(li, 0010, li, 2340)
	
	oPrn:SAY(3065, 0070, Replicate("_",120), oTimes10N, 100)
	oPrn:SAY(3100, 0070, "NOME DO TECNICO", oTimes10N, 100)
	oPrn:SAY(3100, 1000, "ASSINATURA",oTimes10N, 100)
	oPrn:SAY(3100, 1850, "DATA ATENDIMENTO", oTimes10N, 100)
	
	oPrn:SAY(3180, 1000, "HORARIO ATENDIMENTO: INICIO __________:___________", oTimes12N, 100)
	oPrn:SAY(3230, 1280, "                        FIM __________:___________", oTimes12N, 100)
	
	(cAliasTmp)->(dbskip())
	
	//AJUSTA A VARIAVEL li PARA GERAR UMA NOVA PAGINA
	li := 4000
	_liCol1 := 0
	_liCol2 := 0
	_liCol3 := 0
	_aMemo := {}
	
End Do
(cAliasTmp)->(DbCloseArea())
RestArea(_aArea)

//Encerra pagina da ordem de servico
oPrn:EndPage()

//MOSTRA NA TELA AS ORDENS
oPrn:Preview()

oPrn:End()

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ VALIDPERG ณ Autor ณ TOTVS                ณ Data ณ25/01/2008ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Cria perguntas no SX1. Se a pergunta ja existir, atualiza. ณฑฑ
ฑฑณ          ณ Se houver mais perguntas no SX1 do que as definidas aqui,  ณฑฑ
ฑฑณ          ณ deleta as excedentes do SX1.                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
/*Static Function _ValidPerg()

local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05   F3      PYME   GRPSXG
AADD(_aRegs,{cPerg, "01", "Ordem de Servico De?          ", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",           "mv_par01", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "STJ",   "S",   ""})
AADD(_aRegs,{cPerg, "02", "Ordem de Servico Ate?         ", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",           "mv_par02", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "STJ",   "S",   ""})
AADD(_aRegs,{cPerg, "03", "Data da OS De?                ", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",           "mv_par03", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",      "S",   ""})
AADD(_aRegs,{cPerg, "04", "Data da OS Ate?               ", "",    "",    "mv_ch4", "D", 08, 0,  1,     "G", "",           "mv_par04", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",      "S",   ""})
AADD(_aRegs,{cPerg, "05", "Status da OS?                 ", "",    "",    "mv_ch5", "N", 01, 0,  1,     "C", "",           "mv_par05", "Abertas",          "",                 "",                 "",   "",   "Fechadas",        "",                "",                "",   "",   "Todas", "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",      "S",   ""})

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
AADD (_aHelps, {"01", {"Inicio de intervalo de codigos de ordens", "de servi็o.                             ", "                                        "}})
AADD (_aHelps, {"02", {"Final de intervalo de codigos de ordens ", "de servi็o.                             ", "                                        "}})
AADD (_aHelps, {"03", {"Inicio de intervalo de datas de inicio  ", "de ordens de servi็o.                   ", "                                        "}})
AADD (_aHelps, {"04", {"Final de intervalo de datas de inicio de", "ordens de servi็o.                      ", "                                        "}})
AADD (_aHelps, {"05", {"Status das ordens de servi็o: Abertas,  ", "Fechadas ou Todas.                      ", "                                        "}})

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
		RecLock("SX1", .T.)
	Else
		RecLock("SX1", .F.)
	Endif
	For _j := 1 to FCount ()
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. Left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut(_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock()
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock("SX1", .F.)
		dbdelete()
		msunlock()
	endif
	dbskip()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
	PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
Next

Restarea(_aArea)

Return*/