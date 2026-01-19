#Include "PROTHEUS.CH"
/*__________________________________________________________________________
¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶
¶¶+-----------------------------------------------------------------------+¶¶
¶¶¶Funcao    ¶ CBRA028  ¶ Autor ¶Jo„o Elso      ¶ Data ¶ 2020/06/02	  ¶¶¶
¶¶+----------+------------------------------------------------------------¶¶¶
¶¶¶E-mail	 ¶ joaoelsovieira@gmail.com									  ¶¶¶
¶¶+----------+------------------------------------------------------------¶¶¶
¶¶¶Descricao ¶Funcao com a tela com informacoes dos estados do envio da   ¶¶¶
¶¶¶capa do pedido de compras                                              ¶¶¶
¶¶+----------+------------------------------------------------------------¶¶¶
¶¶¶ Uso      ¶Concebra                                                    ¶¶¶
¶¶+-----------------------------------------------------------------------+¶¶
¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶
*/
User Function CBRA028(cAlias,nReg,nOpcx)
	local aArea        := getArea()
	Local oButton1
	Local oButton2
	Local oButton3
	Local oButton4
	Local oFilial
	Local pdFilial     := ALLTRIM(SC7->C7_FILIAL)
	Local oFornecedor
	Local pdFornecedor := alltrim(SC7->C7_FORNECE)
	Local oForNome
	Local ForNome
	Local oForMail
	Local ForMail
	Local oComprador
	Local pdComprador  := alltrim(UsrFullName(SC7->C7_USER))
	Local oNumPed
	Local pdNumero     := alltrim(SC7->C7_NUM)
	Local oLoja
	Local pdLoja       := alltrim(SC7->C7_LOJA)
	Local oMailCom
	Local pdMailCom    := AllTrim(Posicione( 'SY1' ,3,xFilial( 'SY1' )+SC7->C7_USER, 'Y1_EMAIL' )) //26/04/2021 - Eder Fernandes - Alterado para buscar e-mail do cadastro de comprador
	Local oGroup1
	Local oSay1
	Local oSay2
	Local oSay3
	Local oSay4
	Local oSay5
	Local oSay6
	Local oSay7
	Local oSay8

	//Declarando os objetos de cores para usar na coluna de status do grid
	Private oVerde     := LoadBitmap( GetResources(), "BR_VERDE")
	Private oAzul      := LoadBitmap( GetResources(), "BR_AZUL")
	Private oVermelho  := LoadBitmap( GetResources(), "BR_VERMELHO")
	Private oAmarelo   := LoadBitmap( GetResources(), "BR_AMARELO")
	//Dados aCols
	Private oLista //Declarando o objeto do browser
	Private aCabecalho := {} //Variavel que montar√° o aHeader do grid
	Private aColsEx    := {} //Vari√°vel que receber√° os dados

	Private oDlg

	DbSelectArea("SA2")
	SA2->(DbSetOrder(1))//A2_FILIAL, A2_NOME, A2_LOJA, R_E_C_N_O_, D_E_L_E_T_
	if SA2->(DbSeek(xFilial("SA2")+pdFornecedor+pdLoja))
		ForNome := alltrim(SA2->A2_NOME)
		ForMail := alltrim(SA2->A2_EMAIL)
	endif



	DEFINE MSDIALOG oDlg TITLE "Envio Fornecedor" FROM 000, 000  TO 500, 500 COLORS 0, 16777215 PIXEL

	@ 001, 002 GROUP oGroup1 TO 246, 252 PROMPT "Dados Pedido" OF oDlg COLOR 0, 16777215 PIXEL
	@ 027, 055 MSGET oFornecedor VAR pdFornecedor SIZE 060, 010 OF oGroup1 COLORS 0, 16777215 PIXEL WHEN .F.
	@ 042, 055 MSGET oForNome VAR ForNome SIZE 165, 010 OF oGroup1 COLORS 0, 16777215 PIXEL WHEN .F.
	@ 057, 055 MSGET oForMail VAR ForMail SIZE 165, 010 OF oGroup1 COLORS 0, 16777215 PIXEL WHEN .F.
	@ 072, 055 MSGET oComprador VAR pdComprador SIZE 165, 010 OF oGroup1 COLORS 0, 16777215 PIXEL WHEN .F.
	@ 087, 055 MSGET oMailCom VAR pdMailCom SIZE 165, 010 OF oGroup1 COLORS 0, 16777215 PIXEL WHEN .F.
	@ 027, 160 MSGET oLoja VAR pdLoja SIZE 060, 010 OF oGroup1 COLORS 0, 16777215 PIXEL WHEN .F.
	@ 012, 012 SAY oSay1 PROMPT "Filial" SIZE 032, 010 OF oDlg COLORS 0, 16777215 PIXEL
	@ 012, 130 SAY oSay2 PROMPT "Pedido" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 042, 012 SAY oSay3 PROMPT "Razao Social" SIZE 032, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 057, 012 SAY oSay4 PROMPT "E-mail" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 027, 012 SAY oSay5 PROMPT "Fornecedor" SIZE 034, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 027, 130 SAY oSay6 PROMPT "Loja" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 072, 012 SAY oSay7 PROMPT "Comprador" SIZE 032, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 087, 012 SAY oSay8 PROMPT "E-mail" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 010, 055 MSGET oFilial VAR pdFilial SIZE 060, 010 OF oDlg COLORS 0, 16777215 PIXEL WHEN .F.
	@ 012, 160 MSGET oNumPed VAR pdNumero SIZE 060, 010 OF oDlg COLORS 0, 16777215 PIXEL WHEN .F.
	@ 220, 105 BUTTON oButton1 PROMPT "Fechar" SIZE 037, 012 OF oDlg PIXEL ACTION oDlg:end()
	@ 200, 012 BUTTON oButton2 PROMPT "Enviar Novamente" SIZE 075, 012 OF oDlg PIXEL ACTION u_fRenvio(cAlias,nReg,nOpcx)
	@ 114, 012 BUTTON oButton3 PROMPT "Atualizar" SIZE 037, 012 OF oDlg PIXEL ACTION Carregar()
	@ 200, 148 BUTTON oButton4 PROMPT "Imprimir PDF" SIZE 075, 012 OF oDlg PIXEL ACTION  u_fimppdf(cAlias,nReg,nOpcx)

	fMSNewGe1()

	ACTIVATE MSDIALOG oDlg CENTERED
	restArea(aArea)
