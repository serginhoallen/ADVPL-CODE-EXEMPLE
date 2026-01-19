#Include "PROTHEUS.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MTA120E  ¦ Autor ¦                ¦ Data ¦ 2018/10/04	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦DESCRICAO ¦Function A120PEDIDO - Função do Pedido de Compras e         ¦¦¦
¦¦¦Autorização de Entrega responsável pela inclusão, alteração, exclusão e¦¦¦ 
¦¦¦cópia dos PCs. 														  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦EM QUE PONTO ¦ Após a montagem da dialog do pedido de compras. É       ¦¦¦
¦¦¦acionado quando o usuário clicar nos botões OK (Ctrl O) ou CANCELAR    ¦¦¦
¦¦¦(Ctrl X) na exclusão de um PC ou AE. Deve ser utilizado para validar   ¦¦¦
¦¦¦se o PC ou AE será excluído ('retorno .T.') ou não ('retorno .F.') ,   ¦¦¦
¦¦¦após a confirmação do sistema.                                         ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function MTA120E()
	local lRet := .T.
	local gwOpc := PARAMIXB[1] //1 - OK; 0 - Cancelar
	private gwPedido := PARAMIXB[2] //Número do Pedido	
	
	if(gwOpc == 1)
		lRet := fJustificativa(gwPedido)
	endif

return lRet

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fJustificativa  ¦ Autor ¦  Joao Elso ¦ Data ¦ 2018/10/04	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦DESCRICAO ¦Fonte para montar a tela de justificativa na exclusao do 	  ¦¦¦
¦¦¦pedido 							 									  ¦¦¦	
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

static function fJustificativa()
	local lRet := .T.
	local lJust := GetMv("MV_XLJUS",,.F.) //Parametro para Habilitar/Desabilitar justificativa
	Local oButton2
	Local oButton3
	Local oGet2
	Local oSay2
	Private cGet1 := Space(60)

	Static oDlg
	
	if !lJust
		return .T.
	endif 
	
	DEFINE MSDIALOG oDlg TITLE "Justificativa Exclusao de Pedido de Compras" FROM 000, 000  TO 300, 500 COLORS 0, 16777215 PIXEL

	@ 041, 024 SAY oSay2 PROMPT "Por favor informar a justificativa:" SIZE 053, 015 OF oDlg COLORS 0, 16777215 PIXEL
	@ 041, 084 MSGET oGet2 VAR cGet1 SIZE 145, 027 OF oDlg COLORS 0, 16777215 PIXEL
	@ 116, 044 BUTTON oButton3 PROMPT "Ok" SIZE 035, 012 OF oDlg PIXEL ACTION lRet := fOk()
	@ 116, 179 BUTTON oButton2 PROMPT "Cancelar" SIZE 035, 012 OF oDlg PIXEL ACTION lRet := fCancelar()

	ACTIVATE MSDIALOG oDlg CENTERED

return lRet

static function fOk()
	local lRet := .T.
	local aArea := getArea()
	if empty(cGet1)
		MsgStop("E necessario apresentar uma justificativa para a exclusao do pedido","Informe uma justificativa(fJustificativa)")
		restArea(aArea)
		return .F.
	endif

	oDlg:End()

	DbSelectArea("SC7")
	SC7->(DbSetOrder(1))//C7_FILIAL, C7_NUM, C7_ITEM, C7_SEQUEN, R_E_C_N_O_, D_E_L_E_T_

	if SC7->(DbSeek(xFilial("SC7") + gwPedido))
		while SC7->(!EoF()) .AND. SC7->(C7_FILIAL + C7_NUM ) == xFilial("SC7") + gwPedido
			RecLock("SC7",.F.)
			SC7->C7_XJUSEX := alltrim(cGet1) 
			MsUnlock()
			SC7->(DbSkip())
		enddo

	endif
	restArea(aArea)
return lRet

static function fCancelar()
	oDlg:End()
return .F.
