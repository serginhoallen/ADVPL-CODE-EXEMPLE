#include 'protheus.ch'
#include 'parmtype.ch'
#include "TOPCONN.CH"
#DEFINE  ENTER CHR(13)+CHR(10) //20180706

user function DWPOMS03()


	Local cGetNF:= Space(9)
	Local cGetSe:= Space(3)
	Local dGetDT:= CtoD("")
	Local nX := 0
	local _sFiltro := ""
	
	Local aPosObj   := {}
	Local aObjects  := {}
	Local aSize     := {}
	Local aInfo     := {}
	
	Private cPerg     := PADR("DWPOMS03",LEN(SX1->X1_GRUPO))

	Private aDados:= {}
	Private oDlg  := Nil
	Private oBrw  := Nil
	Private oGetNF:= Nil
	Private oGetSe:= Nil
	Private oGetDt:= Nil
	Private oNo   := LoadBitmap(GetResources(), "LBNO")
	Private oOk   := LoadBitmap(GetResources(), "LBTIK")
	Private nopc  := 0

	//AADD(aDados, {.T., '', '', '', ''})


	//Pergunta, e gera array com dados
	ValidPerg()
	If !Pergunte(cPerg,.T.)
		Return
	Endif


	_CriaDados(@aDados)
	
	If Empty(aDados)
		Return
	Else
		aSize   := MsAdvSize()
		AADD( aObjects, { 100, 100, .T., .T. } )
		
		aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
		aPosObj := MsObjSize( aInfo, aObjects,.T.)
		
		
		aPosObj[1,4] := aPosObj[1,4]  //espaço para os botões inferiores
		
	
		DEFINE MSDIALOG oDlg FROM aSize[7],0 TO aSize[6],aSize[5] PIXEL TITLE 'Geração de Arquivos para RoadWay (Way Data Solution)'
	
		oBrw:= TCBrowse():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,4],aPosObj[1,3] -55 , , {'', 'Rota', 'Cidade', 'Quant. Ped', 'Arquivo'}, {20, 40, 100, 40, 90}, oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,,)
		oBrw:SetArray(aDados)
		oBrw:bLine:= {|| {IIF(	aDados[oBrw:nAt, 01], oOk, oNo),;
			aDados[oBrw:nAt, 02],;
			aDados[oBrw:nAt, 03],;
			Alltrim(Transform(aDados[oBrw:nAt, 04],"@e 999,999,999,999")),;
			aDados[oBrw:nAt, 05]}}
	
		TButton():New(015, 010, "Marcar Todos" 		, oDlg,{|| MarkAll(@aDados,.T.) },50,010,,,.F.,.T.,.F.,,.F.,,,.F. )
		TButton():New(015, 070, "Desmarcar Todos"	, oDlg,{|| MarkAll(@aDados,.F.) },50,010,,,.F.,.T.,.F.,,.F.,,,.F. )
	
		TButton():New(aPosObj[1,3] - 15 , aPosObj[1,4] - 230	, "Limpar Arquivos" , oDlg,{|| _Limpar(@aDados) },40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
		TButton():New(aPosObj[1,3] - 15 , aPosObj[1,4] - 160, "Gerar Arquivos" , oDlg,{|| _GeraArq(@aDados)},40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
		TButton():New(aPosObj[1,3] - 15 , aPosObj[1,4] - 90, "Fechar"	, oDlg,{||  oDlg:End()},40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
	
	
		// Evento de duplo click na celula
		oBrw:bLDblClick   := {|| AcaoOnClick()}
	
		ACTIVATE MSDIALOG oDlg CENTERED
	
		/*IF nOpc == 1
	
		ELSE
		return(.F.)
		ENDIF*/
	EndIf
Return        


Static Function _CriaDados(aDados)

	Local _cQuery := ""

	_cQuery := " SELECT A1_VEND, A1_MUN, COUNT(C5_NUM) QPED " + ENTER  
	_cQuery += " FROM ( SELECT DISTINCT A1_VEND, A1_MUN, C5_NUM " + ENTER
	_cQuery += " FROM " + RetSQLTab("SC5") + " " + ENTER 
	_cQuery += " 				 LEFT JOIN" + RetSQLTab("SC6") + " ON C6_FILIAL = C5_FILIAL " + ENTER
	_cQuery += " 									 AND C6_NUM = C5_NUM " + ENTER
	_cQuery += " 									 AND C6_CLI = C5_CLIENT " + ENTER
	_cQuery += " 									 AND C6_LOJA = C5_LOJACLI " + ENTER
	_cQuery += "				 LEFT JOIN" + RetSQLTab("SA1") + " ON A1_COD = C5_CLIENT " + ENTER
	_cQuery += " 									 AND A1_LOJA = C5_LOJACLI " + ENTER
	_cQuery += "	   WHERE  C5_FILIAL = '" + xFilial("SC5") + "' " + ENTER 
	_cQuery += "	   	 AND  SC5.D_E_L_E_T_ = ' '  AND SC5.D_E_L_E_T_='' " + ENTER  
	_cQuery += "	   	 AND SC6.D_E_L_E_T_=''  AND SA1.D_E_L_E_T_='' " + ENTER 
	_cQuery += "	   	 AND C6_CF IN ('5405', '5102', '5910') " + ENTER 
	If !Empty(mv_par03)
		_cQuery += " 		 AND C5_VEND1 IN "+FormatIN(AllTrim(MV_PAR03),";") + ENTER
	EndIf
	_cQuery += " 		 AND C5_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' " + ENTER
	//_cQuery += "		 AND C5_NUM BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR05+"'  ) PED " + ENTER - 20180906
	If !Empty(mv_par04) .OR. !Empty(mv_par05)
		_cQuery += "		 AND C5_NUM BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR05+"' " + ENTER
	EndIf
	If !Empty(mv_par06) .OR. !Empty(mv_par07)
		_cQuery += "		 AND C5_NOTA BETWEEN '"+MV_PAR06+"' AND '"+MV_PAR07+"' " + ENTER
	EndIf
	_cQuery += " ) PED " + ENTER
	_cQuery += " GROUP BY A1_VEND, A1_MUN  ORDER BY A1_VEND, A1_MUN  

	TcQuery _cQuery new Alias _TRB
	_TRB->(dbgoTop())
	
	
	If !_TRB->(EOF())
		Do While !_TRB->(EOF())
	
			AADD(aDados, {.T., _TRB->A1_VEND, _TRB->A1_MUN, _TRB->QPED, Space(60)})
	
			_TRB->(dbskip())
		Enddo
	Else
		MsgAlert("Não foram encontrados dados para os parâmetros utilizados", "Aviso")
	EndIf
	_TRB->(dbclosearea())

Return()





Static Function _GeraArq(aDados)


	Local _cQuery := ""
	Local _cRotas := ""
	Local _cMun   := ""
	Local _cCamArq := "\roteiros\way\"
	Local _cNome := ""
	Local _cPula := CHR(13)+CHR(10)

	For nX := 1 to Len(aDados)

		If aDados[nX , 1] == .T. //para todos os dados do array ele testa se esta marcado o checkbox para deletar do banco
			If !Alltrim(aDados[nX,2]) $ _cRotas
				_cRotas += Alltrim(aDados[nX,2])+","
			Endif
			
			If !Alltrim(aDados[nX,3]) $ _cMun
				_cMun += Alltrim(aDados[nX,3])+","
			Endif

		Endif

	Next nX


	//Abre campo para informar nome do arquivo, vai salvar no local já determinado.

	_cNome := U__Get ("Nome Arquivo", ;
	"C", ;
	30, ;
	"", ;
	"", ;
	Space(60)	,;
	"Arquivo")



	_cCamArq := _cCamArq+Alltrim(_cNome)+".csv"	

	//Corrige ultimo caracter
	_cRotas := Substring(_cRotas,1,Len(_cRotas)-1)
	_cMun   := Substring(_cMun,1,Len(_cMun)-1)

	//20180607 - A informação de Volumes foi substituída pela cubagem
	If mv_par08 == 1
		//_cQuery := " SELECT C5_CLIENTE, C5_NUM, SUM((ROUND((B5_ALTURLC*B5_COMPRLC*B5_LARGLC),4)*C6_QTDVEN)) VOLUMES, C5_PBRUTO, SUM(C6_VALOR) AS VALOR " + ENTER - 20180913
		_cQuery := " SELECT C5_CLIENTE, C5_NOTA, C5_NUM, SUM((ROUND((B5_ALTURLC*B5_COMPRLC*B5_LARGLC),4)*C6_QTDVEN)) VOLUMES, C5_PBRUTO, SUM(C6_VALOR) AS VALOR " + ENTER
	Else
		_cQuery := " SELECT A1_NOME, RTRIM(A1_END) + ' - ' + RTRIM(A1_MUN) + ' - ' + RTRIM(A1_EST) 'ENDERECO', C5_PBRUTO, '', '', '', '', '', '', C5_NUM, 
		_cQuery += " '', '', '', '', '', '', SUM((ROUND((B5_ALTURLC*B5_COMPRLC*B5_LARGLC),4)*C6_QTDVEN)) VOLUMES, SUM(C6_VALOR) AS VALOR, '', '', '' " + ENTER 
	EndIf
	_cQuery += " FROM " + RetSQLTab("SC5") + " " + ENTER 
	_cQuery += " 				 LEFT JOIN" + RetSQLTab("SC6") + " ON C6_FILIAL = C5_FILIAL " + ENTER
	_cQuery += " 									 AND C6_NUM = C5_NUM " + ENTER
	_cQuery += " 									 AND C6_CLI = C5_CLIENT " + ENTER
	_cQuery += " 									 AND C6_LOJA = C5_LOJACLI " + ENTER
	_cQuery += "				 LEFT JOIN" + RetSQLTab("SA1") + " ON A1_COD = C5_CLIENT " + ENTER
	_cQuery += " 									 AND A1_LOJA = C5_LOJACLI " + ENTER
	_cQuery += "				 LEFT JOIN" + RetSQLTab("SB5") + " ON C6_PRODUTO = B5_COD " + ENTER
	_cQuery += " WHERE SC5.D_E_L_E_T_ = '' AND SC6.D_E_L_E_T_ = '' " + ENTER
	_cQuery += "   AND SA1.D_E_L_E_T_ = '' " + ENTER
	_cQuery += "   AND C6_CF IN ('5405', '5102', '5910') " + ENTER
	If !Empty(mv_par03)
		_cQuery += "   AND C5_VEND1 IN "+FormatIN(AllTrim(MV_PAR03),";") + ENTER
		_cQuery += "   AND A1_VEND IN "+FormatIN(AllTrim(MV_PAR03),";") + ENTER
	EndIf
	_cQuery += "   AND C5_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' " + ENTER
	If !Empty(mv_par04) .OR. !Empty(mv_par05)
		_cQuery += "		 AND C5_NUM BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR05+"' " + ENTER
	EndIf
	If !Empty(mv_par06) .OR. !Empty(mv_par07)
		_cQuery += "		 AND C5_NOTA BETWEEN '"+MV_PAR06+"' AND '"+MV_PAR07+"' " + ENTER
	EndIf
	_cQuery += "   AND A1_MUN IN "+FormatIN(_cMun,",") + ENTER
	If mv_par08 == 1
		//_cQuery += " GROUP BY C5_CLIENTE, C5_NUM, C5_PBRUTO " + ENTER - 20180913
		_cQuery += " GROUP BY C5_CLIENTE, C5_NOTA, C5_NUM, C5_PBRUTO " + ENTER
		_cQuery += " ORDER BY C5_CLIENTE "
	Else
		_cQuery += "  GROUP BY A1_NOME, A1_END, A1_MUN, A1_EST, C5_PBRUTO, C5_NUM " + ENTER
		_cQuery += " ORDER BY A1_NOME "
	EndIf
	

	//Gera arquivos


	TcQuery _cQuery new Alias _TRB

	_TRB->(dbgoTop())


	If mv_par08 == 1
		_cStr := ''
		Do While !_TRB->(EOF())
		
	
			_cStr += _TRB->C5_CLIENTE+";"
			_cStr += _TRB->C5_NOTA+";" //_cStr += _TRB->C5_NUM+";" - 20180913
			_cStr += Alltrim(TRANSFORM(_TRB->VOLUMES,"@E 999999.999"))+";"
			_cStr += Alltrim(TRANSFORM(_TRB->C5_PBRUTO,"@E 999999.999"))+";"
			_cStr += Alltrim(TRANSFORM(_TRB->VALOR,"@E 999999.99"))
			_cStr += _cPula
			
			_TRB->(dbskip())
	
		Enddo
		_TRB->(dbclosearea())
	Else
		_cStr := 'Titulo; Endereço Completo; Peso Carga (KG); Janela de Horário Inicial; Janela de Horário Final; Tempo de Serviço; Anotações; Laitutde; Longitude; '
		_cStr += 'Identificação de Referência; Habilidades Necessárias; Habilidade Opcional; Pessoa de Contato; Telefone de Contato; A hora de Início 2; A hora de Fim 2; '
		_cStr += 'Cubagem(m3); Valor de Carga; Prioridade; Sms; E-mail de contato' + ENTER
		Do While !_TRB->(EOF())
		
	
			_cStr += _TRB->A1_NOME+";"
			_cStr += _TRB->ENDERECO+";"
			_cStr += Alltrim(TRANSFORM(_TRB->C5_PBRUTO,"@E 999999.999"))+";"
			_cStr += " ; ; ; ; ; ; "
			_cStr += _TRB->C5_NUM+";"		
			_cStr += " ; ; ; ; ; ; "							
			_cStr += Alltrim(TRANSFORM(_TRB->VOLUMES,"@E 999999.999"))+";"
			_cStr += Alltrim(TRANSFORM(_TRB->VALOR,"@E 999999.99"))
			_cStr += " ; ; ; "
			_cStr += _cPula
			
			_TRB->(dbskip())
	
		Enddo
		_TRB->(dbclosearea())
	EndIf
	

	MemoWrite(_cCamArq, _cStr)


	//Salva nome do arquivo nos dados marcados

	For nX := 1 to Len(aDados)
		If aDados[nX , 1] == .T. //para todos os dados do array ele testa se esta marcado o checkbox para deletar do banco
			aDados[nX , 5] := _cCamArq
			aDados[nX , 1] := .F.
		Endif
	Next nX

	//Inverte seleção
	For nX := 1 to Len(aDados)
		if Empty(aDados[nX , 5]) //apenas os não gerados
			aDados[nX , 1] := !aDados[nX , 1]
		Endif
	Next nX
	
	oBrw:SetArray(aDados)
	
	oBrw:bLine:= {|| {IIF(	aDados[oBrw:nAt, 01], oOk, oNo),;
		aDados[oBrw:nAt, 02],;
		aDados[oBrw:nAt, 03],;
		Transform(aDados[oBrw:nAt, 04],"@e 999,999,999,999.99"),;
		aDados[oBrw:nAt, 05]}}
		
	
	
Return


// --------------------------------------------------------------------------
// Filtra registros no markbrowse
Static Function _Limpar (aDados,cGetNF, cGetSe, dGetDT, _sFiltro)






Return


Static Function MarkAll(_aMark,_lMark)

	For _i := 1 to Len(_aMark)
		if !_lMark .or. (_lMark .and. Empty(_aMark[_i , 5]) )	
		
			_aMark[_i,01] := _lMark
		Endif
	next

	// Seta vetor para a browse
	oBrw:SetArray(_aMark)

	// Monta a linha a ser exibina no Browse
	oBrw:bLine:= {|| {IIF(	_aMark[oBrw:nAt, 01], oOk, oNo),;
	_aMark[oBrw:nAt, 02],;
	_aMark[oBrw:nAt, 03],;
	alltrim(Transform(_aMark[oBrw:nAt, 04],"@e 999,999,999,999")),;
	_aMark[oBrw:nAt, 05]}}

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AcaoOnClick() ³ Autor ³ Lucas Rodrigues   ³ Data ³17/08/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função do duplo clique na linha. Atualiza a opção de edição³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FB101CTB                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AcaoOnClick()

	IF oBrw:ColPos() == 1
		aDados[oBrw:nAt][1] := !aDados[oBrw:nAt][1]
	endif

Return


Static Function ValidPerg()
	Local _aRegsPerg  := {}

	aadd (_aRegsPerg, {01, "Emissão de:    ", "D", 08, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {02, "Emissão até:   ", "D", 08, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {03, "Vendedores	   ", "C", 50, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {04, "Pedido de:	   ", "C", 09, 0,  "",   "SC5", {},                        	  ""})
	aadd (_aRegsPerg, {05, "Pedido até:	   ", "C", 09, 0,  "",   "SC5", {},                           ""})	
	aadd (_aRegsPerg, {06, "Nota de:	   ", "C", 09, 0,  "",   "SF2", {},                        	  ""})
	aadd (_aRegsPerg, {07, "Nota até:	   ", "C", 09, 0,  "",   "SF2", {},                           ""})		
	aadd (_aRegsPerg, {08, "Arquivo para:  ", "C", 30, 0,  "",   "   ", {"Way", "SimpliRoute"},		  ""})

	U_ValPerg (cPerg, _aRegsPerg)

Return