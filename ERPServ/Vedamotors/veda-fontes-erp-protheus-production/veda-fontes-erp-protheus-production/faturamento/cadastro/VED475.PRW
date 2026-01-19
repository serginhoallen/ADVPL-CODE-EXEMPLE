#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*/{Protheus.doc} User Function VED475
    (Função para criação da tela de apresentação dos dados da Receita Federal)
    @type  Function
    @author Willian Wamser
    @since 08/07/2022
    @version 1.0.0
    @param cTipo, String, tipo da consulta (1 - Cliente, 2 - Fornecedor, 3 - Transportadora)
	@param cCnpj, String, CNPJ a ser usado para a consulta.
    /*/
User Function VED475(cTipo,cCnpj)

    Local aDados:={}

	If(FunName()=="MATA050" .and. INCLUI=.F. .and. ALTERA=.F.)
		Aviso("Consulta Receita Federal","Essa funcionalidade funciona apenas para inclusão e alteração de registros.",{"Ok"})
		Return
	EndIf

    If(AllTrim(cCnpj)<>'')
        
        aDados:=U_gtCnpjRf(AllTrim(cCnpj))
		
        If(Len(aDados)=3)
            If(aDados[1]=400)
                Aviso("Consulta Receita Federal","O CNPJ "+Transform(AllTrim(cCnpj),"@R 99.999.999/9999-99")+" informado neste cadastro é inválido. Por favor, verifique!",{"Ok"})
            ElseIf(aDados[1]=401)
                Aviso("Consulta Receita Federal","Acesso não autorizado pelo Web Service.",{"Ok"})
            ElseIf(aDados[1]=403)
                Aviso("Consulta Receita Federal","Acesso negado pelo Web Service.",{"Ok"})
            ElseIf(aDados[1]=404)
                Aviso("Consulta Receita Federal","O CNPJ "+Transform(AllTrim(cCnpj),"@R 99.999.999/9999-99")+" não foi encontrado no Web Service.",{"Ok"})
            ElseIf(aDados[1]=429)
                Aviso("Consulta Receita Federal","Excedido o limite máximo de 3 consultas por minuto do Web Service. Aguarde 1 minuto para refazer a consulta.",{"Ok"})
            ElseIf(aDados[1]=500)
                Aviso("Consulta Receita Federal","Erro interno do Web Service.",{"Ok"})
            EndIf
        Else
            criaTela(cTipo,aDados,cCnpj)
        EndIf
        
    Else
        Aviso("Consulta Receita Federal","O campo CNPJ está vazio. Por favor, verifique!",{"Ok"})
    EndIf
Return 

/*/{Protheus.doc} criaTela
    (Cria a tela de seleção dos dados que voltam da consulta web service da receita.)
    @type  Static Function
    @author Willian Wamser
    @since 13/07/2022
    @version 1.0.0
    @param aDados, Array, Parâmetros com os dados retornados da consulta web service.
           
           aDados:
		    1 - Razão Social
			2 - Nome Fantasia
			3 - Logradouro
			4 - Número
			5 - Complemento
			6 - Bairro
			7 - CEP
			8 - DDD
			9 - Telefone
			10 - E-mail
			11 - Data Abertura
			12 - UF
			13 - Código Município
			14 - Nome Município
			15 - Inscrição Estadual
			16 - Porte Empresa
			17 - Descrição Porte Empresa
			18 - Natureza Jurídica
			19 - Descrição Natureza Jurídica
			20 - MEI
			21 - Tipo Estabelecimento
			22 - Situação Cadastral
			23 - Motivo Situação Cadastral
			24 - Descrição Motivo Situação Cadastral
			
	@param cTipo, String, tipo da consulta (1 - Cliente, 2 - Fornecedor, 3 - Transportadora)
	@param cCnpj, String, CNPJ a ser usado para a consulta.
    @return Nil
