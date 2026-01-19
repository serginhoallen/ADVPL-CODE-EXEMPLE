
#INCLUDE "TOTVS.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fCtrAno  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/11/17       ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@godados.com								  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para o browser de controle dos balancetes anuais	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
user function fCtrAno()

	Private cCadastro := "Controle de Envio"

    /*
	Rotina 
	1. Nome a aparecer no cabecalho
	2. Nome da Rotina associada    
	3. Reservado                       
	4. Tipo de Transação a ser efetuada:     

	1 - Pesquisa e Posiciona em um Banco de Dados  
	2 - Simplesmente Mostra os Campos
	3 - Inclui registros no Bancos de Dados             
	4 - Altera o registro corrente

	5 - Remove o registro corrente do Banco de Dados 
	5. Nivel de acesso                                   
	6. Habilita Menu Funcional
	*/

	Private aRotina := { {"Pesquisar","AxPesqui",0,1} ,;
		{"Detalhar","u_fDetAno('ZZM',ZZM->(RecNo()))",0,2} ,;
		{"Incluir","u_fIncAno",0,3} ,;
		{"Legenda"    , "U_xAnoLeg", 0, 5 },;
		{"Status","u_SIREF04A('ZZM',ZZM->(RecNo()))",0,6},;
		{"Relatorio","U_SIREFR02('ZZM',ZZM->(RecNo()))",0,6},;
		{"Enviar"    , "U_fEnvAno('ZZM',ZZM->(RecNo()))", 0, 5 } }

	Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

	Private cString := "ZZM"

	dbSelectArea("ZZM")
	ZZM->(dbSetOrder(1))

	aCores :=   {{'ZZM->ZZM_STATUS == "2"', 'BR_VERDE'},;
		{'ZZM->ZZM_STATUS == "0"','BR_AZUL'},;
		{'ZZM->ZZM_STATUS == "1"' , 'BR_VERMELHO' }}

	mBrowse( 6,1,22,75,"ZZM",,,,,6,aCores)

return

user function fDetAno(gdAlias,gdRecno)
	Local aArea := getArea()
	Local aIndex := {}
	Local cFiltro := ""

	Private aRotina := { {"Pesquisar","AxPesqui",0,1} ,;
		{"Incluir","u_fIncFim",0,3} ,;
		{"Status","u_SIREF03A('ZZN',ZZN->(RecNo()))",0,5},;
		{ "Legenda", "U_xAnoLeg", 0, 5 } }

	dbSelectArea(gdAlias)
	dbGoTo(gdRecno)

	cFiltro := "ZZN_ANO == '"+alltrim(ZZM->ZZM_ANO)+"'"

	Private bFiltraBrw := { || FilBrowse( "ZZN" , @aIndex , @cFiltro ) } //Determina a Expressao do Filtro Private cCadastro := "Exemplo de Filtro da mBrowse usando FilBrowse" Eval( bFiltraBrw ) //Efetiva o Filtro antes da Chamada a mBrowse

	Eval( bFiltraBrw )

	/*
	[n][1]  -->  Descrição do campo
	[n][2]  -->  Nome do campo
	[n][3]  -->  Tipo do dado: “C” (caracter), “N” (numérico), “D” (data), etc.
	[n][4]  -->  Tamanho
	[n][5]  -->  Número de casas decimais
	[n][6]  -->  Picture (formatação dos dados)
	*/

	aCores :=   {{'ZZN->ZZN_STATUS == "2"', 'BR_VERDE'},;
		{'ZZN->ZZN_STATUS == "0"','BR_AZUL'},;
		{'ZZN->ZZN_STATUS == "1"' , 'BR_VERMELHO' }}

	mBrowse( 6,1,22,75,"ZZN",,,,,6,aCores)

EndFilBrw( "ZZN" , @aIndex )

restArea(aArea)
return

user function fIncAno()
	local aArea := getArea()
	Private cPerg := "fIncAno"
	Private cAno := ""

	ValidPerg()

	if !Pergunte(cPerg,.T.)
		restArea(aArea)
		return
	endif

	cAno := MV_PAR01

	if cAno < '2013'
		MsgStop("Nao e permitido o envio de anos inferiores a 2013")
		restArea(aArea)
		return
	endif

	dbSelectArea("ZZM")
	ZZM->(dbSetOrder(1))

	if !(ZZM->(DbSeek(xFilial("ZZM") + cAno)))

		Begin Transaction

			RecLock("ZZM",.T.)
			ZZM->ZZM_FILIAL := xFilial("ZZM")
			ZZM->ZZM_ANO := alltrim(cAno)
			ZZM->ZZM_STATUS := '1'
			MsUnlock()

			Processa({|| U_fBalFinal(cAno)}, "Processando...")


		END Transaction

	else
		MsgStop("Ano "+alltrim(cAno)+" ja gerado, por favor verificar Ano")
	endif
	restArea(aArea)
return


Static Function ValidPerg()
	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)
	cPerg 	:=	PADR(cPerg,10)

	u_xPutSx1(     cPerg,"01","Ano(AAAA)  ?","."     ,"."       ,"mv_CH1","C",04,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","")


	dbSelectArea(_sAlias)

Return


user Function xAnoLeg()

	aLegenda := { {"BR_VERMELHO","Balancetes Gerados"} ,;
		{"BR_VERDE","Balancetes Enviados" },;
    	{"BR_AZUL", "Ano Finalizado"} }


	BRWLEGENDA( cCadastro, "Legenda", aLegenda )

Return .T.
