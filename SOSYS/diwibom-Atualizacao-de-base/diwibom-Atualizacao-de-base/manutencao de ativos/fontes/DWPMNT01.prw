#include 'protheus.ch'
#include 'parmtype.ch'

//vali dação usuário no campo TJ_LOJA
user function DWPMNT01()
	
	If Empty(M->TJ_LOJA) .and. !Empty(M->TJ_CLIENTE) 
		msgalert("Campo Loja deve ser preenchido.")
		return .F.
	Elseif !Empty(M->TJ_CLIENTE) .and. !Empty(M->TJ_LOJA)
		Return ExistCpo('SA1',M->TJ_CLIENTE+M->TJ_LOJA)
	Endif
return .T.