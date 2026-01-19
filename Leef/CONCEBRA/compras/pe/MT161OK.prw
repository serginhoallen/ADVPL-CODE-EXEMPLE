#Include "PROTHEUS.CH"    
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MT161OK  ¦ Autor ¦      ¦ Data ¦ 2018/09/06				  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Localizacao ¦ O ponto de entrada MT161OK está localizado, após a 	  ¦¦¦ 
¦¦¦montagem da Dialog da análise da cotação. É acionado quando o usuário  ¦¦¦ 
¦¦¦clica no botão "Salvar".												  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦O ponto de entrada MT161OK é usado para validar as propostas¦¦¦ 
¦¦¦dos fornecedores no momento da gravação da análise da cotação. 		  ¦¦¦
¦¦¦Se .T. finaliza o processo. Se .F., interrompe o processo.		 	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Parametros ¦															  ¦¦¦
¦¦¦PARAMIXB[1]	Array	Array com todos os dados da analise da cotação.	  ¦¦¦
¦¦¦PARAMIXB[2]	Caracter	Tipo do documento escolhido para a geração	  ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Retorno ¦                                                              ¦¦¦
¦¦¦lRet Lógico .T. Finaliza o processo. / .F. interrompe o processo 	  ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


User Function MT161OK
	local lRet := .T.
	local aDados := PARAMIXB[1]
	local cTipo := PARAMIXB[2]
	local aArea := getArea()
	public cMotivo := ""
	public cCompMo := CriaVar("C8_XCOMMOT")
	public cDescMo := CriaVar("C7_XDESCMO")

	lRet := fEscMotivo()

	restArea(aArea)
return lRet


static function fEscMotivo()
	local lRet := .T.
	local lEscMot := GetMv("MV_XESCMO",,.F.)
	Local oButton1
	Local oButton2
	Local oGet1
	Local cGet1 := space(TamSx3("C8_XDESCMO")[1])
	Local oSay1
	Static oDlg
	
	if !lEscMot
		return .T.
	endif
	
	
	while empty(cMotivo)
		lRet :=	u_MarkMotivo()
		if !lRet
			return lRet
		endif
		if empty(cMotivo)
			MsgStop("E necessario informar o motivo.")
		endif
	enddo
	
	DbSelectArea("SX5")
	SX5->(DbSetOrder(1))//X5_FILIAL, X5_TABELA, X5_CHAVE, R_E_C_N_O_, D_E_L_E_T_
	
	if SX5->(DbSeek(xFilial("SX5") + 'Z2' + cMotivo))
		cDescMo := SX5->X5_DESCRI
	endif
	
	DEFINE MSDIALOG oDlg TITLE "Complemento Motivo" FROM 000, 000  TO 210, 500 COLORS 0, 16777215 PIXEL
	
	@ 025, 060 MSGET oGet1 VAR cGet1 SIZE 175, 027 OF oDlg COLORS 0, 16777215 PIXEL
	@ 025, 012 SAY oSay1 PROMPT "Complemento Motivo" SIZE 040, 017 OF oDlg COLORS 0, 16777215 PIXEL
	@ 087, 022 BUTTON oButton1 PROMPT "Cancelar" SIZE 037, 012 OF oDlg PIXEL ACTION lRet := fCancel()
	@ 087, 185 BUTTON oButton2 PROMPT "Ok" SIZE 037, 012 OF oDlg PIXEL ACTION lRet := fOk(cGet1)

	ACTIVATE MSDIALOG oDlg CENTERED

return lRet

static function fCancel()
	oDlg:End()
return .F.

static function fOk(cGet1)
	local lRet := .T.
	if !Empty(cGet1)
		cCompMo := cGet1
		lRet := .T.
		oDlg:End()
	else
		MsgStop("E necessario informar o complemento do motivo.")
	endif
return lRet

user function MarkMotivo
	local aArea := getArea()
	Local cTitulo := "Motivo"
	Local MvParDef := ""
	local xCount := 1
	local lRet := .T.
	local aSit := {} 
	local cTemp := ""
	//l1Elem := If (l1Elem = Nil , .F. , .T.)
	l1Elem := .F.



	DbSelectArea("SX5")
	SX5->(DbSetOrder(1))//X5_FILIAL, X5_TABELA, X5_CHAVE, R_E_C_N_O_, D_E_L_E_T_
	SX5->(DbGoTop())

	if SX5->(DbSeek(xFilial("SX5")+ 'Z2'))

		While !SX5->(Eof()) .AND. SX5->X5_TABELA = 'Z2'

			Aadd(aSit,AllTrim(SX5->X5_CHAVE)+" -  "+AllTrim(SX5->X5_DESCRI))
			MvParDef += Left(SX5->X5_CHAVE,TamSX3("X5_CHAVE")[1])

			SX5->(DbSkip())

		Enddo
	endif

	/*
	f_Opcoes(    @uVarRet    ,;    //Variavel de Retorno
	cTitulo     ,;    //Titulo da Coluna com as opcoes
	@aOpcoes    ,;    //Opcoes de Escolha (Array de Opcoes)
	@cOpcoes    ,;    //String de Opcoes para Retorno
	NIL         ,;    //Nao Utilizado
	NIL         ,;    //Nao Utilizado
	.F.         ,;    //Se a Selecao sera de apenas 1 Elemento por vez
	nTamKey     ,;    //Tamanho da Chave
	nElemRet    ,;    //No maximo de elementos na variavel de retorno
	.T.         ,;    //Inclui Botoes para Selecao de Multiplos Itens
	.F.         ,;    //Se as opcoes serao montadas a partir de ComboBox de Campo ( X3_CBOX )
	NIL         ,;    //Qual o Campo para a Montagem do aOpcoes
	.F.         ,;    //Nao Permite a Ordenacao
	.F.         ,;    //Nao Permite a Pesquisa    
	.F.         ,;    //Forca o Retorno Como Array
	cF3          ;    //Consulta F3    
	)

	Read more: http://www.blacktdn.com.br/2014/06/blacktdn-consulta-padrao-especifica_16.html#ixzz5OoWvpTtV
	*/

	lRet := f_Opcoes(@cMotivo,cTitulo,aSit,MvParDef,NIL,NIL,l1Elem,TamSX3("X5_CHAVE")[1],1)

	For xCount := 1 to len(cMotivo) step TamSX3("X5_CHAVE")[1]
		If substr(cMotivo,xCount,TamSX3("X5_CHAVE")[1]) # '*'     
			cTemp += substr(cMotivo,xCount,TamSX3("X5_CHAVE")[1])   
		endif
	Next   xCount

	cMotivo := cTemp

	restArea(aArea)
Return lRet

