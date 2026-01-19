#include "PROTHEUS.CH"
#include 'Tbiconn.ch'
#include "Rwmake.ch"
#include "Topconn.ch"

// ===================================================================================
// |  Desenvolvido por: Sérgio Ortória Simões                                        |
// |  Data: 23/04/2025                                                               |
// |  "Se ta funcionando então não mexe."                                            |
// |  Linkedin: http://shre.ink/sergiosimoes                                         | 
// ===================================================================================
// | ------------------------------------------------------------------------------- |              
// | ?? ATENÇÃO: DEVE SUBIR NO MENU E RODAR DO JEITO QUE TÁ, EM MODO EXCLUSIVO!      |                          
// | ------------------------------------------------------------------------------- |              
// ===================================================================================

User function recriatab()

	Local nZ       := 0
	Local nErro    := 0
	Local cQuery   := ""
	Local cTab010  := ""
	Local cX2KEY   := ""
	Local cX2ARQ   := ""
	Local cAliasNew  := GetNextAlias()
	Static lCria   := .T.
	Static lRecria := .F.
	Static aTab    := {}
	//Static aTab    := { "ST0070"}

	//Static aTab    := {  "SP2080", "SP4080", "SP6080", "SP9080", "SPA080", "SPJ080", "SRV020", "ST0070", "ST1070", "ST2070", "ST3070", "ST4070", "ST5070", "ST6070", "ST7070", "ST8070", "ST9070", "STA070", "STB070", "STC070", "STD070", "STE070", "STF070", "STG070", "STH070", "STI070", "STJ070", "STK070", "STL070", "STM070", "STN070", "STO070", "STP070", "STQ070", "STR070", "STS070", "STT070", "STU070", "STV070", "STW070", "STX070", "STY070", "STZ070", "TP1070", "TP2070", "TP3070", "TP5070", "TP9070", "TPA070", "TPB070", "TPC070", "TPD070", "TPF070", "TPG070", "TPH070", "TPJ070", "TPK070", "TPL070", "TPM070", "TPN070", "TPO070", "TPP070", "TPQ070", "TPR070", "TPS070", "TPU070", "TPV070", "TPW070", "TPX070", "TPY070", "TPZ070", "TQ0070", "TQ1070", "TQA070", "TQB070", "TQC070", "TQD070", "TQE070", "TP0070", "TP7070", "TP8070", "TPT070", "TQ2070", "TQ3070", "TQ4070", "TQ6070", "TQ9070", "TQI070", "TQJ070", "TQN070", "TQP070", "TQQ070", "TQS070", "TQV070", "TQW070", "TQY070", "TQZ070", "TR1070", "TR2070", "TR3070", "TR4070", "TR7070", "TR8070", "TR9070", "TRA070", "TRC070", "TRF070", "TRG070", "TRH070", "TRI070", "TRJ070", "TRK070", "TRL070", "TRM070", "TRN070", "TRO070", "TRP070", "TRS070", "TRT070", "TRV070", "TRX070", "TS0070", "TS1070", "TS2070", "TS3070", "TS5070", "TS6070", "TS7070", "TS8070", "TSE070", "TSG070", "TSI070", "TSJ070", "TSO070", "TSQ070", "TSR070", "TSS070", "TSV070", "TSY070", "TT1070", "TT2070", "TT3070", "TT4070", "TT5070", "TT8070", "TT9070", "TTX070", "TTP070", "RFD080", "DJ0020", "DJ2020", "DJ3020", "DJ4020", "DJ5020", "DJ6020", "DJ7020", "DJ8020", "DJ9020", "DJA020", "DYS020", "DYT020", "DYU020", "DYV020", "DYX020", "DJB020", "DDQ020", "DDZ020", "DIR020", "DIS020", "DIT020", "DIU020", "DIV020", "DIX020", "DIY020", "DIP020", "DYW020", "DYY020", "DYZ020", "DIZ020", "DDS020", "DDT020", "DDU020", "DDV020", "DDX020", "DDY020" }

	cQuery := " select X2_CHAVE, X2_ARQUIVO "
	cQuery += " from SX2010 "
	cQuery += " where X2_ARQUIVO NOT LIKE '%010%' "
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasNew,.T.,.T.)

	Do While (cAliasNew)->(!EOF())

		cX2KEY := Alltrim((cAliasNew)->X2_CHAVE)
		cX2ARQ := Alltrim((cAliasNew)->X2_ARQUIVO)

		aadd(aTab,{cX2KEY , cX2ARQ } )

		(cAliasNew)->(dbSkip())

	EndDo

//Primeiramente altero o X2_ARQUVIO da tabela para 01
	For nZ := 1 to len(aTab)
		DbSelectArea("SX2")
		DbSetOrder(1)
		if DBSEEK(aTab[nZ][1])
			cTab010 := aTab[nZ][1]
			reclock("SX2",.F.)
			//SX2->X2_ARQUIVO := Alltrim(cTab010)+"010"
			MSUNLOCK()
		Else
			FWAlertInfo("X2_ARQUIVO JA CONTEM O GRUPO 010")
		Endif

		IF cTab010 <>"ST1" .AND. cTab010 <> "TQB"
			DbSelectArea(cTab010)
			(cTab010)->(DbCloseArea())
		Endif

//Posterior, eu dropo a tabela 01 para ela ter os campos da tabela do outro grupo quando recriar
		cQuery := "DROP TABLE "+cTab010+ "010 "
		//nErro := Tcsqlexec(cQuery) //entra na query
		If nErro <> 0
			Conout("Erro na execução da query: "+TcSqlError(), "Atenção")
			MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção")
			DisarmTransaction()
		EndIf

