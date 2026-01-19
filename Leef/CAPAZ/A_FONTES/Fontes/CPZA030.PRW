#include 'rwmake.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³CPZA030    ºAutor  ³TOTVS				 º Data ³  17/05/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Codificacao Estruturada de Prospects                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 11                                                      º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CPZA030()

Local cAlias	:= GetArea()
Local cCgc		:= M->US_CGC
Local lCGCBase	:= .f.
Local cCod		:= M->US_COD
Local cLoja		:= M->US_LOJA
Local nCont

// cliente ja cadastrado nao pode ter a loja alterada...
If !Inclui
	
	Return( cCgc )
EndIf

// se informado cnpj (pessoa juridica)...
If Len( AllTrim( cCgc ) ) == 14
	
	M->US_PESSOA:= 'J'
	
	SUS->( dbSetOrder( 4 ) )
	
	// verifico se existe cgc base para utilizar mesmo codigo...
	If SUS->( dbSeek( xFilial( 'SUS' ) + SubStr( cCgc, 1, 8 ), .f. ) )
		
		lCGCBase	:= .t.
		
		M->US_NOME		:= SUS->US_NOME
		M->US_NREDUZ	:= SUS->US_NREDUZ
		M->US_HPAGE		:= SUS->US_HPAGE
		M->US_NATUREZ	:= SUS->US_NATUREZ
		M->US_COND		:= SUS->US_COND
		M->US_CONTA		:= SUS->US_CONTA
		
		cCod	:= SUS->US_COD
	Else
		// caso contrario defino novo codigo, se ainda nao solicitou...
		If !__lSX8 .or. Empty( cCod ) //M->US_COD )
			
			cCod	:= GetSxEnum( 'SUS' )
		EndIf
	EndIf
	
	// definicao da loja...
	cLoja	:= '0000'
	
	For nCont := 1 to Val( Substr( cCgc, 9, 4 ) )
		
		cLoja	:= Soma1( cLoja )
		
	Next nCont
	
	// verifica se realmente nao existe o codigo + loja...
	SUS->( dbSetOrder( 1 ) )
	
	While SUS->( dbSeek( xFilial( 'SUS' ) + cCod + cLoja, .f. ) )
		
		If lCGCBase
			
			// se existe cgc base, mudo apenas a loja (este fornecedor ficara com a loja incorreta)...
			cLoja	:= Soma1( cLoja )
		Else
			
			// caso contrario, devo definir um codigo que nao exista...
			While SUS->( dbSeek( xFilial( 'SUS' ) + cCod, .f. ) )
				If !__lSX8 .or. Empty( cCod ) //M->US_COD )
					cCod	:= Soma1( cCod )
				endIf
			End
		EndIf
	End
Else

	If !Empty(Alltrim(cCgc))
	   M->US_PESSOA := "F"
	EndIf
	
	SUS->( dbSetOrder( 4 ) )
	
	// verifico se existe CPF base para utilizar mesmo codigo...
	If SUS->( dbSeek( xFilial( 'SUS' ) + cCgc, .f. ) ) .and. !Empty(Alltrim(cCgc))

		cCod    := SUS->US_COD
		cLoja   := '0000' //'00'
	    
	    SUS->( dbSetOrder( 1 ) )			
       //TARASCONI - 02.07.2008 - PODE EXISTIR O MESMO CPF MUDANDO APENAS A INSCR ESTADUAL
		While SUS->( dbSeek( xFilial( 'SUS' ) + cCod + cLoja, .f. ) )
			// se existe cgc base, mudo apenas a loja (este fornecedor ficara com a loja incorreta)...
			cLoja	:= Soma1( cLoja )
        End

	Else
	   
		cLoja   := '0000'	
		// caso contrario defino novo codigo, se ainda nao solicitou...
		If !__lSX8 .or. Empty( cCod ) //M->US_COD )
			
			cCod    := GetSxEnum( 'SUS' )
		EndIf
	
	EndIf
	
	// verifica a existencia do cnpj...
	If Empty( cCgc )
		
		M->US_TIPO	:= 'X'
		cLoja   := '0000'		// modulo easy import control exige loja 01...        
		If !__lSX8 .or. Empty( cCod ) //M->US_COD )
			cCod    := GetSxEnum( 'SUS' )
		endif
		
	//Else

	//	cLoja   := '01' //'00'
	EndIf

EndIf

M->US_LOJA    := cLoja
M->US_COD     := cCod

RestArea( cAlias )

Return( cCGC )