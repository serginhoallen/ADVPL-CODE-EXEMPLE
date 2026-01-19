#Include 'Protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณF380CPOS  บAutor  ณ Experfite          บ Data ณ  24/01/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ P.E. para manipular as colunas do BROWSE da rotina de      บฑฑ
ฑฑบ          ณ conciliacao bancaria                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AMBIPAR                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function F380CPOS()

Local aCposPar := ParamIXB[1]
Local aCposUsr := {}
Local nI       := 0

Aadd(aCposUsr,{ "E5_OK"  		 ,, "Rec."        } )    
Aadd(aCposUsr,{ "E5_FILIAL"    ,, "Filial"      } )
Aadd(aCposUsr,{ "E5_RECPAG"    ,, "Rec/Pag"     } )
Aadd(aCposUsr,{ "E5_DATA"		 ,, "DT Movimento"} )
Aadd(aCposUsr,{ "E5_VALOR"     ,, "Vlr. Movimen.",PesqPict("SE5","E5_VALOR",19) } )
Aadd(aCposUsr,{ "E5_NUMERO"    ,, "Numero"		} )
Aadd(aCposUsr,{ "E5_BENEF"     ,, "Beneficiแrio"} )
Aadd(aCposUsr,{ "E5_HISTOR"    ,, "Hist๓rico"   } )
Aadd(aCposUsr,{ "E5_CLIFOR"    ,, "Cli/For"	   } )             
Aadd(aCposUsr,{ "E5_LOJA" 	    ,, "Loja"     	} )
Aadd(aCposUsr,{ "E5_PREFIXO"   ,, "Prefixo"	   } )
Aadd(aCposUsr,{ "E5_PARCELA"   ,, "Parcela"		} )
Aadd(aCposUsr,{ "E5_TIPO" 	    ,, "Tipo"   		} )
Aadd(aCposUsr,{ "E5_DOCUMEN"   ,, "Documento"   } )

For nI:= 1 To Len(aCposPar)
	If Ascan(aCposUsr,{ | e | e[1] == aCposPar[nI,1] }) == 0
		Aadd(aCposUsr,AClone(aCposPar[nI]))
	EndIf
Next nI

Return aCposUsr			