/*/

Static Function criaTela(cTipo,aDados,cCnpj)

	Local cNomeCab:=""
	
	Local lMarcado:=.F.

	Private oDlg
	
	Private cIptRazSoc:=""
	Private lCkxRazSoc:=.F.

	Private cIptNomFan:=""
	Private lCkxNomeFan:=.F.

	Private cIptCnpj:=""

	Private cIptIe:=""
	Private lCkxIe:=.F.

	Private cIptDtAber:=Date()
	Private lCkxDtAber:=.F.

	Private cIptLograd:=""
	Private lCkxLograd:=.F.

	Private cIptComple:=""
	Private lCkxComple:=.F.

	Private cIptBairro:=""
	Private lCkxBairro:=.F.

	Private cIptCep:=""
	Private lCkxCep:=.F.

	Private cIptDDD:=""

	Private cIptTelefo:=""
	Private lCkxTelefo:=.F.

	Private cIptEmail:=""
	Private lCkxEmail:=.F.

	Private cIptUf:=""

	Private cIptCodMun:=""
	Private cIptNomMun:=""
	Private lCkxMunici:=.F.

	Private cIptPorte:=""
	Private cIptDPorte:=""
	Private lCkxPorte:=.F.

	Private cIptCdPort:=""
	Private cIptDsPort:=""
	Private cIptCdNtJr:=""
	Private cIptDsNtJr:=""
	Private cIptTipEst:=""
	Private cIptSitCad:=""
	Private cIptCdMtSC:=""
	Private cIptDsMtSC:=""

	If(!Empty(SuperGetMV("VD475MARCA",.F.,"/C/D/")))
		lMarcado:=SuperGetMV("VD475MARCA",.F.,"/C/D/")
	EndIf

	lCkxRazSoc:=lMarcado
	lCkxNomeFan:=lMarcado
	lCkxIe:=lMarcado
	lCkxDtAber:=lMarcado
	lCkxLograd:=lMarcado
	lCkxComple:=lMarcado
	lCkxBairro:=lMarcado
	lCkxCep:=lMarcado
	lCkxTelefo:=lMarcado
	lCkxEmail:=lMarcado
	lCkxMunici:=lMarcado

	If(cTipo=1)
		
		cIptRazSoc:=Space(TAMSX3("A1_NOME")[1])
		cIptNomFan:=Space(TAMSX3("A1_NREDUZ")[1])
		cIptCnpj:=Space(TAMSX3("A1_CGC")[1])
		cIptIe:=Space(TAMSX3("A1_INSCR")[1])
		cIptLograd:=Space(TAMSX3("A1_END")[1])
		cIptComple:=Space(TAMSX3("A1_COMPLEM")[1])
		cIptBairro:=Space(TAMSX3("A1_BAIRRO")[1])
		cIptCep:=Space(TAMSX3("A1_CEP")[1])
		cIptDDD:=Space(TAMSX3("A1_DDD")[1])
		cIptTelefo:=Space(TAMSX3("A1_TEL")[1])
		cIptEmail:=Space(TAMSX3("A1_EMAIL")[1])
		cIptUf:=Space(TAMSX3("A1_EST")[1])
		cIptCodMun:=Space(TAMSX3("A1_COD_MUN")[1])
		cIptNomMun:=Space(TAMSX3("A1_MUN")[1])
		
		cNomeCab:="Dados do cliente na Receita Federal"

	ElseIf(cTipo=2)
		
		cIptRazSoc:=Space(TAMSX3("A2_NOME")[1])
		cIptNomFan:=Space(TAMSX3("A2_NREDUZ")[1])
		cIptCnpj:=Space(TAMSX3("A2_CGC")[1])
		cIptIe:=Space(TAMSX3("A2_INSCR")[1])
		cIptLograd:=Space(TAMSX3("A2_END")[1])
		cIptComple:=Space(TAMSX3("A2_COMPLEM")[1])
		cIptBairro:=Space(TAMSX3("A2_BAIRRO")[1])
		cIptCep:=Space(TAMSX3("A2_CEP")[1])
		cIptDDD:=Space(TAMSX3("A2_DDD")[1])
		cIptTelefo:=Space(TAMSX3("A2_TEL")[1])
		cIptEmail:=Space(TAMSX3("A2_EMAIL")[1])
		cIptUf:=Space(TAMSX3("A2_EST")[1])
		cIptCodMun:=Space(TAMSX3("A2_COD_MUN")[1])
		cIptNomMun:=Space(TAMSX3("A2_MUN")[1])
	
		cNomeCab:="Dados do fornecedor na Receita Federal"

	ElseIf(cTipo=3)
		
		cIptRazSoc:=Space(TAMSX3("A4_NOME")[1])
		cIptNomFan:=Space(TAMSX3("A4_NREDUZ")[1])
		cIptCnpj:=Space(TAMSX3("A4_CGC")[1])
		cIptIe:=Space(TAMSX3("A4_INSEST")[1])
		cIptLograd:=Space(TAMSX3("A4_END")[1])
		cIptComple:=Space(TAMSX3("A4_COMPLEM")[1])
		cIptBairro:=Space(TAMSX3("A4_BAIRRO")[1])
		cIptCep:=Space(TAMSX3("A4_CEP")[1])
		cIptDDD:=Space(TAMSX3("A4_DDD")[1])
		cIptTelefo:=Space(TAMSX3("A4_TEL")[1])
		cIptEmail:=Space(TAMSX3("A4_EMAIL")[1])
		cIptUf:=Space(TAMSX3("A4_EST")[1])
		cIptCodMun:=Space(TAMSX3("A4_COD_MUN")[1])
		cIptNomMun:=Space(TAMSX3("A4_MUN")[1])
	
		cNomeCab:="Dados da transportadora na Receita Federal"

	EndIf
	
	oMainWnd:ReadClientCoords()
	oDlg := MsDialog():New(1,1,/*700*/ 500,825,OemToAnsi(cNomeCab),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlg:lMaximized := .F.
	oDlg:lEscClose:=.T.
	
	//Painéis
	oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
	oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlRodape := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,50,18,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	//Campos - 1 linha
		oIptRazSoc:= TGet():New(05,05,bSetGet(cIptRazSoc),oPnlTot,400,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Razão Social',1)
		cIptRazSoc:= aDados[1]
		oCkxRazSoc:= TCheckBox():New(05,405,'',{||lCkxRazSoc},oPnlTot,100,210,,{||fCheckBox("lCkxRazSoc")},,,,,,.T.,,,)
	
	//Campos - 2 linha
		oIptNomFan:= TGet():New(30,05,bSetGet(cIptNomFan),oPnlTot,400,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Nome Fantasia',1)
		cIptNomFan:= aDados[2]
		oCkxNomFan:= TCheckBox():New(30,405,'',{||lCkxNomeFan},oPnlTot,100,210,,{||fCheckBox("lCkxNomeFan")},,,,,,.T.,,,)

	//Campos - 3 linha
		oIptCnpj:= TGet():New(55,05,bSetGet(cIptCnpj),oPnlTot,60,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'CNPJ',1)
		cIptCnpj:= Transform(cCnpj,"@R 99.999.999/9999-99")

		oIptIe:= TGet():New(55,67,bSetGet(cIptIe),oPnlTot,60,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Insc. Estadual',1)
		cIptIe:= aDados[15]
		oCkxIe:= TCheckBox():New(55,127,'',{||lCkxIe},oPnlTot,100,210,,{||fCheckBox("lCkxIe")},,,,,,.T.,,,)

		oIptDtAber:= TGet():New(55,137,bSetGet(cIptDtAber),oPnlTot,35,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Dt. Abertura',1)
		cIptDtAber:= aDados[11]
		oCkxDtAber:= TCheckBox():New(55,172,'',{||lCkxDtAber},oPnlTot,100,210,,{||fCheckBox("lCkxDtAber")},,,,,,.T.,,,)

	//Campos - 4 linha
		oIptLograd:= TGet():New(80,05,bSetGet(cIptLograd),oPnlTot,400,14,,,,,,,,.T.,,,{||.T.},,,/*{|| fCngClient(cIptClient,"01")}*/,.T.,,,,,,,.T.,,,'Logradouro',1)
		cIptLograd:= aDados[3]+Iif(!Empty(aDados[4]) .and. aDados[4]<>"",", "+aDados[4],"")
		oCkxRazSoc:= TCheckBox():New(80,405,'',{||lCkxLograd},oPnlTot,100,210,,{||fCheckBox("lCkxLograd")},,,,,,.T.,,,)

	//Campos - 5 linha
		oIptComple:= TGet():New(105,05,bSetGet(cIptComple),oPnlTot,400,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Complemento',1)
		cIptComple:= aDados[5]
		oCkxRazSoc:= TCheckBox():New(105,405,'',{||lCkxComple},oPnlTot,100,210,,{||fCheckBox("lCkxComple")},,,,,,.T.,,,)

	//Campos - 6 linha
		oIptBairro:= TGet():New(130,05,bSetGet(cIptBairro),oPnlTot,200,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Bairro',1)
		cIptBairro:=aDados[6]
		oCkxBairro:= TCheckBox():New(130,205,'',{||lCkxBairro},oPnlTot,100,210,,{||fCheckBox("lCkxBairro")},,,,,,.T.,,,)

		oIptCep:= TGet():New(130,215,bSetGet(cIptCep),oPnlTot,50,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'CEP',1)
		cIptCep:= Iif(!Empty(aDados[7]) .and. aDados[7]<>"" ,Transform(aDados[7],"@R 99999-999"),"")
		oCkxCep:= TCheckBox():New(130,265,'',{||lCkxCep},oPnlTot,100,210,,{||fCheckBox("lCkxCep")},,,,,,.T.,,,)

	//Campos - 7 linha				
		oIptUf:= TGet():New(155,05,bSetGet(cIptUf),oPnlTot,25,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'UF',1)
		cIptUf:= aDados[12]

		oIptCodMun:= TGet():New(155,40,bSetGet(cIptCodMun),oPnlTot,50,14,,,,,,,,.T.,,,{||.T.},,,/*{|| }*/,.T.,,,,,,,.T.,,,'Cód. Município',1)
		cIptCodMun:=aDados[13]
		oIptNomMun:= TGet():New(155,92,bSetGet(cIptNomMun),oPnlTot,313,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Nome Município',1)
		cIptNomMun:=aDados[14]
		oCkxMunici:= TCheckBox():New(155,405,'',{||lCkxMunici},oPnlTot,123,210,,{||fCheckBox("lCkxMunici")},,,,,,.T.,,,)

	//Campos - 8 linha
		oIptDDD:= TGet():New(180,05,bSetGet(cIptDDD),oPnlTot,25,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'DDD',1)
		cIptDDD:= Iif(!Empty(aDados[8]) .and. aDados[8]<>"" ,aDados[8],"")
		
		oIptTelefo:= TGet():New(180,40,bSetGet(cIptTelefo),oPnlTot,50,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Telefone',1)
		cIptTelefo:= Iif(!Empty(aDados[9]) .and. aDados[9]<>"" ,Transform(aDados[9],"@R 9 9999-9999"),"")
		oCkxTelefo:= TCheckBox():New(180,92,'',{||lCkxTelefo},oPnlTot,100,210,,{||fCheckBox("lCkxTelefo")},,,,,,.T.,,,)

		oIptEmail:= TGet():New(180,102,bSetGet(cIptEmail),oPnlTot,303,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'E-mail',1)
		cIptEmail:= aDados[10]
		oCkxEmail:= TCheckBox():New(180,405,'',{||lCkxEmail},oPnlTot,100,210,,{||fCheckBox("lCkxEmail")},,,,,,.T.,,,)	

	//Rodapé
	oBotAtuali  := TButton():New(001,02,"&Atualizar"	  ,oPnlRodape,{|| fbtnAtuali(cTipo,aDados)}	,55,16,,,,.T.)
	oBotMarDes  := TButton():New(001,59,"&Marca/Desmarca" ,oPnlRodape,{|| fbtnMarDes()}	,55,16,,,,.T.)

	ACTIVATE DIALOG oDlg CENTER

Return

/*/{Protheus.doc} fbtnAtuali
	(Função do componente oBotAtuali no evento onChange)
	@type  Static Function
	@author Willian Wamser
	@since 14/07/2022
	@version 1.0.0
	@param cTipo, String, tipo da consulta (1 - Cliente, 2 - Fornecedor, 3 - Transportadora)
/*/
Static Function fbtnAtuali(cTipo,aDados)
	
	Local cTelefone:=""
	Local cCep:=""
	Local oModel as Object
	Local oView as Object
	
	oModel := FwModelActive() //pego a tela ativa
	oView:=FWViewActive() //pego a view ativa
		
	cTelefone:= Iif(!Empty(aDados[9]) .and. aDados[9]<>"" ,aDados[9],"")
	cCep:=Iif(!Empty(aDados[7]) .and. aDados[7]<>"" ,aDados[7],"")

	If(lCkxRazSoc .OR. lCkxNomeFan .OR. lCkxIe .OR. lCkxDtAber .OR. lCkxLograd .OR. lCkxComple .OR. lCkxBairro .OR. lCkxCep /*.OR. lCkxDDD */ .OR. lCkxTelefo .OR. lCkxEmail /*.OR. lCkxUf*/ .OR. lCkxMunici)

		If(lCkxRazSoc)
			If(cTipo=1)
				oModel:SetValue('SA1MASTER','A1_NOME',Iif(!Empty(cIptRazSoc) .and. AllTrim(cIptRazSoc)<>"",AllTrim(cIptRazSoc),Space(TAMSX3("A1_NOME")[1])))
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=2)
				FWFldPut('A2_NOME',Iif(!Empty(cIptRazSoc) .and. AllTrim(cIptRazSoc)<>"",AllTrim(cIptRazSoc),Space(TAMSX3("A2_NOME")[1])))
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=3)
				M->A4_NOME:=Iif(!Empty(cIptRazSoc) .and. AllTrim(cIptRazSoc)<>"",AllTrim(cIptRazSoc),Space(TAMSX3("A4_NOME")[1]))
			EndIf
			
		EndIf

		If(lCkxNomeFan)
			If(cTipo=1)
				If(cIptNomFan<>'' .or. !Empty(cIptNomFan))
					oModel:SetValue('SA1MASTER','A1_NREDUZ',Iif(!Empty(cIptNomFan) .and. AllTrim(cIptNomFan)<>"",AllTrim(cIptNomFan),Space(TAMSX3("A1_NREDUZ")[1])))
					oView:ApplyModifyToViewByModel()
				Else
					If(Aviso("Consulta Receita Federal","O nome fantasia retornou vazio da consulta da receita, deseja preenche-lô com a razão social?",{"Sim","Nao"})==1)
						oModel:SetValue('SA1MASTER','A1_NREDUZ',Iif(!Empty(cIptRazSoc) .and. AllTrim(cIptRazSoc)<>"",AllTrim(cIptRazSoc),Space(TAMSX3("A1_NREDUZ")[1])))
						oView:ApplyModifyToViewByModel()
					EndIf
				EndIf
			ElseIf(cTipo=2)
								
				If(cIptNomFan<>'' .or. !Empty(cIptNomFan))
					FWFldPut("A2_NREDUZ",Iif(!Empty(cIptNomFan) .and. AllTrim(cIptNomFan)<>"",SubStr(AllTrim(cIptNomFan),1,TAMSX3("A1_NREDUZ")[1]),Space(TAMSX3("A2_NREDUZ")[1])),/*nLinha*/,oModel,.T.,.T.)
					oView:ApplyModifyToViewByModel()
				Else
					If(Aviso("Consulta Receita Federal","O nome fantasia retornou vazio da consulta da receita, deseja preenche-lô com a razão social?",{"Sim","Nao"})==1)
						FWFldPut("A2_NREDUZ",Iif(!Empty(cIptRazSoc) .and. AllTrim(cIptRazSoc)<>"",SubStr(AllTrim(cIptRazSoc),1,TAMSX3("A1_NREDUZ")[1]),Space(TAMSX3("A2_NREDUZ")[1])),/*nLinha*/,oModel,.T.,.T.)
						oView:ApplyModifyToViewByModel()
					EndIf
				EndIf
								
			ElseIf(cTipo=3)

				If(cIptNomFan<>'' .or. !Empty(cIptNomFan))
					M->A4_NREDUZ:=Iif(!Empty(cIptNomFan) .and. AllTrim(cIptNomFan)<>"",AllTrim(cIptNomFan),Space(TAMSX3("A4_NREDUZ")[1]))
				Else
					If(Aviso("Consulta Receita Federal","O nome fantasia retornou vazio da consulta da receita, deseja preenche-lô com a razão social?",{"Sim","Nao"})==1)
						M->A4_NREDUZ:=Iif(!Empty(cIptRazSoc) .and. AllTrim(cIptRazSoc)<>"",AllTrim(cIptRazSoc),Space(TAMSX3("A4_NREDUZ")[1]))
					EndIf
				EndIf

			EndIf
		EndIf

		If(lCkxIe)
			If(cTipo=1)
				oModel:SetValue('SA1MASTER','A1_INSCR',Iif(!Empty(cIptIe) .and. AllTrim(cIptIe)<>"",AllTrim(cIptIe),Space(TAMSX3("A1_INSCR")[1])))
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=2)
				FWFldPut("A2_INSCR",Iif(!Empty(cIptIe) .and. AllTrim(cIptIe)<>"",SubStr(AllTrim(cIptIe),1,TAMSX3("A2_INSCR")[1]),Space(TAMSX3("A2_INSCR")[1])),/*nLinha*/,oModel,.T.,.T.)
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=3)
				M->A4_INSEST:=Iif(!Empty(cIptIe) .and. AllTrim(cIptIe)<>"",AllTrim(cIptIe),Space(TAMSX3("A4_INSEST")[1]))
			EndIf
		EndIf

		If(lCkxDtAber)
			If(cTipo=1)
				oModel:SetValue('SA1MASTER','A1_DTNASC',Iif(!Empty(cIptDtAber),cIptDtAber,""))
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=2)
				FWFldPut("A2_DTNASC",Iif(!Empty(cIptDtAber),cIptDtAber,""),/*nLinha*/,oModel,.T.,.T.)
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=3)
				M->A4_DTNASC:=Iif(!Empty(cIptDtAber),cIptDtAber,"")
			EndIf
		EndIf

		If(lCkxLograd)
			If(cTipo=1)
				oModel:SetValue( 'SA1MASTER','A1_END', Iif(!Empty(cIptLograd) .and. AllTrim(cIptLograd)<>"",AllTrim(cIptLograd),Space(TAMSX3("A1_END")[1])) )
				oModel:SetValue( 'SA1MASTER', 'A1_ENDCOB',  Iif(!Empty(cIptLograd) .and. AllTrim(cIptLograd)<>"",AllTrim(cIptLograd),Space(TAMSX3("A1_END")[1])))
				oModel:SetValue( 'SA1MASTER', 'A1_ENDENT',Iif(!Empty(cIptLograd) .and. AllTrim(cIptLograd)<>"",AllTrim(cIptLograd),Space(TAMSX3("A1_END")[1])))
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=2)
				FWFldPut("A2_END",Iif(!Empty(cIptLograd) .and. AllTrim(cIptLograd)<>"",SubStr(AllTrim(cIptLograd),1,TAMSX3("A2_END")[1]),Space(TAMSX3("A2_END")[1])),/*nLinha*/,oModel,.T.,.T.)
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=3)
				M->A4_END:=Iif(!Empty(cIptLograd) .and. AllTrim(cIptLograd)<>"",AllTrim(cIptLograd),Space(TAMSX3("A4_END")[1]))
			EndIf
		EndIf

		If(lCkxComple)
			If(cTipo=1)
				oModel:SetValue('SA1MASTER','A1_COMPLEM',Iif(!Empty(cIptComple) .and. AllTrim(cIptComple)<>"",AllTrim(cIptComple),Space(TAMSX3("A1_COMPLEM")[1])))
				oModel:SetValue('SA1MASTER','A1_COMPENT',Iif(!Empty(cIptComple) .and. AllTrim(cIptComple)<>"",AllTrim(cIptComple),Space(TAMSX3("A1_COMPLEM")[1])))
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=2)
				FWFldPut("A2_COMPLEM",Iif(!Empty(cIptComple) .and. AllTrim(cIptComple)<>"",SubStr(AllTrim(cIptComple),1,TAMSX3("A2_COMPLEM")[1]),Space(TAMSX3("A2_COMPLEM")[1])),/*nLinha*/,oModel,.T.,.T.)
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=3)
				M->A4_COMPLEM:=Iif(!Empty(cIptComple) .and. AllTrim(cIptComple)<>"",AllTrim(cIptComple),Space(TAMSX3("A4_COMPLEM")[1]))
			EndIf
		EndIf

		If(lCkxBairro)
			If(cTipo=1)
				oModel:SetValue('SA1MASTER','A1_BAIRRO',Iif(!Empty(cIptBairro) .and. AllTrim(cIptBairro)<>"",AllTrim(cIptBairro),Space(TAMSX3("A1_BAIRRO")[1])))
				oModel:SetValue('SA1MASTER','A1_BAIRROC',Iif(!Empty(cIptBairro) .and. AllTrim(cIptBairro)<>"",AllTrim(cIptBairro),Space(TAMSX3("A1_BAIRRO")[1])))
				oModel:SetValue('SA1MASTER','A1_BAIRROE',Iif(!Empty(cIptBairro) .and. AllTrim(cIptBairro)<>"",AllTrim(cIptBairro),Space(TAMSX3("A1_BAIRRO")[1])))
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=2)
				FWFldPut("A2_BAIRRO",Iif(!Empty(cIptBairro) .and. AllTrim(cIptBairro)<>"",SubStr(AllTrim(cIptBairro),1,TAMSX3("A2_BAIRRO")[1]),Space(TAMSX3("A2_BAIRRO")[1])),/*nLinha*/,oModel,.T.,.T.)
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=3)
				M->A4_BAIRRO:=Iif(!Empty(cIptBairro) .and. AllTrim(cIptBairro)<>"",AllTrim(cIptBairro),Space(TAMSX3("A4_BAIRRO")[1]))
			EndIf
		EndIf

		If(lCkxCep)
			If(cTipo=1)
				oModel:SetValue('SA1MASTER','A1_CEP',Iif(!Empty(cCep) .and. AllTrim(cCep)<>"",AllTrim(cCep),Space(TAMSX3("A1_CEP")[1])))
				oModel:SetValue('SA1MASTER','A1_CEPE',Iif(!Empty(cCep) .and. AllTrim(cCep)<>"",AllTrim(cCep),Space(TAMSX3("A1_CEP")[1])))
				oModel:SetValue('SA1MASTER','A1_CEPC',Iif(!Empty(cCep) .and. AllTrim(cCep)<>"",AllTrim(cCep),Space(TAMSX3("A1_CEP")[1])))
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=2)
				FWFldPut("A2_CEP",Iif(!Empty(cCep) .and. AllTrim(cCep)<>"",SubStr(AllTrim(cCep),1,TAMSX3("A2_CEP")[1]),Space(TAMSX3("A2_CEP")[1])),/*nLinha*/,oModel,.T.,.T.)
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=3)
				M->A4_CEP:=Iif(!Empty(cCep) .and. AllTrim(cCep)<>"",AllTrim(cCep),Space(TAMSX3("A4_CEP")[1]))
			EndIf
		EndIf

		If(lCkxTelefo)
			If(cTipo=1)
				oModel:SetValue('SA1MASTER','A1_DDD',Iif(!Empty(cIptDDD) .and. AllTrim(cIptDDD)<>"",AllTrim(cIptDDD),Space(TAMSX3("A1_DDD")[1])))
				oModel:SetValue('SA1MASTER','A1_TEL',Iif(!Empty(cTelefone) .and. AllTrim(cTelefone)<>"",AllTrim(cTelefone),Space(TAMSX3("A1_TEL")[1])))
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=2)
				FWFldPut("A2_DDD",Iif(!Empty(cIptDDD) .and. AllTrim(cIptDDD)<>"",SubStr(AllTrim(cIptDDD),1,TAMSX3("A2_DDD")[1]),Space(TAMSX3("A2_DDD")[1])),/*nLinha*/,oModel,.T.,.T.)
				FWFldPut("A2_TEL",Iif(!Empty(cTelefone) .and. AllTrim(cTelefone)<>"",SubStr(AllTrim(cTelefone),1,TAMSX3("A2_TEL")[1]),Space(TAMSX3("A2_TEL")[1])),/*nLinha*/,oModel,.T.,.T.)
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=3)
				M->A4_DDD:=Iif(!Empty(cIptDDD) .and. AllTrim(cIptDDD)<>"",AllTrim(cIptDDD),Space(TAMSX3("A4_DDD")[1]))
				M->A4_TEL:=Iif(!Empty(cTelefone) .and. AllTrim(cTelefone)<>"",AllTrim(cTelefone),Space(TAMSX3("A4_TEL")[1]))
			EndIf
		EndIf

		If(lCkxEmail)
			If(cTipo=1)
				oModel:SetValue('SA1MASTER','A1_EMAIL',Iif(!Empty(cIptEmail) .and. AllTrim(cIptEmail)<>"",AllTrim(cIptEmail),Space(TAMSX3("A1_EMAIL")[1])))
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=2)
				FWFldPut("A2_EMAIL",Iif(!Empty(cIptEmail) .and. AllTrim(cIptEmail)<>"",SubStr(AllTrim(cIptEmail),1,TAMSX3("A2_EMAIL")[1]),Space(TAMSX3("A2_EMAIL")[1])),/*nLinha*/,oModel,.T.,.T.)
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=3)
				M->A4_EMAIL:=Iif(!Empty(cIptEmail) .and. AllTrim(cIptEmail)<>"",AllTrim(cIptEmail),Space(TAMSX3("A4_EMAIL")[1]))
			EndIf
		EndIf

		If(lCkxMunici)
			If(cTipo=1)

				//UF
				oModel:SetValue('SA1MASTER','A1_EST',Iif(!Empty(cIptUf) .and. AllTrim(cIptUf)<>"", AllTrim(cIptUf),Space(TAMSX3("A1_EST")[1])))
				oModel:SetValue('SA1MASTER','A1_ESTC',Iif(!Empty(cIptUf) .and. AllTrim(cIptUf)<>"", AllTrim(cIptUf),Space(TAMSX3("A1_EST")[1])))
				oModel:SetValue('SA1MASTER','A1_ESTE',Iif(!Empty(cIptUf) .and. AllTrim(cIptUf)<>"", AllTrim(cIptUf),Space(TAMSX3("A1_EST")[1])))

				//Código e nome município
				oModel:SetValue('SA1MASTER','A1_COD_MUN',Iif(!Empty(cIptCodMun) .and. AllTrim(cIptCodMun)<>"",AllTrim(cIptCodMun),Space(TAMSX3("A1_COD_MUN")[1])) )
				oModel:SetValue('SA1MASTER','A1_MUN',Iif(!Empty(cIptNomMun) .and. AllTrim(cIptNomMun)<>"",AllTrim(cIptNomMun),Space(TAMSX3("A1_MUN")[1])))
				
				oModel:SetValue('SA1MASTER','A1_MUNC',Iif(!Empty(cIptNomMun) .and. AllTrim(cIptNomMun)<>"",AllTrim(cIptNomMun),Space(TAMSX3("A1_MUN")[1])))

				oModel:SetValue('SA1MASTER','A1_CODMUNE',Iif(!Empty(cIptCodMun) .and. AllTrim(cIptCodMun)<>"",AllTrim(cIptCodMun),Space(TAMSX3("A1_COD_MUN")[1])))
				
				oModel:SetValue('SA1MASTER','A1_MUNE',Iif(!Empty(cIptNomMun) .and. AllTrim(cIptNomMun)<>"",AllTrim(cIptNomMun),Space(TAMSX3("A1_MUN")[1])))
				oView:ApplyModifyToViewByModel()
			ElseIf(cTipo=2)

				//UF
				FWFldPut("A2_EST",Iif(!Empty(cIptUf) .and. AllTrim(cIptUf)<>"",SubStr(AllTrim(cIptUf),1,TAMSX3("A2_EST")[1]),Space(TAMSX3("A2_EST")[1])),/*nLinha*/,oModel,.T.,.T.)

				//Código e nome município
				FWFldPut("A2_COD_MUN",Iif(!Empty(cIptCodMun) .and. AllTrim(cIptCodMun)<>"",SubStr(AllTrim(cIptCodMun),1,TAMSX3("A2_COD_MUN")[1]),Space(TAMSX3("A2_COD_MUN")[1])),/*nLinha*/,oModel,.T.,.T.)
				FWFldPut("A2_MUN",Iif(!Empty(cIptNomMun) .and. AllTrim(cIptNomMun)<>"",SubStr(AllTrim(cIptNomMun),1,TAMSX3("A2_MUN")[1]),Space(TAMSX3("A2_MUN")[1])),/*nLinha*/,oModel,.T.,.T.)

				oView:ApplyModifyToViewByModel()

			ElseIf(cTipo=3)
				
				//UF
				M->A4_EST:=Iif(!Empty(cIptUf) .and. AllTrim(cIptUf)<>"",AllTrim(cIptUf),Space(TAMSX3("A4_EST")[1]))

				//Código e nome município
				M->A4_COD_MUN:=Iif(!Empty(cIptCodMun) .and. AllTrim(cIptCodMun)<>"",AllTrim(cIptCodMun),Space(TAMSX3("A4_COD_MUN")[1]))
				M->A4_MUN:=Iif(!Empty(cIptNomMun) .and. AllTrim(cIptNomMun)<>"",AllTrim(cIptNomMun),Space(TAMSX3("A4_MUN")[1]))

			EndIf
		EndIf
		
		Close(oDlg)

	Else 
		Aviso("Consulta Receita Federal","Selecione pelo menos um campo para atualizar o cadastro.",{"Ok"})
	EndIf

