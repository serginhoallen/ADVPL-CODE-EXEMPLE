#include "rwmake.ch"
#include "Totvs.ch"
#include "Protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED380A    บAutor  ณWillian Wamser Rosa    บ Data ณ 05/01/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte criado para inserir as horas dos recursos na Z30010.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED380A()
	***********************
	Local cPerg:="VED380A"
	Local lErro:=.F.

	dbSelectArea("Z30")

	fAjusSX1(cPerg)

	If Pergunte(cPerg,.T.)
		MsgRun("Aguarde, cadastrando as horas..",,{|| lErro:=fValReg()})
		If(!lErro)
			Aviso("Imp. de horas dos recursos","Processamento realizado com sucesso!",{"Ok"})
		EndIf
	EndIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED380A    บAutor  ณWillian Wamser Rosa  บ Data ณ  27/03/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte criado para validar os registros.                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValReg()

	Local cQryZ13:=""
	Local cQryDel:=""
	Local nStatusDel:=0
	Local lErro:=.F.

	If(Len(AllTrim(MV_PAR05))=5)
		If(AT(".",MV_PAR05)<>0)
			
			If(Val(MV_PAR05)<=24)

				cQryZ13+=" SELECT "
				cQryZ13+="  Z30_DATA "
				cQryZ13+=" FROM "
				cQryZ13+="  "+RetSqlName("Z30")+" "
				cQryZ13+=" WHERE "
				cQryZ13+="  D_E_L_E_T_<>'*' "
				cQryZ13+="  AND "
				cQryZ13+="  Z30_DATA BETWEEN '"+dtos(MV_PAR01)+"' AND '"+dtos(MV_PAR02)+"' "
				cQryZ13+="  AND "
				cQryZ13+="  Z30_RECURS BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
				cQryZ13+="  AND "
				cQryZ13+="  Z30_FILIAL='"+xFilial("Z30")+"' "

				If Select("QRYZ30") > 0
					dbSelectARea("QRYZ30")
					dbCloseArea()
				Endif

				cQryZ13 := ChangeQuery(cQryZ13)
				TCQUERY cQryZ13 NEW ALIAS "QRYZ30"

				If(QRYZ30->(!Eof()))
					If (Aviso("Imp. de horas dos recursos","Jแ existe registros dentro do perํodo informado, deseja apagar todos os registros do perํodo "+dtos(MV_PAR01)+" at้ "+dtos(MV_PAR02)+" jแ cadastrados e recriar tudo novamente?",{"Sim","Nใo"})==1)

						cQryDel+=" UPDATE "
						cQryDel+="    "+RetSqlName("Z30")+" "
						cQryDel+=" SET "
						cQryDel+="    D_E_L_E_T_='*', "
						cQryDel+="    R_E_C_D_E_L_ = R_E_C_N_O_ "
						cQryDel+=" WHERE "
						cQryDel+="  D_E_L_E_T_<>'*' "
						cQryDel+="  AND "
						cQryDel+="  Z30_DATA BETWEEN '"+dtos(MV_PAR01)+"' AND '"+dtos(MV_PAR02)+"' "
						cQryDel+="  AND "
						cQryDel+="  Z30_RECURS BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
						cQryDel+="  AND "
						cQryDel+="  Z30_FILIAL='"+xFilial("Z30")+"' "

						nStatusDel := TCSqlExec(cQryDel)

						If (nStatusDel < 0)
							conout("TCSQLError() " + TCSQLError())
						Else
							fInsereZ30()
						endif
					EndIf
				Else
					fInsereZ30()
				EndIf
			Else
				Aviso("Imp. Calendแrio","O campo hora nใo pode ser maior que 24 horas. Por favor, verifique.",{"Ok"})
				lErro:=.T.
				U_VED380A()			
			EndIf	
		Else
			Aviso("Imp. Calendแrio","O campo hora nใo tem '.' como separador. Por favor, verifique.",{"Ok"})
			lErro:=.T.
			U_VED380A()
			
		EndIf
	Else
		Aviso("Imp. Calendแrio","O campo hora tem que ter 5 caracteres. Por favor, verifique.",{"Ok"})
		lErro:=.T.
		U_VED380A()	
	EndIf
Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED380A    บAutor  ณWillian Wamser Rosa  บ Data ณ  25/03/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte criado para inserir os produtos nใo cadastrados       บฑฑ
ฑฑบ          ณna Z30010                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ30()

	Local cQryGru:=""
	Local cQrySH1:=""

	cQrySH1+=" SELECT "
	cQrySH1+="  H1_CODIGO "
	cQrySH1+=" FROM "
	cQrySH1+="  "+RetSqlName("SH1")+" "
	cQrySH1+=" WHERE "
	cQrySH1+="  H1_GESTAO<>'N' "
	cQrySH1+="  AND "
	cQrySH1+="  D_E_L_E_T_<>'*' "
	cQrySH1+="  AND "
	cQrySH1+="  H1_FILIAL='"+xFilial("SH1")+"' "
	cQrySH1+="  AND "
	cQrySH1+="  H1_CODIGO BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
	cQrySH1+=" ORDER BY H1_CODIGO "

	If Select("QRYSH1") > 0
		dbSelectARea("QRYSH1")
		dbCloseArea()
	Endif

	cQrySH1 := ChangeQuery(cQrySH1)
	TCQUERY cQrySH1 NEW ALIAS "QRYSH1"

	cQryGru+=" SELECT "
	cQryGru+="     cast(dat_refer_texto as date) DTCOMP "
	cQryGru+=" FROM "
	cQryGru+="     eis_dimensao_dat "
	cQryGru+=" WHERE "
	cQryGru+="     dat_refer_texto between '"+dtos(MV_PAR01)+"' AND '"+dtos(MV_PAR02)+"' "
	cQryGru+=" order by 1 "

	If Select("QRYEIS") > 0
		dbSelectARea("QRYEIS")
		dbCloseArea()
	Endif

	//cQryGru := ChangeQuery(cQryGru)
	TCQUERY cQryGru NEW ALIAS "QRYEIS"

	while (QRYSH1->(!Eof()))
		while (QRYEIS->(!Eof()))

			Reclock("Z30" , .T.)

			Z30->Z30_DATA:=QRYEIS->DTCOMP
			Z30->Z30_RECURS:=QRYSH1->H1_CODIGO
			Z30->Z30_HORAS:=MV_PAR05
			Z30->Z30_DTCADA:=Date()
			Z30->Z30_HRCADA:=TIME()
			Z30->Z30_NUSUCA:=UsrRetName(RetCodUsr())
			Z30->Z30_DTALTE:=Date()
			Z30->Z30_HRALTE:=TIME()
			Z30->Z30_NUSUAL:=UsrRetName(RetCodUsr())
			Z30->Z30_FILIAL:=xFilial("Z30")

			Z30->(MSUnlock())

			QRYEIS->(DBSkip())

		EndDo
        QRYEIS->(DBGoTop())
		QRYSH1->(DBSkip())
	EndDo
Return

Static function fAjusSX1(cPerg)
	*******************************
	Local aArea := GetArea()

	U_XPutSx1(cPerg,"01","Data Inicial","","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a data inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Data Final","","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a data final"},{""},{""})
	U_XPutSx1(cPerg,"03","Recurso Inicial","","","mv_ch3","C",06,0,1,"G","","SH1","","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o recurso inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Recurso Final","","","mv_ch4","C",06,0,1,"G","","SH1","","","mv_par04","","","","","","","","","","","","","","","","",{"Informe o recurso final"},{""},{""})
	U_XPutSx1(cPerg,"05","Horas","","","mv_ch5","C",05,0,1,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"Informe as horas diarias"},{""},{""})

	RestArea(aArea)

Return
