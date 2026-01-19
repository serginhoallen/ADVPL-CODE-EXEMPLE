#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MTA010MNU
Responsável por inserir novas opções no menu do Cadastro de Produtos (MATA010) através da variável do tipo array aRotina.

@type function
@author Rafael Scheibler
@since 24/03/2021
@version P12.1.25

@return null
/*/

User Function MTA010MNU()

Local cUsrBloq := ALLTRIM(GETMV("ES_USRBLV"))
Local cRotBloq := "A010Inclui/A010Altera" // Rotinas Bloqueadas do Menu
Local cCodUsr  := RetCodUsr ( )
Local X_ROTINA := 2
Local nTam

If cCodUsr $ cUsrBloq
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
		Endif
		x++
	Enddo
Endif

//Cria Zona de Armazenagem e Seq. Abast.
IF Findfunction("U_xCriaZNA")
	AAdd(aRotina, {"Ajuste WMS", "MsAguarde( { || U_xCriaZNA(.t.) }, 'Ajustando Zonas Armazenagem e Seq. Abastecimento', 'Aguarde...' ) ", 0, 2, 0, NIL})
ENDIF
if FindFunction("U_LFX5FAM")
	AAdd(aRotina, {"Familia Novo(B5_CODFAMA)", "U_LFX5FAM", 0, 2, 0, NIL})
endif
Return
