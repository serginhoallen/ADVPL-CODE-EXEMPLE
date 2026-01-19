#include 'protheus.ch'
#include 'parmtype.ch'

#DEFINE  ENTER CHR(13)+CHR(10)

/*/{Protheus.doc} DLATUDCF
Gravação DCF nos apontamentos de produção
@type function
@author
@since 25/06/2018
@version P12.1.17

Vetor PARAMIXB onde,
aParam[01] = C, 03, Alias do Arquivo que disparou a Execucao do Servico
aParam[02] = C, 03, Alias do Arquivo onde o Servico esta gravado
aParam[03] = C, 06, Servico
aParam[04] = C, 06, Documento
aParam[05] = C, 03, Serie
aParam[06] = C, 06, Cliente/Fornecedor
aParam[07] = C, 02, Loja
aParam[08] = C, 15, Produto
aParam[09] = C, 02, Armazem
aParam[10] = C, 06, Numero Sequencial
aParam[11] = N, , Quantidade

@return Nil (Nulo)
/*/

user function DLATUDCF()

//Tratamento apropriação indireta

Local _aArea 	:= GETAREA()
Local lSD4 		:= PARAMIXB[02] == "SD4"
Local cLocOri	:= PARAMIXB[09]

    if lSD4 .AND. cLocOri <> "40"

	DbselectArea("SB1")
	DbSetOrder(1)
	DBSeek(xFilial("SB1")+PARAMIXB[08])

        if SB1->B1_APROPRI == "I"
		DBSelectArea("DCF")
		Reclock("DCF",.f.)
			DCF->DCF_LOCAL 	:= SB1->B1_LOCPAD
			PARAMIXB[09] 	:= SB1->B1_LOCPAD
		MsUnlock()
        endif

	DbselectArea("SBE")
	Dbsetorder(1)
	DbSeek(xFilial("SBE")+PARAMIXB[09]+DCF->DCF_ENDER)

	DBSelectArea("DCF")
	RecLock("DCF",.f.)
		DCF->DCF_ESTFIS := SBE->BE_ESTFIS
	MsUnlock()

    endif

RESTAREA(_aArea)

Return