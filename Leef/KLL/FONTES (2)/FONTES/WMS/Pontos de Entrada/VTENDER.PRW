#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "apvt100.ch"

/*/{Protheus.doc} VTENDER
Chamado nos pontos de entrada PE_A680WMSO e PE_A250WMSO
para definir o endereço da produção, exceto para o CORTE
e locais onde houve movimentação (aprop. direta) via convocacao

@type function
@author Rafael Scheibler
@since 03/06/2019
@version P12.1.17

@return Caracter ->> endereço digitado pelo usuário
/*/

User Function VTENDER()

Local _cEndereco := SPACE(LEN(SDB->DB_LOCALIZ))
Private lRet := .f.

    While !lRet

	VTClear()
	DLVTCabec("Endereco de Origem", .F., .F., .T.)
	
	@ 02, 00 VTSay PadR("Digite Endereco: ", VTMaxCol())
	@ 03, 00 VTGet _cEndereco pict '@!' Valid VldEnd( _cEndereco ) // Valida se o endereço é válido
	
	VTRead
	
        If VTLastKey() == 27
		VTClear()
            IF EMPTY(_cEndereco) .OR. !VldEnd(_cEndereco)
			DLVTCabec("AVISO", .F., .F., .T.)
			Alert("Endereco Origem Obrigatorio!")
            ELSE
			Exit
            ENDIF
        EndIf

    Enddo

Return _cEndereco


//Função para validar o endereço digitado no apontamento
Static Function VldEnd(_cEndereco)

Local _lRet := .f.
Local cLocal := GETMV("MV_LOCPROC")

DBSelectArea("SBE")
DBSetOrder(1)
    IF DBSeek(xFilial("SBE")+cLocal+UPPER(_cEndereco))
	_lRet := .t. //Encontrou o Endereco
	lRet := .t. //Seta a variável Private do VTENDE
    ELSE
	Alert("Endereco invalido!")
    ENDIF

Return _lRet