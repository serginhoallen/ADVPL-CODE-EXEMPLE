#INCLUDE "PROTHEUS.CH"
/*/-----------------------------------------------------------------/
{Protheus.doc} WMSAVISO
Ponto de entrada para controlar a apresentação da tela de mensagens.
LOCALIZAÇÃO : WmsExeDCF() responsável pelo execução dos Serviços do WMS.
O ponto se encontra antes de apresentação da tela de mensagens,
ao final da execução.

@type  User Function - Ponto de entrada
@author Jean Rehermann - Solutio IT
@since 06/03/2020
@version P12.25

@return lRet - Lógico - .T. Exibe o aviso WMS
                        .F. Não exibe o aviso WMS
/-----------------------------------------------------------------/*/
User Function WMSAVISO()

	Local lRet    := .T.
	Local nCntFor := 0
	Local cMemo   := ""

	If IsInCallStack("ACDV025") .And.;     // Producao Pcp Mod 2 - Telnet
	   IsInCallStack("CB025GRV") .And.;    // Realiza gravacao dos arquivos para apontar a Producao
	   IsInCallStack("A681INCLUI") .And.;  // Programa de inclusao do movimento de estoque
	   IsInCallStack("WMSEXEDCF")          // Execucao de servico do WMS

		lRet := .F.

		If Type('aWmsAviso')=='A'
			
			IF !Empty( aWmsAviso )

				For nCntFor := 1 To Len( aWmsAviso )
					If nCntFor == 1
						cMemo := aWmsAviso[ nCntFor ]
					Else
						cMemo += CLRF+aWmsAviso[ nCntFor ]
					EndIf
				Next
	
				If IsTelnet() .And. VtModelo() == "RF" .And. !Empty( cMemo )
					//VtDispFile( NomeAutoLog(),.t.)
					VTAlert(cMemo)
				EndIf
			
			ENDIF //Empty

		EndIf

	EndIf

Return( lRet )