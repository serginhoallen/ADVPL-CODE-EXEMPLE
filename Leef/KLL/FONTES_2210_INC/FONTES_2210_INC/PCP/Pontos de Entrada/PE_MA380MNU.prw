#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MTA380MNU
Remove a opção de Alteração para usuários que não estão no parametro
ES_USREMPE

@type function
@author Rafael Scheibler
@since 12/01/2020
@version 1.0

/*/
User Function MTA380MNU()

Local cUsrAltera := ALLTRIM(GETMV("ES_USREMPE"))
Local cUsrExclui := ALLTRIM(GETMV("ES_USREEMP"))
Local cRotAltera := "A380Altera" // Rotinas Bloqueadas do Menu
Local cRotExclui := "A380Exclui"
Local cCodUsr  		 := RetCodUsr ( )
Local X_ROTINA 		 := 2
Local nTam

If !(cCodUsr $ cUsrAltera)
	// Retira do array rotinas
	nTam := LEN(aRotina)
	x:= 1
	While  x <=  nTam
		If aRotina [x][X_ROTINA]  $ cRotAltera  // Busca Rotinas para retirar do menu  //aScan(aRotina, {|x| AllTrim( X[X_ROTINA] ) == "A240Inclui" } )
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
		If aRotina [x][X_ROTINA]  $ cRotExclui  // Busca Rotinas para retirar do menu  //aScan(aRotina, {|x| AllTrim( X[X_ROTINA] ) == "A240Inclui" } )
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
