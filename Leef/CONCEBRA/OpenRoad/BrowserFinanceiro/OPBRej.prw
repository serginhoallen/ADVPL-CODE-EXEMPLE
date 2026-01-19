
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ OPBRej  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04     	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para executar efetivacao de perda de titulos    	  ¦¦¦
¦¦¦originados na integração OpenRoad X Protheus							  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function OPBRej()
	local aArea := getArea()
	LOCAL aIndex := {}
	Local cFiltro := "" //Expressao do Filtro

	local DtConDe := StoD("")
	local DtConAte := StoD("")
	local CCusDe := ""
	local CCusDe := ""
	local PrefDe := ""
	local PrefAte := ""
	
	Private gwAlias := "SE1"
	
	Private cCadastro := "Efetivacao Perda"
	Private cPerg := 'OPBREJ'
	Private aCores := {}
	Private aLegenda := {}

	Private aRotina := {{ "Efetivar Perda"	,"U_fPerda(gwAlias,SE1->(RecNo()))"		,0	,4	,0,.T.},;
	{ "Estorno Perda"	,"U_fEstPer(gwAlias,SE1->(RecNo()))"		,0	,4	,0,.T.},;
	{"Visualizar","FA280Visua",0,2},;
	{ "Legenda"    , "U_xLegOPBREJ()", 0, 5 }}

	Private bFiltraBrw := { || FilBrowse( "SE1" , @aIndex , @cFiltro ) } //Determina a Expressao do Filtro Private cCadastro := "Exemplo de Filtro da mBrowse usando FilBrowse" Eval( bFiltraBrw ) //Efetiva o Filtro antes da Chamada a mBrowse 
	Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

	ValidPerg()
	if !Pergunte(cPerg,.T.)
		return
	endif

	DtConDe := MV_PAR01
	DtConAte := MV_PAR02
	CCusDe := MV_PAR03
	CCusAte := MV_PAR04
	PrefDe := MV_PAR05
	PrefAte := MV_PAR06


	cFiltro := "E1_TIPO == 'PR '"
	cFiltro += " .AND. (DtoS(E1_XDTCON) >= '"+DtoS(DtConDe)+"' .AND. DtoS(E1_XDTCON) <= '"+DtoS(DtConAte)+"')" //Expressao do Filtro
	cFiltro += " .AND. (E1_CCUSTO >= '"+CCusDe+"' .AND. E1_CCUSTO <= '"+CCusAte+"')"
	cFiltro += " .AND. (E1_PREFIXO >= '"+PrefDe+"' .AND. E1_PREFIXO <= '"+PrefAte+"')"
	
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


	DbSelectArea("SE1")
	SE1->(DbSetOrder(1))

	Eval( bFiltraBrw )

	aCores :=   {{'SE1->E1_SALDO <> 0 .AND. SE1->E1_XTPPR == "1"', 'BR_VERDE'},;
	{'SE1->E1_SALDO <> 0 .AND. SE1->E1_XTPPR == "2"','BR_LARANJA'},;
	{'SE1->E1_SALDO = 0' , 'BR_VERMELHO' }}

	mBrowse( 6,1,22,75,"SE1",,,,,6,aCores)

	EndFilBrw( "SE1" , @aIndex )

	restArea(aArea)

return


static function ValidPerg()

	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)
	cPerg 	:=	PADR(cPerg,10)
	u_xPutSx1(cPerg,"01","Dt. Contabil De     ?","."     ,"."       ,"mv_CH1","D",01,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","")
	u_xPutSx1(cPerg,"02","Dt. Contabil Ate    ?","."     ,"."       ,"mv_CH2","D",02,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","")
	u_xPutSx1(cPerg,"03","C.Custo Ate         ?","."     ,"."       ,"mv_CH3","C",09,0,0,"G","","CTT","","","MV_PAR03","","","","","","","","","","","","","","","","")
	u_xPutSx1(cPerg,"04","C.Custo Ate         ?","."     ,"."       ,"mv_CH4","C",09,0,0,"G","","CTT","","","MV_PAR04","","","","","","","","","","","","","","","","")
	u_xPutSx1(cPerg,"05","Prefixo De	      ?","."     ,"."       ,"mv_CH5","C",03,0,0,"G","","","","","MV_PAR05","","","","","","","","","","","","","","","","")
	u_xPutSx1(cPerg,"06","Prefixo Ate         ?","."     ,"."       ,"mv_CH6","C",03,0,0,"G","","","","","MV_PAR06","","","","","","","","","","","","","","","","")

	dbSelectArea(_sAlias)

Return  

user Function xLegOPBREJ()

	aLegenda := { { "BR_VERDE",     "Provisorio Aberto" },;
	{"BR_LARANJA", "Provisorio Rejeitado"},;
	{ "BR_VERMELHO",    "Provisorio com Perda"   } }


	BRWLEGENDA( cCadastro, "Legenda", aLegenda )

Return .T.
