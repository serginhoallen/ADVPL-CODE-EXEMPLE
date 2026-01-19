#include "rwmake.ch" 
#include "TOPCONN.CH"


User Function VISCONT()
//// ATUAL  - 15/08/2016 - ASSIS
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria a Estrutura do Arquivo de Trabalho                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private TRB	 := GetNextAlias() //Alias Tabela Temporária

aTrab := {}
AADD(aTrab,{ "MARKA"  ,"C",  2, 0 })
AADD(aTrab,{ "NFISCAL","C",  9, 0 })
AADD(aTrab,{ "SERIE"  ,"C",  3, 0 })
AADD(aTrab,{ "NREDUZ" ,"C", 30, 0 })
AADD(aTrab,{ "CLIENTE","C", 40, 0 })
AADD(aTrab,{ "TRANSPO","C", 40, 0 })
AADD(aTrab,{ "CIDADEU","C", 40, 0 })
AADD(aTrab,{ "VOLUME" ,"N",  3, 0 })
AADD(aTrab,{ "PEDIDO" ,"C", 35, 0 })
AADD(aTrab,{ "IMPRES" ,"C", 1, 0 })
 
//cArqDBF0 := CriaTrab( aTrab, .T. )
//cArqNTX0 := CriaTrab( NIL, .F. )
//Use &cArqDBF0 Alias "TRB" Exclusive New

//-------------------
//Criação do objeto
//-------------------
If (Select(TRB) > 0)
    oTempTRB:Delete()
EndIf
oTempTRB := FWTemporaryTable():New( TRB , aTrab )
oTempTRB:AddIndex("01", { "NFISCAL" } )	
oTempTRB:Create()


cQuery := " SELECT * FROM SF2010 "
cQuery += " WHERE "
cQuery += " F2_EMISSAO  = '" + str(year(mv_par01),4)+ strzero(month(mv_par01),2)+ strzero(day(mv_par01),2) + "'"
cQuery += " AND (F2_DOC    BETWEEN '" + mv_par02 + "' AND '" + mv_par03 + "')"
cQuery += " AND (F2_SERIE  BETWEEN '" + mv_par04 + "' AND '" + mv_par05 + "')"
cQuery += " AND (F2_TRANSP BETWEEN '" + mv_par06 + "' AND '" + mv_par07 + "')"
cQuery += " AND D_E_L_E_T_ <> '*'"                          
MemoWrit("ETQNF01.sql",cQuery)
dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TRB1", .F., .T.)
COUNT TO nRecCount
//CASO TENHA DADOS
If nRecCount == 0
	MsgStop("Não existem dados para este relatório!")
Else
	dbSelectArea("TRB1")
	dbGoTop()
	While !EOF()
        _cDOC := TRB1->F2_DOC
        cCliente:= TRB1->f2_cliente
        cSerie := TRB1->f2_serie  
        VQetiq := TRB1->f2_volume1
        sf2->(dbsetorder(1))
        sf2->(dbseek(xfilial("SF2") + _cDoc ))
        cPed := posicione("SC9",6,xfilial("SC9")+cSerie+_cDoc,"C9_PEDIDO")
        acPed := posicione("SC9",6,xfilial("SC9")+cSerie+_cDoc,"C9_PEDIDO")
        cNome         := posicione("SA1",1,xfilial("SA1")+sf2->f2_cliente+sf2->f2_loja,"A1_Nreduz")
        VCliente      := sf2->f2_cliente + " " + posicione("SA1",1,xfilial("SA1")+sf2->f2_cliente+sf2->f2_loja,"A1_NOME") 
        cNomeTra      := posicione("SA4",1,xfilial("SA4")+sf2->f2_transp,"A4_NREDUZ")
        cCidade       := alltrim(posicione("SA1",1,xfilial("SA1")+sf2->f2_cliente+sf2->f2_loja,"A1_MUN")) + "/" + posicione("SA1",1,xfilial("SA1")+sf2->f2_cliente+sf2->f2_loja,"A1_EST")
        sc9->(dbsetorder(6))
        sc9->(dbseek(xfilial("SC9")+cSerie+_cDoc))
     	While SC9->(!EOF()) .and. (SC9->C9_SERIENF = cSerie) .and. (SC9->C9_NFISCAL = _cDoc) 
   	      if acPed <>  SC9->C9_PEDIDO
             acPed := SC9->C9_PEDIDO
             cPed := cPed + "," + SC9->C9_PEDIDO
   	      endif 
          SC9->(dbSkip())
        end do
		
		DbSelectarea(TRB)
		(TRB)->(DBAppend()) //RECLOCK( "TRB", .T. )
		(TRB)->MARKA   := '  '
		(TRB)->NFISCAL := _cDoc
		(TRB)->PEDIDO  := cPed
		(TRB)->SERIE   := cSerie
		(TRB)->NREDUZ  := cNome
		(TRB)->CLIENTE := VCliente
		(TRB)->TRANSPO := cNomeTra
		(TRB)->CIDADEU := cCidade
		(TRB)->VOLUME  := VQetiq
		(TRB)->IMPRES  := SF2->F2_ETQ
		(TRB)->(DBCommit()) //MSUNLOCK()
		dbSelectArea("TRB1")
		dbSkip()
	EndDo
	
	dbselectarea(TRB)
	(TRB)->(DbGoTop())
    _nRecno := Recno()

    aLegenda:= {}
    aAdd(aLegenda, {"BR_VERMELHO" ,"ETIQUETA NAO IMPRESSA"})
    aAdd(aLegenda, {"BR_VERDE"   ,"ETIQUETA IMPRESSA"})

    aCores:={}
    aCores:={{"IMPRES==' '" ,"BR_VERMELHO" },;    
             {"IMPRES=='S'" ,"BR_VERDE" }}
    aRotina := {}
    aRotina := {{"Marca tudo." ,"U_MarkAll", 0 , 2 },; 
                {"Imprime Etiquetas",'U_fIMPETQ', 0 , 2 },;
                {"Legenda"     ,'U_UETQLG()' , 0 , 2 }}        

	aCampos := {}
	AADD(aCampos,{"MARKA"     ,,"",})
	AADD(aCampos,{"NFISCAL"   ,,"N.FISCAL","@!" })
	AADD(aCampos,{"VOLUME"    ,,"qVOL.","@E 999"})
	AADD(aCampos,{"NREDUZ"    ,,"CLIENTE","@!"  })
	AADD(aCampos,{"TRANSPO"   ,,"TRANSPORTADORA" ,"@!" })  
	Private bMark    := {|| uMarca()}
    cMarca:= GetMark()

//    MarkBrowse('TRB',"MARKA","MARKA",aCampos,.T.,cMarca,'U_dMarkAll()',,'','','eval(bMark)',{||},'',,aCores)   
// O CERTO 15/08/16 - 16:09
   
    MarkBrowse((TRB),"MARKA","MARKA",aCampos,.T.,cMarca,'U_dMarkAll()',,'','','eval(bMark)',{||},'',,aCores,,,.T.)   
             //  1  , 2    , 3       ,4      ,5  ,6     ,7           ,8 ,9,10,11          ,12,13,14,15
EndIf

DBSELECTAREA(TRB)
USE
DBSELECTAREA("TRB1")
USE

Return()
