#Include 'Protheus.ch'


/*/{Protheus.doc} FI040ROT
   
    PE para incluir rotina no menu do contas a receber
	
	@type function
    @author TOTVS
    @since 22/08/2022
    @version 1.0
/*/
User Function FI040ROT()
Local aRotina:=ParamIxb

aAdd( aRotina, { "*Boleto"	    	     , "U_GRN00003()", 0, 7, 0, NIL })

Return aRotina 