//Recrio a tabela
		If nErro == 0
			CHKFILE(cTab010)
			DbSelectarea(cTab010)
			DbGotop()
			FWAlertSucess("Tabela " + cTab010 + ' Re-Criada !',"Aviso")
			(cTab010)->(dbclosearea())
		endif

	Next


Return
User function Passdata(aTab)

	Local nX      := 0
	Local nErro      := 0
	Local cQuery  := ""
	local cTab010 := ""
	local cCampos := ""
	local cSQLRec := ", D_E_L_E_T_, R_E_C_N_O_, R_E_C_D_E_L_"
	Static aTab   := {}
	Local cX2KEY   := ""
	Local cX2ARQ   := ""
	Local cAliasNew  := GetNextAlias()
	//Static aTab   := { "ST0070"}
	//Static aTab    := {  "SP2080", "SP4080", "SP6080", "SP9080", "SPA080", "SPJ080", "SRV020", "ST0070", "ST1070", "ST2070", "ST3070", "ST4070", "ST5070", "ST6070", "ST7070", "ST8070", "ST9070", "STA070", "STB070", "STC070", "STD070", "STE070", "STF070", "STG070", "STH070", "STI070", "STJ070", "STK070", "STL070", "STM070", "STN070", "STO070", "STP070", "STQ070", "STR070", "STS070", "STT070", "STU070", "STV070", "STW070", "STX070", "STY070", "STZ070", "TP1070", "TP2070", "TP3070", "TP5070", "TP9070", "TPA070", "TPB070", "TPC070", "TPD070", "TPF070", "TPG070", "TPH070", "TPJ070", "TPK070", "TPL070", "TPM070", "TPN070", "TPO070", "TPP070", "TPQ070", "TPR070", "TPS070", "TPU070", "TPV070", "TPW070", "TPX070", "TPY070", "TPZ070", "TQ0070", "TQ1070", "TQA070", "TQB070", "TQC070", "TQD070", "TQE070", "TP0070", "TP7070", "TP8070", "TPT070", "TQ2070", "TQ3070", "TQ4070", "TQ6070", "TQ9070", "TQI070", "TQJ070", "TQN070", "TQP070", "TQQ070", "TQS070", "TQV070", "TQW070", "TQY070", "TQZ070", "TR1070", "TR2070", "TR3070", "TR4070", "TR7070", "TR8070", "TR9070", "TRA070", "TRC070", "TRF070", "TRG070", "TRH070", "TRI070", "TRJ070", "TRK070", "TRL070", "TRM070", "TRN070", "TRO070", "TRP070", "TRS070", "TRT070", "TRV070", "TRX070", "TS0070", "TS1070", "TS2070", "TS3070", "TS5070", "TS6070", "TS7070", "TS8070", "TSE070", "TSG070", "TSI070", "TSJ070", "TSO070", "TSQ070", "TSR070", "TSS070", "TSV070", "TSY070", "TT1070", "TT2070", "TT3070", "TT4070", "TT5070", "TT8070", "TT9070", "TTX070", "TTP070", "RFD080", "DJ0020", "DJ2020", "DJ3020", "DJ4020", "DJ5020", "DJ6020", "DJ7020", "DJ8020", "DJ9020", "DJA020", "DYS020", "DYT020", "DYU020", "DYV020", "DYX020", "DJB020", "DDQ020", "DDZ020", "DIR020", "DIS020", "DIT020", "DIU020", "DIV020", "DIX020", "DIY020", "DIP020", "DYW020", "DYY020", "DYZ020", "DIZ020", "DDS020", "DDT020", "DDU020", "DDV020", "DDX020", "DDY020" }


	cQuery := " select X2_CHAVE, X2_ARQUIVO "
	cQuery += " from SX2010 "
	cQuery += " where X2_ARQUIVO NOT LIKE '%010%' "
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasNew,.T.,.T.)

	Do While (cAliasNew)->(!EOF())

		cX2KEY := Alltrim((cAliasNew)->X2_CHAVE)
		cX2ARQ := Alltrim((cAliasNew)->X2_ARQUIVO)

		aadd(aTab,{cX2KEY , cX2ARQ } )

		(cAliasNew)->(dbSkip())

	EndDo

	For nX := 1 to len(aTab)
		cTab010 := aTab[nX][1]
		DbSelectArea(cTab010)
		DbGotop()
		cCampos:=TableFields(cTab010,1,",")
		DbCloseArea()

		Conout("=================================================")
		Conout("Começando a passar os dados da tabela "+cTab010+"")
		Conout("=================================================")
//Realiza o insert dos dados da tabela de grupo diferente na tabela 010
		cQuery := " INSERT INTO "+cTab010+"010 ("+cCampos+cSQLRec+")"
		cQuery += " SELECT "+cCampos+cSQLRec+ " "
		cQuery += " FROM "+aTab[nX][2]+"  TAB "
		cQuery += " WHERE TAB.D_E_L_E_T_ <> '*' "
		//nErro := Tcsqlexec(cQuery)
		If nErro <> 0
			Conout("Erro na execução da query: "+TcSqlError(), "Atenção")
			Conout("=================================================")
			Conout("Erro na tabela "+cTab010+"")
			DisarmTransaction()
			return
		EndIf
		IF nErro == 0
			Conout("Dados da tabela "+cTab010+" inseridos com sucesso")
			Conout("=================================================")
		ENDIF
	NEXT


	Conout("================  Sucesso!  ==================")
	FWAlertInfo("Revise os dados nas tabelas!","Fim do Processo")
	Conout("============== Fim da transação ==============")
	Conout("                                              ")
	Conout("                                              ")
	Conout("=====================  Atenção!  =================")
	Conout("================ Verifique cada tabela ================")

Return
