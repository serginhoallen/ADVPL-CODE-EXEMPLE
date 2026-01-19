#Include 'Protheus.ch'

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: ENVIAWF
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: Envia workflow de erros no EDI MSD
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato  			DATA: 07/12/2015                             
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------
//|Programador| Data   | Motivo da Alteracao                         
//+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------
//|
//+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------

User Function EnviaWF(xErro, xInconf, lErro)

	Local _xEmail := alltrim(GetMv("ML_EDIMSD"))
	Local cErro   := ""
	Local cInconf := ""
	Local oHtml	  := nil
	Local cHTML	  := ""
	
	Default lErro := .T.
	
	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		//ConOut("##Enviando WF de erro Fidelize - ENVIAWF")
	EndIf
	
	If lErro
		cHTML := "\workflow\fontes\wfinferro.htm"
	Else
		cHTML := "\workflow\fontes\wfinfacerto.htm"
	EndIf
	
	If ValType(xErro) == 'A'
	
		For _i := 1 to Len(xErro)
			If ValType(xErro[_i]) == 'D'
				cErro += UPPER(DtoC(xErro[_i])) + "; "
			ElseIf ValType(xErro[_i]) == 'N'
				cErro += UPPER(cValToChar(xErro[_i])) + "; "
			ElseIf ValType(xErro[_i]) == 'C'
				cErro += UPPER(xErro[_i]) + "; "	
			Else 
			    cErro += ""	
			EndIf	
		Next _i
		
	ElseIf ValType(xErro) == 'B'
	
		cErro := "Tipo de variavel passada para rotina de WorkFlow é inválida. Bloco de Código."	
		
	ElseIf ValType(xErro) == 'C'
	
		cErro := xErro
		
	ElseIf ValType(xErro) == 'D'
		
		cErro := DtoC(xErro)
	
	ElseIf ValType(xErro) == 'L' 
	
		If xErro
			cErro := "Verdadeiro"
		Else
			cErro := "Falso"
		EndIf
	
	ElseIf ValType(xErro) == 'N'
	
		cErro := cValToChar(xErro)

	ElseIf ValType(xErro) == 'F' 
	
		cErro := cValToChar(xErro)
	
	ElseIf ValType(xErro) == 'O' 
	
		cErro := "Tipo de variavel passada para rotina de WorkFlow é inválida. Objeto."	
	
	Else  // NIL	
		cErro := "Não foi passada informação do erro ocorrido."
	EndIf

	If ValType(xInconf) == 'A'
	
		For _i := 1 to Len(xInconf)
			If ValType(xInconf[_i]) == 'D'
				cInconf += UPPER(DtoC(xInconf[_i])) + " | "
			ElseIf ValType(xInconf[_i]) == 'N'
				cInconf += UPPER(cValToChar(xInconf[_i])) + " | "
			ElseIf ValType(xInconf[_i]) == 'C'
				cInconf += UPPER(xInconf[_i]) + " | "	
			Else
			    cInconf += ""	
			EndIf	
		Next
	
	ElseIf ValType(xInconf) == 'B'

		cInconf := "Tipo de variavel passada para rotina de WorkFlow é inválida. Bloco de Código."	
		
	ElseIf ValType(xInconf) == 'C'

		cInconf := xInconf
	
	ElseIf ValType(xInconf) == 'D'

		cInconf := DtoC(xInconf)	
	
	ElseIf ValType(xInconf) == 'L' 

		If xInconf
			cInconf := "Verdadeiro"
		Else
			cInconf := "Falso"
		EndIf
	
	ElseIf ValType(xInconf) == 'N' 

		cInconf := cValToChar(xInconf)	

	ElseIf ValType(xInconf) == 'F' 

		cInconf := cValToChar(xInconf)	
		
	ElseIf ValType(xInconf) == 'O' 
	
		cInconf := "Tipo de variavel passada para rotina de WorkFlow é inválida. Objeto."	
			
	Else  // NIL	
	
		cInconf := "Não foi passada informação do erro ocorrido."
	
	EndIf
	
	oProcess := Nil
	oProcess := TWFProcess():New( "INTEGRAMSD", "Integracao" )

	oProcess:NewTask( "Integracao", cHTML )
	oProcess:cSubject := "EDI MSD - Protheus"
	
	oProcess:oHTML:ValByName( "cerro" , cErro)
	
	AAdd( (oProcess:oHTML:ValByName( "t1.3"    )) , cInconf)		

	//oHtml:ValByName( "t1.3" , 't2'/*cInconf*/)

	oProcess:cTo := _xEmail  //Coloque aqui o destinatario do Email.
	cID := oProcess:Start("\workflow\cópia")

	oProcess:Free()
	
	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		//ConOut("##WF Fidelize enviado com sucesso- ENVIAWF")
	EndIf
Return

User Function LeLogErro(nTipo, cArq, aCampos)
	Local _nI	:= 0
	Local nCont := 0
	Local aErro := {}
	
/*   nTipo: 
1 = pega as 3 primeiras linhas + invalidos + chaves
2 = pega todo o arquivo
*/

	FT_FUSE(cArq)
	FT_FGOTOP()

	While !FT_FEOF()
		cLinha := Alltrim(FT_FReadLn())
		nCont++
		
		If nTipo == 1
		
			If nCont <= 3
				aAdd(aErro, cLinha)
			Else
  
				If "Invalido" $ cLinha .OR. "Erro" $ cLinha
					aAdd(aErro, cLinha)
				Else 
					For _nI := 1 to Len(aCampos)
						If aCampos[_nI] $ cLinha
							aAdd(aErro, cLinha)
						EndIf
					Next _nI
				EndIf
			EndIf
			
		ElseIf nTipo == 2
		
			aAdd(aErro, cLinha)
			
		ElseIf nTipo == 3
			If "Invalido" $ cLinha .OR. "Erro" $ cLinha
					aAdd(aErro, cLinha)
			EndIf
		EndIf
		FT_FSKIP()  
	EndDo

	FT_FUse()

Return aErro
