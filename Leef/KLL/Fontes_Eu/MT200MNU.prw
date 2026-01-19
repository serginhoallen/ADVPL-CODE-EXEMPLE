User function MTA200MNU()

Local cUsrPerm  := "000000"
Local cRotBloq	:=  "a200Subs" // Rotinas Bloqueadas do Menu
Local cCodUsr  	:=  RetCodUsr ( )
Local X_ROTINA 	:= 2
Local nTam 
Local lRem := .f.

	nTam := LEN(aRotina)
	x:= 1
	While  x <=  nTam
		If aRotina [x][X_ROTINA]  $ cRotBloq  // Busca Rotinas para retirar do menu  //aScan(aRotina, {|x| AllTrim( X[X_ROTINA] ) == "A240Inclui" } )
			//Diminui o tamanho do array
			ADEL(aRotina, x)
			nTam-- 	
			ASIZE(aRotina,nTam)
			x--
            lRem := .t.
		Endif
		x++
	Enddo
//Endif

If lRem
    aaDD(aRotina,{ "Subst. em Massa"  , 'U_KATA200' , 0, 6,0 ,.F.})
endif

Return