Return

user function fRenvio(cAlias,nReg,nOpcx)

	local _aArea := getArea()
	local cConaAprov := SC7->C7_CONAPRO
	local cFilDoc    := SC7->C7_FILIAL
	local cDocto     := SC7->C7_NUM
	local cTipo      := 'PC'
	local pdMailCom  := AllTrim(Posicione( 'SY1' ,3,xFilial( 'SY1' )+SC7->C7_USER, 'Y1_EMAIL' )) //26/04/2021Eder Fernandes - Alterado para buscar e-mail do cadastro de comprador
	local pdFornece  := SC7->C7_FORNECE
	local pdLoja     := SC7->C7_LOJA
	local ForMail    := ""


	//Preencher Informacoes Fornecedor
	DbSelectArea("SA2")
	SA2->(DbSetOrder(1))//A2_FILIAL, A2_NOME, A2_LOJA, R_E_C_N_O_, D_E_L_E_T_
	if SA2->(DbSeek(xFilial("SA2")+pdFornece+pdLoja))
		ForMail := alltrim(SA2->A2_EMAIL)
	endif

	if !u_fTudoLiberado(cFilDoc,cDocto,cTipo) .OR. cConaAprov <> 'L'
		MsgInfo("Pedido "+alltrim(cFilDoc)+" "+alltrim(cDocto) +" n„o foi completamente aprovado! (CRBRA028)")
		return
	elseif Empty(ForMail)
		MsgInfo("E-mail do fornecedor n„o cadastrado! (CRBRA028)")
		return
	elseif Empty(pdMailCom)
		MsgInfo("E-mail do Comprador n„o cadastrado! (CRBRA028)")
		return
	else
		if MsgYesNo("Confirma o renvio da Capa do Pedido para o Fornecedor?", "AtenÁ„o")
			u_fEnvFor(cAlias,nReg,nOpcx)
		endif
	endif

	restArea(_aArea)
return

user function fimppdf(cAlias,nReg,nOpcx)

	local _aArea     := getArea()
	local cConaAprov := SC7->C7_CONAPRO
	local cFilDoc    := SC7->C7_FILIAL
	local cDocto     := SC7->C7_NUM
	local cTipo      := 'PC'
//	local pdFornece  := SC7->C7_FORNECE
//	local pdLoja     := SC7->C7_LOJA


	if !u_fTudoLiberado(cFilDoc,cDocto,cTipo) .OR. cConaAprov <> 'L'
		MsgInfo("Pedido "+alltrim(cFilDoc)+" "+alltrim(cDocto) +" n„o foi completamente aprovado! (CRBRA028)")
		return
	else
		if MsgYesNo("Confirma a impress„o da Capa do Pedido?", "AtenÁ„o")
			u_COMR03()
		endif
	endif

	restArea(_aArea)


