#include 'protheus.ch'
#INCLUDE "rwmake.ch"

/*/{Protheus.doc} KLLLPed
Executa a liberação WMS do Pedido de Venda.
Alteração do campo C9_BLWMMS

@author Rafael Scheibler
@since 24/04/2020
@version 1.0
@type function
/*/

User Function KLLLPed()

Local cUser	:= Alltrim(RetCodUsr())

Local aPergs    := {}
Local _Pedido   := Space(TamSX3('C5_NUM')[01])

aAdd(aPergs, {1, "Pedido",  _Pedido,  "", ".T.", "SC5", ".T.", 80,  .F.})

    IF "000000" $ cUser .or. "000087" $ cUser

        #IFDEF TOP
            IF !fDigSenha()
                Return
            Endif
        #ELSE
            MsgStop("Essa rotina funciona somente no ambiente TOP.","ATENÇÃO")
            Return
        #ENDIF

        If ParamBox(aPergs, "Informe o parâmetro")
            MsAguarde( { || LibPVC9() }, 'Selecionando Pedido de Vendas...', 'Aguarde...' )
        else
            MsgInfo("Processo abortado.","FIM")
        EndIf

    ELSE
        MsgStop("Usuário não autorizado para uso da rotina.")
    ENDIF

Return


//Tela de autenticação para reimpressão de etiquetas
Static Function fDigSenha()

Private _lReturn := .f.
Private cSenha   := Space(10)
Private cSenhAce := PadR("31142606",10)

@ 067,020 To 169,312 Dialog Senhadlg Title OemToAnsi("Liberação de Acesso")
@ 015,005 Say OemToAnsi("Informe a senha para o acesso ?") Size 80,8
@ 015,089 Get cSenha Size 50,10 Password
@ 037,106 BmpButton Type 1 Action fOK()
@ 037,055 BmpButton Type 2 Action Close(Senhadlg)
Activate Dialog Senhadlg CENTERED

Return(_lReturn)


//Função que valida a senha digitada
Static Function fOK()

    If alltrim(csenha) == alltrim(cSenhAce)
	    _lReturn  := .T.
	    Close(Senhadlg)
    Else
	    MsgStop("Senha incorreta, verifique !!!")
	    cSenha  := Space(10)
	    dlgRefresh(Senhadlg)
    Endif

Return


//Rotina para atualização da liberação do PV
Static Function LibPVC9()

Local cPedido := MV_PAR01

    If MSGYESNO( "Deseja realmente liberar o bloqueio WMS do Pedido " + cPedido + "?" )

        DbSelectArea("SC9")
        DBSetOrder(1)

        if DBSeek(xFilial("SC9")+cPedido)

            While SC9->(!eof()) .and. SC9->C9_FILIAL == xFilial("SC9") .and. SC9->C9_PEDIDO == cPedido

                IF SC9->C9_BLWMS == "01"
                    RecLock("SC9",.f.)
                        SC9->C9_BLWMS := "05"
                    MsUnlock()
                ENDIF

                SC9->(DBSkip())
            EndDo

            MsgAlert("Liberação efetuada com sucesso!","FIM")
        ELSE
            MsgInfo("Liberação não localizada.","ATENÇÃO")
        ENDIF
    else
        MsgInfo("Processo abortado.","FIM")
    EndIf

Return
