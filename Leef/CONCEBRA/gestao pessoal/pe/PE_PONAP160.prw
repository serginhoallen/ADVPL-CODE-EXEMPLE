#include "protheus.ch"
#include "topconn.ch"
/*

Programa    Ponap160  Autor: Diego Bueno        Data:  19/09/16   
Desc.       Ponto de entrada apos a troca de turno.                    
            Utilizado para gravar a escala especifica da Concebra.     
*/

User Function PONAP160()

	Local aArea 	:= GetArea()
	Local lPonaP160 := GetMv("MV_XPNP160",,.T.)
	Local cQry		:= ''
	Local cEscala   := ' '
	Local cFilPara  := xFilial("SRA")
	Local cMat	    := ' '
	Local cTurno    := ' '
	Local cHrsMes := cHrsSem := 0

	If lPonaP160	
	
		cQry:="SELECT TOP 1 PF_ESCALAP, PF_TURNOPA, PF_MAT FROM " + RetSQLName("SPF") + " WHERE PF_MAT = '" + AllTrim(SPF->PF_MAT) + "' AND D_E_L_E_T_ <> '*' "  
		cQry+="AND PF_DATA = ( SELECT MAX(PF_DATA) FROM " + RetSQLName("SPF") + " WHERE  PF_MAT = '" + AllTrim(SPF->PF_MAT) + "' AND D_E_L_E_T_ <> '*' ) "  
		cQry+="ORDER BY R_E_C_N_O_  "

		//MemoWrite("C:\temp\ponap160.sql",cQry)

		cQry := ChangeQuery(cQry)

		if Select("TRB") > 0
			TRB->(DbCloseArea())
		endif

		TcQuery cQry New Alias "TRB"

		if ! TRB->(EOF())
			cEscala := TRB->PF_ESCALAP
			cMat	:= TRB->PF_MAT
			cTurno  := TRB->PF_TURNOPA
		endif
		
		TRB->(DbCloseArea())

		DbSelectArea("SRA")
		SRA->(DbSetOrder(1))
		If !Empty(cEscala) 
                                                    
		
			If sr6->(dBseek(xFilial('SR6')+cTurno ))
				Do Case                             
					Case sr6->r6_xescala =='1'
						cHrsMes := 220
						cHrsSem := 44
					Case sr6->r6_xescala =='2'
						cHrsMes := 180
						cHrsSem := 180/5
					Case sr6->r6_xescala =='3'
						cHrsMes := 120
						cHrsSem := 120/5
					Case sr6->r6_xescala =='4'
						cHrsMes := 150
						cHrsSem := 150/5
				EndCase
			Endif		
			If SRA->(DbSeek(cFilPara + cMat ))

				RecLock("SRA",.F.)

				SRA->RA_XESCALA := cEscala

				If cHrsMes <> 0
					sra->ra_hrsmes := cHrsMes
				Endif
				If cHrsSem <> 0
					sra->ra_hrseman := cHrsSem
				Endif

				SRA->(MsUnlock())
			
			Else
				MsgInfo("Matricula " + cMat + " não encontrada!","Matrícula")			
			Endif
			
		Else
			MsgInfo("Escala não informada!","Escala A,B,C,D ou E")
		EndIf

	Endif

	RestArea(aArea)
Return()