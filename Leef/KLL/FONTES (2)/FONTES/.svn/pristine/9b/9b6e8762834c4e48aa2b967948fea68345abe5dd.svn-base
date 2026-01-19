#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MA381MNU
Remove a opção de Alteração para usuários que não estão no parametro
ES_USREMPE

@type function
@author Rafael Scheibler
@since 12/01/2020
@version 1.0

/*/
User Function MA381MNU()

Local cUsrAltera := ALLTRIM(GETMV("ES_USREMPE"))
Local cUsrExclui := ALLTRIM(GETMV("ES_USREEMP"))
Local cRotAltera		 := "A381Manut" // Rotinas Bloqueadas do Menu
Local cOpcaoBl		 := "Alterar"
Local cOpcaoEx       := "Excluir"
Local cCodUsr		 := RetCodUsr ( )
Local X_ROTINA		 := 2
Local X_NOME		 := 1
Local nTam 

If !(cCodUsr $ cUsrAltera)
	// Retira do array rotinas
	nTam := LEN(aRotina)
	x:= 1
	While  x <=  nTam
		If aRotina [x][X_ROTINA]  $ cRotAltera .AND. aRotina[x][X_NOME] $ cOpcaoBl //Busca Rotinas para retirar do menu
			//Diminui o tamanho do array
			ADEL(aRotina, x)
			nTam-- 	
			ASIZE(aRotina,nTam)
			//Ao deletar a posição do array diminui a posição para manter a mesma
			//para próxima operação
			x--
		Endif
		x++
	Enddo
Endif

If !(cCodUsr $ cUsrExclui)
	// Retira do array rotinas
	nTam := LEN(aRotina)
	x:= 1
	While  x <=  nTam
		If aRotina [x][X_ROTINA]  $ cRotAltera .AND. aRotina[x][X_NOME] $ cOpcaoEx //Busca Rotinas para retirar do menu
			//Diminui o tamanho do array
			ADEL(aRotina, x)
			nTam-- 	
			ASIZE(aRotina,nTam)
			//Ao deletar a posição do array diminui a posição para manter a mesma
			//para próxima operação
			x--
		Endif
		x++
	Enddo
Endif
	
Return()
