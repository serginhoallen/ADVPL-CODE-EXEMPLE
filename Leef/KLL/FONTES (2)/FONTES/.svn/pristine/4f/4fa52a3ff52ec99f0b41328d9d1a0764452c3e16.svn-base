#include 'protheus.ch'
#include 'parmtype.ch'
#include "topconn.ch"

/*/{Protheus.doc} MTA200MNU
Inclui substituição em massa personalizada KLL
- { STR0053  , 'U_K200Subs' , 0, 6,0,nil}} 	  		//'Substituir'

@type function
@author Rafael Scheibler
@since 14/01/2020
@version P12.1.25

@return lRet
/*/

User function MTA200MNU()

Local cUsrPerm  := "000000"
Local cRotBloq	:=  "a200Subs" // Rotinas Bloqueadas do Menu
Local cCodUsr  	:=  RetCodUsr ( )
Local X_ROTINA 	:= 2
Local nTam 
Local lRem := .f.

// cCodUsr $ cUsrPerm
	// Retira do array rotinas
	nTam := LEN(aRotina)
	x:= 1
	While  x <=  nTam
		If aRotina [x][X_ROTINA]  $ cRotBloq  // Busca Rotinas para retirar do menu  //aScan(aRotina, {|x| AllTrim( X[X_ROTINA] ) == "A240Inclui" } )
			//Diminui o tamanho do array
			ADEL(aRotina, x)
			nTam-- 	
			ASIZE(aRotina,nTam)
			//Ao deletar a posição do array diminui a posição para manter a mesma
			//para próxima operação
			x--
            lRem := .t.
		Endif
		x++
	Enddo
//Endif

If lRem
    aaDD(aRotina,{ "Subst. em Massa"  , 'U_K200Subs' , 0, 6,0 ,.F.})
endif

Return
