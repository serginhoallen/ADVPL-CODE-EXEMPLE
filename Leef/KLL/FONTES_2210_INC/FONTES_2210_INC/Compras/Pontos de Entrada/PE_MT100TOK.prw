#Include "TopConn.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

//---------------PE valida a inclusão do documento------------------
//---------------Leef -01/08/2022- Douglas - CH61877----------------

User function MT100TOK

	Local lRet := .T.
	Local nX
	Local nPosOp	:= aScan( aHeader,{|x| AllTrim( x[2] ) == "D1_OP" } )
	Local nPosCf	:= aScan( aHeader,{|x| AllTrim( x[2] ) == "D1_CF" } )
	Local nPosTe	:= aScan( aHeader,{|x| AllTrim( x[2] ) == "D1_TES"} )
	If !IsInCallStack("A920TUDOK")
		for nX := 1 to len(aCols)
			If !aCols[ n, Len( aHeader ) + 1 ] .And. Empty( aCols[ n, nPosOp ] ) .And.  SubStr( AllTrim( aCols[ n, nPosCf ] ), 2, 3 ) $ "902/124" .And.  Posicione("SF4",1, xFilial("SF4")+aCols[ n, nPosTe ],"SF4->F4_ESTOQUE")=="S" .And. IsInCallStack("A103DEVOL")
				MsgAlert("Informar a ordem de produção!", "Atenção")
				lRet := .F.
			EndIf
		Next
	    If YEAR(DDEMISSAO) <> YEAR(dDataBase)
		   If !ISBLIND()
		      If MSGYESNO("O Ano da data de Emissão "+Dtoc(DDEMISSAO)+", é diferente da data base.","Confirma?")
		         MemoWrit("M:\ERP\PRODUCAO\protheus_data\Mata103log\"+AllTrim(CNFISCAL)+".TXT", "Data de emissão confirmada por "+cUserName )
				 lRet:=.T.
		      else
			     lRet:=.F.
			  Endif
		   else
			   MemoWrit("M:\ERP\PRODUCAO\protheus_data\Mata103log\"+AllTrim(CNFISCAL)+".TXT", "Processo automático, data de emissão diferente da data base." )  
           Endif
		Endif      
	Endif

Return lRet
