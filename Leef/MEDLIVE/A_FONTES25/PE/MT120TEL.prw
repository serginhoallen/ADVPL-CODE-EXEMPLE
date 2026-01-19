#Include 'Protheus.ch'

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// PROGRAMA:   MT120OK 
//  FUNÇÕES: U_MT120OK()
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//DESCRIÇÃO: PE para validações
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//    AUTOR: Nícolas Vartha Chinellato  			DATA:  19/06/2015                             
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------
//|Programador| Data   | Motivo da Alteracao                         
//+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------
//|           |        |                                            
//+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------
User Function MT120TEL()

	Local oDlg      := PARAMIXB[1] 
    Local aPosGet   := PARAMIXB[2]
    Local nOpcx     := PARAMIXB[4]
    Local nRecPC    := PARAMIXB[5]

	Local _aArea	:=	GetArea()
	Local lEdit     := IIF(nOpcx == 3 .Or. nOpcx == 4 .Or. nOpcx ==  9, .T., .F.)
	Local oXOLAux
    Public cXOLAux := ""
	
	SetKey( VK_F7, { || _SaldoSb2() } )

	//Define o conteúdo para os campos
    SC7->(DbGoTo(nRecPC))
    If nOpcx == 3
        cXOLAux := CriaVar("C7_INTEGOL",.T.)
    Else
        cXOLAux := SC7->C7_INTEGOL
    EndIf

	//Criando na janela o campo OBS
    @ 062, aPosGet[1,08] - 006 SAY Alltrim(RetTitle("C7_INTEGOL")) OF oDlg PIXEL SIZE 050,006
    @ 061, aPosGet[1,09] + 003 MSCOMBOBOX oXOLAux VAR cXOLAux ITEMS {"S=Sim","N=Nao"} SIZE 050, 006 OF oDlg COLORS 0, 16777215 PIXEL
    oXOLAux:bHelp := {|| ShowHelpCpo( "C7_INTEGOL", {GetHlpSoluc("C7_INTEGOL")[1]}, 5  )}

	//Se não houver edição, desabilita os gets
    If !lEdit
        oXOLAux:lActive := .F.
    EndIf
 
    RestArea(_aArea)
Return 

User Function MTA120G2()
    Local aArea := GetArea()
 
    //Atualiza a descrição, com a variável pública criada no ponto de entrada MT120TEL
    SC7->C7_INTEGOL := cXOLAux
 
    RestArea(aArea)
Return

Static Function _SaldoSb2()
	Local _aArea	:=	GetArea()
	Local cFilial  := GdFieldGet('C7_FILIAL')
	Local cProduto := GdFieldGet('C7_PRODUTO')
	Local cLocal   := GdFieldGet('C7_LOCAL')
	Local cFilBkp := cFilAnt
	dbselectarea('SB1')
	dbSetOrder(1)
	SB1->(msSeek(cFilial + cProduto + cLocal))
	If FWModeAccess("SB1")=="E"
		cFilAnt := SB1->B1_FILIAL
	EndIf	
	MaViewSB2(SB1->B1_COD)
	cFilAnt := cFilBkp
	

	RestArea(_aArea)
Return Nil
	 
 