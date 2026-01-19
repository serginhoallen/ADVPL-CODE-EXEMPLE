#Include 'Protheus.ch'
/*/{Protheus.doc} FB212FAT
Rotina de Inclusao de Dados do Tracker
@author Claudio Henrique Ferreira	
@since 16/12/2016
@version 1.0
@param aDados(Array contento dados a incluir na tabela ZA4)

/*/
User Function FB212FAT(aDados)    
   local _i
   local z4area    :=getarea()
   local filza4    :=xFilial("ZA4")
   local ZA4AMBIENT:= alltrim(GetEnvServer()) 
	//If Select( "ZA4" ) > 0
	
		FOR _i:= 1 to len(aDados)
		
			RecLock("ZA4", .T.)
			ZA4->ZA4_FILIAL := filza4
			ZA4->ZA4_PEDIDO := aDados[_i,1]
			ZA4->ZA4_ITPED  := aDados[_i,2]
			ZA4->ZA4_PRODUT := aDados[_i,3]
			ZA4->ZA4_CONTRA := aDados[_i,4]
			ZA4->ZA4_MEDICA := aDados[_i,5]
			ZA4->ZA4_ROMANE := aDados[_i,6]
			ZA4->ZA4_NOTA 	 := aDados[_i,7]
			ZA4->ZA4_SERIE  := aDados[_i,8]
			ZA4->ZA4_QUANTI := aDados[_i,9]
			ZA4->ZA4_ETAPA  := aDados[_i,10]
			ZA4->ZA4_USUARI := aDados[_i,11]
			ZA4->ZA4_DATA 	 := aDados[_i,12]
			ZA4->ZA4_HORA 	 := aDados[_i,13]
			ZA4->ZA4_AMBIEN:= ZA4AMBIENT
			ZA4->(MSUNLOCK())
		next _i
	
	//Endif
	restarea(z4area)
Return