Return 

/*/{Protheus.doc} fbtnMarDes
	(Função do componente oBotMarDes no evento onChange)
	@type  Static Function
	@author Willian Wamser
	@since 14/07/2022
	@version 1.0.1
/*/
Static Function fbtnMarDes()
	
	If((lCkxRazSoc=.T. .and. lCkxNomeFan=.T. .and. lCkxIe=.T. .and. lCkxDtAber=.T. .and. lCkxLograd=.T. .and. lCkxComple=.T. .and. lCkxBairro=.T. .and. lCkxCep=.T. /*.and. lCkxDDD=.T. */.and. lCkxTelefo=.T. .and. lCkxEmail=.T. /*.and. lCkxUf=.T.*/ .and. lCkxMunici=.T.) .or. (lCkxRazSoc=.F. .and. lCkxNomeFan=.F. .and. lCkxIe=.F. .and. lCkxDtAber=.F. .and. lCkxLograd=.F. .and. lCkxComple=.F. .and. lCkxBairro=.F. .and. lCkxCep=.F. /*.and. lCkxDDD=.F.*/ .and. lCkxTelefo=.F. .and. lCkxEmail=.F. /*.and. lCkxUf=.F.*/ .and. lCkxMunici=.F.))
		
		If(lCkxRazSoc)
			lCkxRazSoc:=.F.
		Else
			lCkxRazSoc:=.T.
		EndIf

		If(lCkxNomeFan)
			lCkxNomeFan:=.F.
		Else
			lCkxNomeFan:=.T.
		EndIf

		If(lCkxIe)
			lCkxIe:=.F.
		Else
			lCkxIe:=.T.
		EndIf

		If(lCkxDtAber)
			lCkxDtAber:=.F.
		Else
			lCkxDtAber:=.T.
		EndIf

		If(lCkxLograd)
			lCkxLograd:=.F.
		Else
			lCkxLograd:=.T.
		EndIf

		If(lCkxComple)
			lCkxComple:=.F.
		Else
			lCkxComple:=.T.
		EndIf

		If(lCkxBairro)
			lCkxBairro:=.F.
		Else
			lCkxBairro:=.T.
		EndIf

		If(lCkxCep)
			lCkxCep:=.F.
		Else
			lCkxCep:=.T.
		EndIf

		If(lCkxTelefo)
			lCkxTelefo:=.F.
		Else
			lCkxTelefo:=.T.
		EndIf

		If(lCkxEmail)
			lCkxEmail:=.F.
		Else
			lCkxEmail:=.T.
		EndIf

		If(lCkxMunici)
			lCkxMunici:=.F.
		Else
			lCkxMunici:=.T.
		EndIf

	else
		
		lCkxRazSoc:=.T.
		lCkxNomeFan:=.T.
		lCkxIe:=.T.
		lCkxDtAber:=.T.
		lCkxLograd:=.T.
		lCkxComple:=.T.
		lCkxBairro:=.T.
		lCkxCep:=.T.
		lCkxTelefo:=.T.
		lCkxEmail:=.T.
		lCkxMunici:=.T.
		
	EndIf

	

Return 

/*/{Protheus.doc} fCheckBox
	(Função dos componente dos check box no evento onChange)
	@type  Static Function
	@author Willian Wamser
	@since 14/07/2022
	@version 1.0.0
	@param cVariavel, String, nome da variável vinculada no campo check box.
/*/

Static Function fCheckBox(cVariavel)

	If (&(cVariavel)=.F.)
		&(cVariavel):=.T.
	Else
		&(cVariavel):=.F.
	EndIf

Return .T.

