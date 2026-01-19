#include "rwmake.ch"
#include "tbiconn.ch"
#include "topconn.ch"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³VED065    ³ Autor ³ Marcos R. Bechtold    ³ Data ³01.10.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina para gravar nota fiscal de entrada na Filial levando  ³±±
±±³          ³os dados gerados da nota fiscal de saida                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Integra matriz e filial                                      ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function VED065(_cNumNF, _cNumSerie)

Local aCabec := {}
Local aItens := {}
Local aLinha := {}
Local nX     := 0
Local nY     := 0
Local cDoc   := ""
Local lOk    := .T.

PRIVATE lMsErroAuto := .F.
Private lMsHelpAuto	:= .T.

dbSelectArea ("SF2")
dbSetOrder(1)
dbGoTop()
dbSeek(xFilial("SF2")+_cNumNF+_cNumSerie,.f.)   

_cDoc := _cNumNF

aCabec := {}
aItens := {} 
aPedido:= {}

aadd(aCabec,{"F1_DOC"    	,_cDoc})
aadd(aCabec,{"F1_SERIE"  	,SF2->F2_SERIE})
aadd(aCabec,{"F1_FORNECE"	,"R00013"})
aadd(aCabec,{"F1_LOJA"   	,"01"})
aadd(aCabec,{"F1_COND"		,SF2->F2_COND})
aadd(aCabec,{"F1_EMISSAO"	,SF2->F2_EMISSAO})
aadd(aCabec,{"F1_FRETE"		,0,NIL})
aadd(aCabec,{"F1_DESPESA"	,0}) //despesa - teste
aadd(aCabec,{"F1_VALMERC"	,SF2->F2_VALMERC,NIL})
aadd(aCabec,{"F1_VALBRUT"	,SF2->F2_VALBRUT,NIL})
aadd(aCabec,{"F1_TIPO"   	,"N"})
aadd(aCabec,{"F1_DESCONT"	,0,NIL})
aadd(aCabec,{"F1_FORMUL" 	," "})
aadd(aCabec,{"F1_ESPECIE"	,"NFE"})
aadd(aCabec,{"F1_SEGURO"	,0,NIL})

// LER ITENS DA NFS
DbSelectArea ("SD2")
DbSetOrder(3)               // filias+doc+serie     ITENS NF
DbSelectArea ("SD2") //Itens de venda da NF
DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE)
_nCont	:= 1  

While !Eof() .and. SD2->D2_DOC == SF2->F2_DOC
 	
	DbSelectArea ("SC6")  //Itens dos pedidos de venda
	DbSetOrder(1)
	DbSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV)
           
	aLinha := {}
	aadd(aLinha,{"D1_ITEM"		,STRZERO(_nCont,4)	,Nil})
	aadd(aLinha,{"D1_COD"  		,SD2->D2_COD	,Nil})
	aadd(aLinha,{"D1_QUANT"		,ROUND(SD2->D2_QUANT,2)	,Nil})
	aadd(aLinha,{"D1_VUNIT"		,ROUND(SD2->D2_PRCVEN,2),Nil})
	aadd(aLinha,{"D1_TOTAL"		,SD2->D2_TOTAL	,Nil})
	aadd(aLinha,{"D1_TES"		,"150"			,Nil})
	aadd(aLinha,{"D1_CLVL"		,"02"			,Nil})   // linha adicionada por Adriano	em 16/08/06 para gravar CLVL
	aadd(aLinha,{"D1_VALFRE"	,0				,NIL})
	aadd(aLinha,{"D1_SEGURO"	,0				,NIL})
	aadd(aLinha,{"D1_DESPESA"	,0				,NIL})  
	aadd(aLinha,{"D1_PICM"	    ,12			,NIL})   //linha adicionada por Adriano em 29/10/05 em função de NFs que gravavam sem PICM
	aadd(aLinha,{"D1_PEDIDO"    ,SC6->C6_PEDCLI,NIL})   //linha adicionada por Adriano em 29/10/05 em função de NFs que gravavam sem PICM
	aadd(aLinha,{"D1_ITEMPC"	 ,SUBS(SC6->C6_NUMSERI,1,4),NIL})   //linha adicionada por Adriano em 29/10/05 em função de NFs que gravavam sem PICM
	//if !Empty(SC6->C6_PEDCLI)
	//	aadd(aPedido,{SUBS(SC6->C6_NUMSERI,1,4),STRZERO(_nCont,4) })		
    //endif	   	
	aadd(aLinha,{"AUTDELETA" 	,"N"			,Nil}) // Incluir sempre no último elemento do array de cada item
	aadd(aItens,aLinha)          
	
	_nCont++
	
	DbSelectArea ("SD2")
	DbSkip()
	Loop

EndDO 

_cFilAnt := cFilAnt
cFilAnt := '02'

MATA140(aCabec,aItens)                             


cFilAnt := _cFilAnt

If lMsErroAuto
	MostraErro()
	DisarmTransaction()
	Break 
else
	MsgBox("Nota numero "+_cNumNF+" serie " +_cNumSerie+" gravada com sucesso !!")
Endif   



/*MSExecAuto({|x,y,z| mata140(x,y,z)},aCabec,aItens,3) 	

If lMsErroAuto
		DisarmTransaction()
		break
EndIf

End Transaction 

If lMsErroAuto
	Mostraerro() 
	Return .f.
EndIf  
MsgBox("Nota numero "+_cNumNF+" serie " +_cNumSerie+" gravada com sucesso !!") */


//Atualiza numero do pedido e item do pedido de compra na nota de entrada
/*For i:=1 to len(aPedido)
	cQry := ""
	cQry += "UPDATE SD1010 "
	cQry += "SET D1_PEDIDO = '"+SC6->C6_PEDCLI+"', D1_ITEMPC = '"+aPedido[i,1]+"' "
	cQry += "WHERE D_E_L_E_T_ = ' ' AND D1_FILIAL = '02' "
	cQry += "AND D1_DOC = '"+_cNumNF+"' AND D1_SERIE = '"+_cNumSerie+"' AND D1_ITEM = '"+aPedido[i,2]+"' "
	TCSQLEXEC(cQry) 	
Next i*/


Return