#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TOTVS.CH"
#INCLUDE 'RWMAKE.CH'

// ##################################################################################
// LEEF TECNOLOGIA                 		                                           ##
// ------------------------------------------------------------------------------- ##
// Referencia: PE_MT093G1.PRW                                                      ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 12/05/2020                                                          ##
// Objetivo..: Excluir registros da SG1 para serem inseridos novamente de acordo   ##
//           : com a SBU. Chamado 45595                                            ##
// ##################################################################################

User function MT093G1()
	Local aAlias
	Local cG1Area
	Local cCodigo
	Local cG1REC

	//USADO POIS ESTOA GERANDO ORDENS COM ATRASO E FICANDO A DATA DA OP FORA DA VIGENCIA DA ESTRUTURA, ELA NAO GERA EMPENHO

	SG1->( RecLock( 'SG1', .f. ) )
	SG1->G1_OBSERV	:= dtoc(SG1->G1_INI)
	SG1->G1_INI	    := ctod('')
	SG1->( MsUnlock() )


	If Alias() == "SG1" .And. IsInCallStack("MATA410") .And. ValType(_SG1DEL) != "U"

		If _SG1DEL
			cCodigo := SG1->G1_COD
			cG1REC  := SG1->(Recno())
			cG1Area := SG1->(GetArea())
			aAlias  := GetArea()
			_SG1DEL := .F.

			dbSelectArea("SG1")
			dbSetOrder(1)

			If dbSeek(xFilial("SG1") + cCodigo)

				While SG1->(!Eof()) .And. cCodigo == SG1->G1_COD

					If SG1->(Recno()) <> cG1REC
						Reclock("SG1", .F.)
						DbDelete()
						Msunlock()
					EndIf

					SG1->(DbSkip())
				EndDo
			EndIf

			RestArea(aAlias)
			RestArea(cG1Area)
		EndIf
	EndIf
Return