Return

//------------------------------------------------ 
Static Function fMSNewGe1()
//------------------------------------------------ 
	Local aaCampos :={"CODIGO"} //Vari√°vel contendo o campo edit√°vel no Grid
	//Local aBotoes  := {} //Vari√°vel onde ser√° incluido o bot√£o para a legenda

	//chamar a fun√ß√£o que cria a estrutura do aHeader
	CriaCabec()

	//Monta o browser com inclus√£o, remo√ß√£o e atualiza√ß√£o
	oLista := MsNewGetDados():New(  135, 012, 195, 222,, "AllwaysTrue", "AllwaysTrue", "AllwaysTrue", aACampos,1, 999, "AllwaysTrue", "", "AllwaysTrue", oDlg, aCabecalho, aColsEx)

	//Carregar aCols
	Carregar()
Return

Static Function CriaCabec()
	Aadd(aCabecalho, {;
		"",;//X3Titulo()
	"IMAGEM",;  //X3_CAMPO
	"@BMP",;		//X3_PICTURE
	3,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	".F.",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"V",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	"",;			//X3_WHEN
	"V"})			//
	Aadd(aCabecalho, {;
		"Descricao",;//X3Titulo()
	"DESC",;  //X3_CAMPO
	"@!",;		//X3_PICTURE
	20,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN
	Aadd(aCabecalho, {;
		"Data",;//X3Titulo()
	"DATA",;  //X3_CAMPO
	"@!",;		//X3_PICTURE
	8,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN


Return


Static Function Carregar()

	local LegCriado := oVermelho
	local DescCriado := "Arquivo nao criado"
	local DtCriado := ""

	local LegEnviado := oVermelho
	local DescEnviado := "Arquivo nao Enviado"
	local DtEnviado := ""

    /*local LegRecebido := oVermelho
    local DescRecebido := "Arquivo nao Recebido"
    local DtRecebido := ""*/

    /*local LegEliminado := oVerde
    local DescEliminado := "Arquivo nao Eliminado"
    local DtEliminado := ""*/

    //Limpar array
    aColsEx := {}

    DbSelectArea("ZZH")
    ZZH->(DbSetOrder(1))//ZZH_FILIAL, ZZH_NUM, ZZH_FORNEC, ZZH_LOJA, R_E_C_N_O_, D_E_L_E_T_

	if ZZH->(DbSeek(SC7->C7_FILIAL+SC7->C7_NUM+SC7->C7_FORNECE+SC7->C7_LOJA))

        LegCriado := iif(ZZH->ZZH_CRIADO,oVerde,oVermelho)
        DescCriado := iif(ZZH->ZZH_CRIADO,"Arquivo criado","Arquivo nao criado")
        DtCriado := DtoC(ZZH->ZZH_DTCRI )

        LegEnviado := iif(ZZH->ZZH_ENVI  ,oVerde,oVermelho)
        DescEnviado := iif(ZZH->ZZH_ENVI  ,"Arquivo Enviado","Arquivo nao Enviado")
        DtEnviado := DtoC(ZZH->ZZH_DTENVI )

        /*LegRecebido := iif(ZZH->ZZH_RECEBI,oVerde,oVermelho)
        DescRecebido := iif(ZZH->ZZH_RECEBI,"Arquivo Recebido","Arquivo nao Recebido")
        DtRecebido := DtoC(ZZH->ZZH_DTREC  )*/

        /*LegEliminado := iif(ZZH->ZZH_ELIMIN,oVermelho,oVerde)
        DescEliminado := iif(ZZH->ZZH_ELIMIN,"Arquivo Eliminado","Arquivo nao Eliminado")
        DtEliminado := DtoC(ZZH->ZZH_DTELIM  )*/

	endif

    aadd(aColsEx,{LegCriado,DescCriado,DtCriado,.F.})
    aadd(aColsEx,{LegEnviado,DescEnviado,DtEnviado,.F.})
    //aadd(aColsEx,{LegRecebido,DescRecebido,DtRecebido,.F.})
    //aadd(aColsEx,{LegEliminado,DescEliminado,DtEliminado,.F.})



    //Setar array do aCols do Objeto.
    oLista:SetArray(aColsEx,.T.)

    //Atualizo as informa√ß√µes no grid
    oLista:ForceRefresh()
    //refresh da tela
    oDlg:Refresh()
Return
