#include "rwmake.ch"
#include "protheus.ch"
#include "totvs.ch"

User Function ML_ZZY()

Private cZIPOT  := ""

AxCadastro("ZZY","Tipos de Atendimento.")

Return

User Function VEREXIST()                                                                             
		
	_aArea  := GetArea ()
	DbSelectArea("ZZY")
	DbSetOrder(1)
	If DbSeek(xFilial("ZZY")+M->ZZY_CODCLI)
	  msgalert("Já existe registro(s) para esse Cliente!")
	EndIf

/*	cTmpAlias5 := GetNextAlias()
	_sQuery := ""
	_sQuery := " SELECT ZZY.ZZY_1SEM, ZZY.ZZY_2SEM, ZZY.ZZY_3SEM, ZZY.ZZY_4SEM "
	_sQuery += "   FROM "+RetSqlName("ZZY")+" ZZY"
	_sQuery += "  WHERE ZZY.ZZY_FILIAL     = '"+xfilial("ZZY")+"' "
	_sQuery += "    AND ZZY.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZZY.ZZY_CODCLI = '" + M->ZZY_CODCLI + "' "
		
	DbUseArea( .T., "TOPCONN", TCGENQRY(,,_sQuery), cTmpAlias5, .F., .T.)

	dbgotop()
	
	If !(cTmpAlias5)->(Eof())
		msgalert("Já existe registro(s) para esse Cliente!")
	Endif 
*/	
	Restarea(_aArea)
	
Return M->ZZY_CODCLI


User Function ZZY_CALC(_Tipo)

	DbSelectArea("DA7")
	DbSetOrder(2)
	If DbSeek(xFilial("DA7")+M->ZZY_CODCLI+M->ZZY_LOJA)
		
		//If ALLTRIM(M->ZZY_TELEF) = '' .AND. ALLTRIM(M->ZZY_TELEF) = ''
		//M->ZZY_1SEM := ''
		//M->ZZY_2SEM := ''
		//M->ZZY_3SEM := ''
		//M->ZZY_4SEM := ''
		//EndIf 
		
		While !Eof() .and. M->ZZY_CODCLI+M->ZZY_LOJA == DA7->DA7_CLIENT+DA7->DA7_LOJA
			
			_DiaSem := RIGHT(ALLTRIM(DA7->DA7_PERCUR),1)
			
			If _Tipo = '1'
				If M->ZZY_TELEF  = '1' //Telefone
					If _DiaSem >= '5'
						M->ZZY_2SEM := 'T'
					Else
						M->ZZY_1SEM := 'T'
					EndIf
				ElseIf  M->ZZY_TELEF = '2' //Presencial
					If _DiaSem >= '5'
						M->ZZY_4SEM := 'T'
					Else
						M->ZZY_3SEM := 'T'
					EndIf		    
				Endif
				
				If EMPTY(M->ZZY_PRESEN) .AND. !EMPTY(M->ZZY_TELEF)
					If M->ZZY_TELEF  = '1'
						M->ZZY_PRESEN = '2'
					Else
						M->ZZY_PRESEN = '1'
					Endif
					If M->ZZY_PRESEN = '1' //Telefone
						If _DiaSem >= '5'
							M->ZZY_2SEM := 'P'
						Else
							M->ZZY_1SEM := 'P'
						EndIf
					ElseIf  M->ZZY_PRESEN = '2' //Presencial
						If _DiaSem >= '5'
							M->ZZY_4SEM := 'P'
						Else
							M->ZZY_3SEM := 'P'
						EndIf		    
					Endif
				Endif
				
			Endif	
			
			If _Tipo = '2'
				If M->ZZY_PRESEN = '1' //Telefone
					If _DiaSem >= '5'
						M->ZZY_2SEM := 'P'
					Else
						M->ZZY_1SEM := 'P'
					EndIf
				ElseIf  M->ZZY_PRESEN = '2' //Presencial
					If _DiaSem >= '5'
						M->ZZY_4SEM := 'P'
					Else
						M->ZZY_3SEM := 'P'
					EndIf		    
				Endif
				
				
				If EMPTY(M->ZZY_TELEF) .AND. !EMPTY(M->ZZY_PRESEN)
					If M->ZZY_PRESEN  = '1'
						M->ZZY_TELEF = '2'
					Else
						M->ZZY_TELEF = '1'
					Endif

					If M->ZZY_TELEF  = '1' //Telefone
						If _DiaSem >= '5'
							M->ZZY_2SEM := 'T'
						Else
							M->ZZY_1SEM := 'T'
						EndIf
					ElseIf  M->ZZY_TELEF = '2' //Presencial
						If _DiaSem >= '5'
							M->ZZY_4SEM := 'T'
						Else
							M->ZZY_3SEM := 'T'
						EndIf		    
					Endif
					
				Endif
				
			Endif
			
			DA7->(DbSkip())
		Enddo
	Else
		MsgAlert("Cliente não escontrado no cadastro de Pontos por Setor.","Verificar!")
	EndIf

If _Tipo = '1'
  return M->ZZY_TELEF
ElseIf _Tipo = '2'
  return M->ZZY_PRESEN
Else
  return
Endif  
 


