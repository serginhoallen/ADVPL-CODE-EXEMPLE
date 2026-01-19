#include 'tbiconn.ch'
#include "rwmake.ch"
#include "protheus.ch"
#include "topconn.ch"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#Include "TOTVS.ch"
#Include 'totvs.ch'
#INCLUDE "DBTREE.CH"
// ????????????????????????????????????????????????????????????????????????
// ?  Desenvolvido por: Sérgio Ortória Simões                             ?
// ?  Data: 23/04/2025                                                    ?
// ?  "Se ta funcionando então não mexe."                                 ?
// ?  Linkedin: http://shre.ink/sergiosimoes                              ? 
// ????????????????????????????????????????????????????????????????????????



//???????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????
//? Fonte para criação de tabelas e campo direto no dicionario sem SQL                                                              ?                                                                                                              
//? Ao efetuar o login, o fonte realiza mostra opções de importação via XLSX                                                        ?                                                                                                              
//? O excel DEVE ser uma copia completa das query das tabelas SX2,SIX,SX3,SX6,SX7 para ter funcionamento completo                   ?
//? Cabe o usuario Tecnico decidir se vai ser inteiro ou só os customizados                                                         ?
//???????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????


User Function XTmpDevMan()
	local cQry := ""
	local ll   := 1
	local nX   := 1
	local cDropQry := ""
	local aTab := {		"CDV", ;
		"NNR", ;
		"NNS", ;
		"SA1", ;
		"SA2", ;
		"SB1", ;
		"SBM", ;
		"SC1", ;
		"SC5", ;
		"SC7", ;
		"SC9", ;
		"SCP", ;
		"SCR", ;
		"SD1", ;
		"SE2", ;
		"SF1", ;
		"SF4", ;
		"SL1", ;
		"SLQ",  }
	;




	conout("----------- Inicio do processo -----------------")

	for nX := 1 to len(aTab)

		if 	aTab[nX] <> "SC7" .AND. aTab[nX] <> "SCR"	//	 aTab[nX] == "NNR" .OR.		 aTab[nX] == "NNS" .OR.		 aTab[nX] == "SA1" .OR.		 aTab[nX] == "SA2" .OR.		 aTab[nX] == "SB1" .OR.		 aTab[nX] == "SBM" .OR.		 aTab[nX] == "SC1" .OR.		 aTab[nX] == "SC5" .OR.		 aTab[nX] == "SC7" .OR.		 aTab[nX] == "SC9" .OR.		 aTab[nX] == "SCP" .OR.		 aTab[nX] == "SCR" .OR.		 aTab[nX] == "SD1" .OR.		 aTab[nX] == "SE2" .OR.		 aTab[nX] == "SF1" .OR.		 aTab[nX] == "SF4" .OR.		 aTab[nX] == "SL1" .OR.		"SLQ"
			DbSelectarea(aTab[nX])                                                                          //                                                                        //
			DbGotop()                                                                                      //                                                            //
			DbCloseArea()    
		endif	                                                                              //
			//                                                                //
			cDropQry := "DROP TABLE "+aTab[nX]+ "020 "                                                 //                                                                                                     //
			nErro := Tcsqlexec(cDropQry) //entra na query                                                      //                                                                                                //
			If nErro <> 0                                                                                      //                                                                //
				Conout("Erro na execução da query: "+TcSqlError(), "Atenção")                                  //                                                                                                                    //
				MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção")                                 //                                                                                                                     //
				DisarmTransaction()
				(aTab[nX])->(DbCloseArea())
				return                                                                   //                                                                          //
			EndIf                                                                                              //                                                        //
			if nErro == 0                                                                                      //                                                                //
				aTabC := {aTab[nX]}                                                                             //                                                                         ///
				For ll:=1 to len(aTabC)                                                                                                                                                      //
					//CHKFILE(aTabC[ll])                                                                                                                                                      //
					//
					CHECKFILE(aTabC[ll],RetSQLName(aTabC[ll]))                                                                                                                                           //
					conout("Tabela " + aTabC[ll] + ' OK !')                                                                                                                                                      //
					(aTabC[ll])->(dbclosearea())                                                                                                                                                      //
				Next local
			endif
		//ENDIF

		//	IF  aTab[nX] <> "CDV" .and.	aTab[nX] <> "NNR" .and.	aTab[nX] <> "NNS" .and.		 aTab[nX] <> "SA1" .and.		 aTab[nX] <> "SA2" .and.		 aTab[nX] <> "SB1" .and.		 aTab[nX] <> "SBM" .and.		 aTab[nX] <> "SC1" .and.		 aTab[nX] <> "SC5" .and.		 aTab[nX] <> "SC7" .and.		 aTab[nX] <> "SC9" .and.		 aTab[nX] <> "SCP" .and.		 aTab[nX] <> "SCR" .and.		 aTab[nX] <> "SD1" .and.		 aTab[nX] <> "SE2" .and.		 aTab[nX] <> "SF1" .and.		 aTab[nX] <> "SF4" .and.		 aTab[nX] <> "SL1" .and.		"SLQ"
		//aTabC := {aTab[nX]}                                                                             //                                                                         ///
		//For ll:=1 to len(aTabC)                                                                                                                                                      //
		//	CHKFILE(aTabC[ll])                                                                                                                                                      //
		//	//
		//	//CHECKFILE(aTabC[ll],RetSQLName(aTabC[ll]))                                                                                                                                           //
		//	conout("Tabela CUSTOMIZADA" + aTabC[ll] + ' OK !')                                                                                                                                                      //
		//	(aTabC[ll])->(dbclosearea())                                                                                                                                                      //
		//Next local

		//	ENDIF

	NEXT
	conout("----------- Fim do processo -----------------")

return
