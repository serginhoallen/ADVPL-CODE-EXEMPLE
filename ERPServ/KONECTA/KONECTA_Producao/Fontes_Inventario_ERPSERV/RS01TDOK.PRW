#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

User Function RS01TDOK()

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Programa  ³RS01tdOk ³ Autor ³ Irl Software           ³ Data ³30/10/2023³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Ponto de Entrada Admissão                                   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ Void                                                       ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³Ponto de Entrada utilizado na Rotina de Admissão CANDIDATO ³
³          ³para verificar se a matricula já esta em uso               ³
ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		    ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³            ³        ³      ³                                 		  	³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

Local cQuery 
Local cFilOld
Local lRet := .t. 
local cMatNew := M->RA_MAT

cFilAnt := aDepara[1,1]

cQuery := "SELECT RA_FILIAL,RA_MAT FROM "+RetSqlName("SRA")
cQuery += " WHERE RA_MAT = '"+cMatNew+"' "
cQuery += " AND D_E_L_E_T_ = ' ' "

cQuery := Changequery(cQuery)


If SELECT("SRANEW") > 0
   SRANEW->(DbCLoseArea())
EndIf 

TcQuery cQuery New Alias "SRANEW"

DbSelectArea("SRANEW")
While ! Eof()
   cFilOld := SRANEW->RA_FILIAL
   SRANEW->(DbSkip())   
   lRet := .f. 
ENDDO

If !lRet 
   MsgAlert(oEMtOaNSI("Esta Matricula já esta sendo utilizada na Filial : "+cFilOld ))
EndIf 

Return(lRet)
