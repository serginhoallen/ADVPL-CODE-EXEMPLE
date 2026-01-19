#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "RWMAKE.CH"

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MT120BRW ³Autor  ³ Marlovani Batista     ³Data  ³14/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                    						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ AP10 -                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
********************************************************************
User Function MT120BRW()
********************************************************************
local nrotina:={}
aAlias	:= GetArea()   	
//local nrotina:={}
//AAdd( aRotina, { "Email Fornecedor", "U_EmailFornece()", 2, 0 } )        
for k:=1 to len(arotina)
    if arotina[k,1] = 'impRimir'
	    aadd(nrotina,{arotina[k,1],"U_MATR110('SC7', SC7->(recno()), 4)",arotina[k,3],arotina[k,4]})   
	   // alert(arotina[k,2])
	    //ALERT("Personalizado")
    else
	    aadd(nrotina,{arotina[k,1],arotina[k,2],arotina[k,3],arotina[k,4]})
	    //ALERT("Padrao")
	endif
next k
AAdd( nRotina, { "Imprim. Argos ", "U_RPedCompra()", 0, 4 } )        
AAdd( nRotina, { "Alt. Dt Entrega", "U_PCALTDE()", 0, 4 } )
AAdd( nRotina, { "Envia email", "u_AprovPdfPcEMail()", 0, 4 } )
//AAdd( nRotina, { 'Imprimir Ped', 'U_MATR110()', 0, 2 } )
arotina:=nrotina

//Varinfo('Arotina', Arotina)
//aRotina[7][2]:= "U_IMP_REL_COM()"

RestArea( aAlias )

Return(aRotina)