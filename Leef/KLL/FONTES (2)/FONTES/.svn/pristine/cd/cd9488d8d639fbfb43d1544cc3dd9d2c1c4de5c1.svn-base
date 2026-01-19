#INCLUDE "rwmake.ch"

/*/{Protheus.doc} KLLA104
Browse cadastro de pontos de ressuprimento

@type function
@author Rodrigo Carvalho
@since 17/07/14
@version P12.1.17

@return null
/*/


User Function KLLA104()

	Private cPerg   := ""
	Private cCadastro := "Cadastro de Ressuprimento - K L L"

	Private aRotina := { {"Pesquisar"	,"AxPesqui",0,1} ,;
	{"Visualizar"	,"AxVisual",0,2} ,;
	{"Incluir"		,"AxInclui",0,3} ,;
	{"Alterar"		,"AxAltera",0,4} ,;
	{"Excluir"		,"AxDeleta",0,5} }

	Private cDelFunc := ".T."

	Private cString := "ZZB"

	dbSelectArea("ZZB")
	dbSetOrder(1)

	cPerg   := "1"

	Pergunte(cPerg,.F.)

	dbSelectArea(cString)
	mBrowse( 6,1,22,75,cString)

Return

//Validação do Código de Produto
User function KLLA104A()

	dbselectarea("ZZB")
	//Alteracao - Rafael Scheibler - considerar Local e Endereço ...
    If dbseek(xfilial("ZZB")+M->ZZB_PRODUT+M->ZZB_LOCAL+M->ZZB_LOCALI)
		MSgAlert("Produto já cadastrado, utilize a alteração")
		Return( .F. )
    EndIf

	dbSelectARea("SB5")
	dbSetOrder(1) //B5_FILIAL + B5_COD
	dbSeek(xFilial("SB5") + M->ZZB_PRODUT )
    If ( Found() )
        If ( Empty(SB5->B5_SERVREQ) .or. Empty(SB5->B5_ENDREQ) )
			MSgAlert("Produto selecionado não possui serviço e endereço de requisição cadastrado!","Verificar cadastro complemento de produto - WMS.")
			Return( .F. )
        EndIf
    Else
		MSgAlert("Produto selecionado não possui serviço e endereço de requisição cadastrado!","Verificar cadastro complemento de produto - WMS.")
		Return( .F. )
    EndIf

Return( .T. )


//Função para validação do Endereço - Rafael Scheibler - 26/02/2019
User Function A104Locali()

	Local lRet := .f.
	Local lLocaliz := IIF(POSICIONE("SB1",1,XFILIAL("SB1")+M->ZZB_PRODUT,"B1_LOCALIZ") == "S", .T. , .F. )

    IF !lLocaliz .AND. !EMPTY(M->ZZB_LOCALI)
		MsgAlert("Produto não controla endereço. Favor corrigir o campo Endereço!")
		Return (lRet)
    ENDIF

    IF lLocaliz
		DBSelectArea("SBE")
		DBSetOrder(1)
        IF DBSEEK(xFilial("SBE")+M->ZZB_LOCAL+M->ZZB_LOCALI)
			lRet := .t.
        ELSE
			MsgAlert("Endereço não localizado neste armazém!")
        ENDIF
    ELSE
		lRet := .t.
    ENDIF

Return (lRet)
