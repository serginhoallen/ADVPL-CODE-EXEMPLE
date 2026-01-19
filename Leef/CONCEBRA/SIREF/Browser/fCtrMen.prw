
#INCLUDE "TOTVS.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fCtrMen  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/11/17       ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@godados.com								  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para o browser de controle dos balancetes mensais	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
user function fCtrMen()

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
        {"Detalhar","u_fDetalhar('ZZJ',ZZJ->(RecNo()))",0,2} ,;
        {"Incluir","u_fIncPer",0,3} ,;
        {"Legenda"    , "U_xMenLeg", 0, 5 },;
        {"Status","u_SIREF02A('ZZJ',ZZJ->(RecNo()))",0,6},;
        {"Relatorio","U_SIREFR01('ZZJ',ZZJ->(RecNo()))",0,6},;
        {"Enviar"    , "U_fEnvMes('ZZJ',ZZJ->(RecNo()))", 0, 5 } }

    Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

    Private cString := "ZZJ"

    dbSelectArea("ZZJ")
    ZZJ->(dbSetOrder(1))

    aCores :=   {{'ZZJ->ZZJ_STATUS == "2"', 'BR_VERDE'},;
        {'ZZJ->ZZJ_STATUS == "0"','BR_AZUL'},;
        {'ZZJ->ZZJ_STATUS == "1"' , 'BR_VERMELHO' }}

    mBrowse( 6,1,22,75,"ZZJ",,,,,6,aCores)

return

user function fDetalhar(gdAlias,gdRecno)
    Local aArea := getArea()
    Local aIndex := {}
    Local cFiltro := ""

    Private aRotina := { {"Pesquisar","AxPesqui",0,1} ,;
        {"Incluir","u_fIncBal",0,3} ,;
        {"Status","u_SIREF01A('ZZK',ZZK->(RecNo()))",0,5},;
        { "Legenda", "U_xBalLeg", 0, 5 } }

    dbSelectArea(gdAlias)
    dbGoTo(gdRecno)

    cFiltro := "ZZK_PERIOD == '"+alltrim(ZZJ->ZZJ_PERIOD)+"'"

    Private bFiltraBrw := { || FilBrowse( "ZZK" , @aIndex , @cFiltro ) } //Determina a Expressao do Filtro Private cCadastro := "Exemplo de Filtro da mBrowse usando FilBrowse" Eval( bFiltraBrw ) //Efetiva o Filtro antes da Chamada a mBrowse

    Eval( bFiltraBrw )

	/*
	[n][1]  -->  Descrição do campo
	[n][2]  -->  Nome do campo
	[n][3]  -->  Tipo do dado: “C” (caracter), “N” (numérico), “D” (data), etc.
	[n][4]  -->  Tamanho
	[n][5]  -->  Número de casas decimais
	[n][6]  -->  Picture (formatação dos dados)
	*/

    aCores :=   {{'ZZK->ZZK_STATUS == "0"','BR_VERDE'},;
        {'ZZK->ZZK_STATUS == "1"' , 'BR_VERMELHO' }}

    mBrowse( 6,1,22,75,"ZZK",,,,,6,aCores)

EndFilBrw( "ZZK" , @aIndex )

restArea(aArea)
return

user function fIncPer()
    local aArea := getArea()
    Private cPerg := "fIncPer"
    Private cPeriodo := ""

    ValidPerg()

    if !Pergunte(cPerg,.T.)
        restArea(aArea)
        return
    endif

    cPeriodo := MV_PAR01

    if cPeriodo < '201309'
        MsgStop("Nao e permitido o envio de periodos inferiores a 201309")
        restArea(aArea)
        return
    endif

    dbSelectArea("ZZJ")
    ZZJ->(dbSetOrder(1))

    if !(ZZJ->(DbSeek(xFilial("ZZJ") + cPeriodo)))

        Begin Transaction

            RecLock("ZZJ",.T.)
            ZZJ->ZZJ_FILIAL := xFilial("ZZJ")
            ZZJ->ZZJ_PERIOD := alltrim(cPeriodo)
            ZZJ->ZZJ_STATUS := '1'
            MsUnlock()

            Processa({|| U_fBalancetes(cPeriodo)}, "Processando...")


        END Transaction

    else
        MsgStop("Periodo "+alltrim(cPeriodo)+" ja gerado, por favor verificar periodo")
    endif
    restArea(aArea)
return


Static Function ValidPerg()
    _sAlias	:=	Alias()
    dbSelectArea("SX1")
    dbSetOrder(1)
    cPerg 	:=	PADR(cPerg,10)

    u_xPutSx1(     cPerg,"01","Periodo(AAAAMM)  ?","."     ,"."       ,"mv_CH1","C",06,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","")


    dbSelectArea(_sAlias)

Return


user Function xMenLeg()

    aLegenda := { { "BR_VERMELHO",    "Balancetes Gerados"   },;
        { "BR_VERDE",     "Balancetes Enviados" },;    
        {"BR_AZUL", "Periodo Finalizado"} }


    BRWLEGENDA( cCadastro, "Legenda", aLegenda )

Return .T.

user Function xBalLeg()

    aLegenda := { { "BR_VERMELHO",    "Balancetes Gerados"   },;
        { "BR_VERDE",     "Balancetes Enviados" }}    
       


    BRWLEGENDA( cCadastro, "Legenda", aLegenda )

Return .T.
