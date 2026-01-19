#include "rwmake.ch" 
#include "TOPCONN.CH"

User Function ETQNF01()
Local aArea := GetArea()

/*
	Fonte antes com nome "teste_etiqueta", foi localizado devido ao nao
	funcionamento do fonte disponivel no projeto.
	Fonte foi testado e aprovado pelo setor do Roger.
	Mauro - Solutio. 10/07/2018.
*/

// Declaração de  variáveis utilizadas no programa
SetPrvt("CPERG,CCOMBO,AITENS,VQETIQ,cCidade,nCount,VNFISCAL,VNR")
SetPrvt("cPed,VCLIENTE,cCliEnte,cSerie,cMarca")
SetPrvt("VCONF,cNome,cEntrega,cNomeTra, VDTAVAL,VSAIR,_CPORTA,_SALIAS,AREGS")
SetPrvt("I,J,qQetiq","cReduz","cProgra","nLastKey","nRecCount") 
Private cCadastro:= "Etiqueta de Volumes"
Private aRotina  :={} 
Private aLegenda :={}
Private aCores   :={}
cPerg      := "ETQNF01"
cProgra    := "ETQNF01"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    TstPerg(cPerg)
    Pergunte(cPerg,.T.)
    ETQNFDT1()
restArea(aArea)    
RETURN
 
 
Static Function TstPerg(cPerg)
/*
Local w_i := 1
Local w_j := 1
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg   := PADR(cPerg,10)
aRegs   :={}
aAdd(aRegs,{cPerg,"01","Data               ?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Da NF              ?","","","mv_ch2","C",09,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SF2","","",""})
aAdd(aRegs,{cPerg,"03","Até a NF           ?","","","mv_ch3","C",09,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SF2","","",""})
aAdd(aRegs,{cPerg,"04","Da Serie           ?","","","mv_ch4","C",03,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"05","Até a Serie        ?","","","mv_ch5","C",03,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"06","De Transportadora  ?","","","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA4","","",""})
aAdd(aRegs,{cPerg,"07","Até Transportadora ?","","","mv_ch7","C",06,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SA4","","",""})
For w_i := 1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[w_i,2])
		RecLock("SX1",.T.)
		For w_j:=1 to FCount()
			If w_j <= Len(aRegs[w_i])
				FieldPut(w_j,aRegs[w_i,w_j])
			Endif
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(_sAlias)
*/
Return


Static Function ETQNFDT1()
//// ATUAL  - 15/08/2016 - ASSIS
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria a Estrutura do Arquivo de Trabalho                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private TRB := GetNextAlias() //Alias Tabela Temporária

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
	oTRB:Delete()
EndIf
oTRB := FWTemporaryTable():New( TRB, aTrab )
oTRB:AddIndex("01", { "NFISCAL" } )	
oTRB:Create()	


cQuery := " SELECT * FROM "+ RETSQLNAME("SF2") +" SF2 "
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

// A Fazer um filtro no SQL -
//               {"Filtro",

	aCampos := {}
	AADD(aCampos,{"MARKA"     ,,"",})
	AADD(aCampos,{"NFISCAL"   ,,"N.FISCAL","@!" })
	AADD(aCampos,{"VOLUME"    ,,"qVOL.","@E 999"})
	AADD(aCampos,{"NREDUZ"    ,,"CLIENTE","@!"  })
	AADD(aCampos,{"TRANSPO"   ,,"TRANSPORTADORA" ,"@!" })  
	Private bMark    := {|| uMarca()}
    cMarca:= GetMark()

//    MarkBrow('TRB1','MARKA','MARKA',aCampos,.T.,'cMarca','U_dMarkAll()',,'','','eval(bMark)',{||},'',,aCores,,)
// CODIGO 
    
    
    MarkBrowse(TRB,"MARKA","MARKA",aCampos,.T.,cMarca,"U_dMarkAll()",,,,"eval(bMark)",,,,aCores)   
             //  1  , 2    , 3       ,4      ,5  ,6     ,7,8,9,10,11,12,13,14,15
EndIf
DBSELECTAREA(TRB)
USE
DBSELECTAREA("TRB1")
USE
Return

User Function UETQLG()
      Local cTitulo := "Legenda"
      Local bLegenda:= {}
      aAdd(bLegenda, {"BR_VERMELHO" ,"ETIQUETA NAO IMPRESSA"})
      aAdd(bLegenda, {"BR_VERDE"   ,"ETIQUETA IMPRESSA"})
      BrwLegenda("Legenda do Browse",cTitulo,bLegenda)
Return

Static Function uMarca()
//Local lDesmarc := IsMark("MARKA", cMarca, .t.)
//MsgAlert('Entrou uMarca ',' ATENCAO ')
 If MARKA = cMarca
//  MsgAlert('Nao esta marcado- ira marcar com ' + ThisMark() , ' ATENCAO ')
    RECLOCK( (TRB), .F. )
    (TRB)->MARKA := space(2)
    (TRB)->(MSUNLOCK())
 Else
//    MsgAlert('Esta marcado com ' + MARKA + " Cmarca=" + cMarca,' ATENCAO ')
    RECLOCK( (TRB), .F. )
    (TRB)->MARKA := cMarca
    (TRB)->(MSUNLOCK())
 EndIf
return

User Function MarkAll()
 (TRB)->(DbGoTop())
 While (TRB)->(!EOF())
    uMarca()
    (TRB)->(DbSkip())
 End
 Return
User Function dMarkAll()
 (TRB)->(DbGoTop())
 While (TRB)->(!EOF())
     RECLOCK( (TRB), .F. )
    (TRB)->MARKA := '  '
    (TRB)->(MSUNLOCK())
    (TRB)->(DbSkip())
 End
 Return



User Function fIMPETQ()
bBloco := { |lEnd| OkProcs2() }
MsAguarde(bBloco,"Aguarde","Imprimindo Etiquetas...",.f.)
Return

 
Static Function OkProcs2()
Local kk := 1
dbselectarea(TRB)
(TRB)->(dbGotop())
MSCBPRINTER("S4M","LPT1",,,.F.,,,,,,.T.)
Do While !eof()
	IF MARKED("MARKA")
       For KK:= 1 to VOLUME
        @ prow()+2,1 psay CHR(14)+"NF:" + alltrim(str(val(NFISCAL))) + "    Vol: "+Alltrim(STR(KK))+"/" +Alltrim(STR(VOLUME)) + chr(18)
        @ prow()+2,1 psay chr(18)+""
        @ prow()+1,1 psay ""
        @ prow()+1,1 psay CHR(27)+CHR(116)+CHR(1)+"DESTINATRIO :"
        @ prow()+1,1 psay chr(27)+chr(71)+alltrim(CLIENTE)+chr(27)+chr(72)  
        @ prow()+1,1 psay ""
        @ prow()+1,1 psay "CIDADE/UF :"
        @ prow()+1,1 psay chr(27)+chr(71)+alltrim(CIDADEU)+chr(27)+chr(72)
        @ PROW()+1,1 psay "PEDIDO(S): "+PEDIDO +chr(18)
        @ prow()+1,1 psay ""
        @ prow()+1,1 psay ""
        @ prow()+1,1 psay chr(14)+space(23-len(alltrim(TRANSPO)))+alltrim(TRANSPO)+chr(18)
        @ prow()+1,1 psay ""
        @ prow()+1,1 psay ""
        @ prow()+1,1 psay CHR(15)+space(18)+"Sullab Diagnosticos Ltda - 88.484.969/0001-26 - (51) 3302-3433"+chr(18)
        @ prow()+1,1 psay ""
        @ prow(),pcol() psay CHR(27)+CHR(116)+CHR(1)
	   Next(KK)
       dbselectarea("SF2")
       sf2->(dbsetorder(1))
       sf2->(dbseek(xfilial("SF2") + (TRB)->NFISCAL))
	   RECLOCK( "SF2", .F. )
	   SF2->F2_ETQ := "S"
	   MSUNLOCK()
       dbselectarea(TRB)
	   RECLOCK( (TRB), .F. )
	   (TRB)->IMPRES := "S"
	   (TRB)->(MSUNLOCK())
	ENDIF
	(TRB)->(dbSkip())
EndDo
MSCBCLOSEPRINTER()
Return NIL


//////  TESTE ASSIS 15/08/2016

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³VK904Slp  ³ Autor ³   Marcelo Brigagao    ³ Data ³ 11/11/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Seleciona pedido para controle de projetos                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VK904Slp()
Local cFilSC6   := ""
Local aIndexSC6 := {}
Local aCpos     := {}
Local aBkRotina := Aclone(aRotina)
Local cTitBrow  := OemToAnsi("Controle de Projeto")

Private aRotina := {{"Processa","U_VK904CPR", 0,4}}
Private oMark



cQuery := " SELECT * FROM "+ RETSQLNAME("SF2") +" SF2 "
cQuery += " WHERE "
cQuery += " F2_EMISSAO  = '" + str(year(mv_par01),4)+ strzero(month(mv_par01),2)+ strzero(day(mv_par01),2) + "'"
cQuery += " AND (F2_DOC    BETWEEN '" + mv_par02 + "' AND '" + mv_par03 + "')"
cQuery += " AND (F2_SERIE  BETWEEN '" + mv_par04 + "' AND '" + mv_par05 + "')"
cQuery += " AND (F2_TRANSP BETWEEN '" + mv_par06 + "' AND '" + mv_par07 + "')"
cQuery += " AND D_E_L_E_T_ <> '*'"                          
MemoWrit("ETQNF01.sql",cQuery)
dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TRB1", .F., .T.)



cQuery := " SELECT * FROM "+ RETSQLNAME("SF2") +" SF2 "
cQuery += " WHERE "

cQuery += " F2_EMISSAO  = '" + str(year(mv_par01),4)+ strzero(month(mv_par01),2)+ strzero(day(mv_par01),2) + "'"
cQuery += " AND (F2_DOC    BETWEEN '" + mv_par02 + "' AND '" + mv_par03 + "')"
cQuery += " AND (F2_SERIE  BETWEEN '" + mv_par04 + "' AND '" + mv_par05 + "')"
cQuery += " AND (F2_TRANSP BETWEEN '" + mv_par06 + "' AND '" + mv_par07 + "')"
cQuery += " AND D_E_L_E_T_ <> '*'"                          



cFilSC6 += "C6_NUM>='"+_cPedIni+"' .And. C6_NUM<='"+_cPedFim+"' .And. "
If _lEnvia
	cFilSC6 += "C6_FILIAL='"+cSC6Filial+"' .And. Empty(C6_XDTENV) .And. ( Empty(C6_BLQ) .Or. C6_BLQ = 'N' )" 
Else
	cFilSC6 += "C6_FILIAL='"+cSC6Filial+"' .And. Empty(C6_XDTRET) .And. !Empty(C6_XDTENV) .And. ( Empty(C6_BLQ) .Or. C6_BLQ = 'N' )"
EndIf

dbSelectArea("SC6")
dbSetOrder(1)

aCpos := {}
aAdd(aCpos,{"C6_XDTENV"		,,"Dt.Env.Projeto"	,PesqPict("SC6","C6_XDTENV")})
aAdd(aCpos,{"C6_XDTRET"		,,"Dt.Ret.Projeto"	,PesqPict("SC6","C6_XDTRET")})
aAdd(aCpos,{"C6_XPROG"		,,"Prog.Produção"	,PesqPict("SC6","C6_XPROG")})
aAdd(aCpos,{"C6_NUM"		,,"Nr.Pedido"		,PesqPict("SC6","C6_NUM")})
aAdd(aCpos,{"C6_ITEM"		,,"It.Pedido"		,PesqPict("SC6","C6_ITEM")})
aAdd(aCpos,{"C6_PRODUTO"	,,"Produto"			,PesqPict("SC6","C6_PRODUTO")})
aAdd(aCpos,{"C6_DESCRI"		,,"Descrição"		,PesqPict("SC6","C6_DESCRI")})
aAdd(aCpos,{"C6_QTDVEN"		,,"Qtd.Vendida"		,PesqPict("SC6","C6_QTDVEN")})
aAdd(aCpos,{"C6_OPC"		,,"Opcionais"		,PesqPict("SC6","C6_OPC")})
aAdd(aCpos,{"C6_MEDIDA"		,,"Med./Formação"	,PesqPict("SC6","C6_MEDIDA")})
aAdd(aCpos,{"C6_ENTREG"		,,"Entrega	"		,PesqPict("SC6","C6_ENTREG")})
aAdd(aCpos,{"C6_NUMOP"		,,"Nr. OP"			,PesqPict("SC6","C6_NUMOP")	})
aAdd(aCpos,{"C6_ITEMOP"		,,"Item OP"			,PesqPict("SC6","C6_ITEMOP")})
aAdd(aCpos,{"C6_QTDENT"		,,"Qtd.Entregue"	,PesqPict("SC6","C6_QTDENT")})
aAdd(aCpos,{"C6_CLI"		,,"Cod.Cliente"		,PesqPict("SC6","C6_CLI")})
aAdd(aCpos,{"C6_NOTA"		,,"Nr.N Fiscal"		,PesqPict("SC6","C6_NOTA")})
aAdd(aCpos,{"C6_SERIE"		,,"Serie NF"		,PesqPict("SC6","C6_SERIE")})
aAdd(aCpos,{"C6_DATFAT"		,,"Data NF"			,PesqPict("SC6","C6_DATFAT")})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Construcao do MarkBrowse                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMark:= FWMarkBrowse():NEW()   // Cria o objeto oMark - MarkBrowse
oMark:SetAlias("SC6")          // Define a tabela do MarkBrowse
oMark:SetDescription(cTitBrow) // Define o titulo do MarkBrowse
oMark:SetFieldMark("C6_OK")    // Define o campo utilizado para a marcacao
oMark:SetFilterDefault(cFilSC6)// Define o filtro a ser aplicado no MarkBrowse
oMark:SetFields(aCpos)         // Define os campos a serem mostrados no MarkBrowse
oMark:SetSemaphore(.F.)        // Define se utiliza marcacao exclusiva 
oMark:DisableDetails()         // Desabilita a exibicao dos detalhes do Browse
oMark:Activate() // Ativa o MarkBrowse

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura condicao original                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC6")
RetIndex("SC6")
dbClearFilter()

aRotina := ACLONE(aBkRotina)

Return()




///////// ANTIGO FONTE 
User Function ETQNFDTL()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria a Estrutura do Arquivo de Trabalho                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL aTrab := {}
aTrab := {}
AADD(aTrab,{ "MARKA"   ,"C", 02, 0 })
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
//Use &cArqDBF0 Alias (TRB) Exclusive New

//-------------------
//Criação do objeto
//-------------------
If (Select(TRB) > 0)
	oTRB:Delete()
EndIf
TRB  := GetNextAlias() //Alias Tabela Temporária
oTRB := FWTemporaryTable():New( TRB, aTrab )
oTRB:AddIndex("01", { "NFISCAL" } )	
oTRB:Create()


cQuery := " SELECT * FROM "+ RETSQLNAME("SF2") +" SF2 "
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
    DBSELECTAREA(TRB)
    USE
    DBSELECTAREA("TRB1")
    USE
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
        cNomeTra      := posicione("SA4",1,xfilial("SA4")+sf2->f2_transp,"A4_NOME")
        cCidade       := posicione("SA1",1,xfilial("SA1")+sf2->f2_cliente+sf2->f2_loja,"A1_MUN") + "/" + posicione("SA1",1,xfilial("SA1")+sf2->f2_cliente+sf2->f2_loja,"A1_EST")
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
		(TRB)->(DBAppend()) //RECLOCK( TRB, .T. )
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
	
	aCampos := {}
	AADD(aCampos,{"MARKA"     ,"Imp?" })
	AADD(aCampos,{"NFISCAL"   ,"N.FISCAL" })
	AADD(aCampos,{"IMPRES"    ,"Etq" })
	AADD(aCampos,{"VOLUME"    ,"VOL."})
	AADD(aCampos,{"NREDUZ"    ,"CLIENTE"  })
	AADD(aCampos,{"TRANSPO"   ,"TRANSPO"  })

	@ 100,1 TO 500,640 DIALOG oDlg2 TITLE "Selecao de Registros"
	@ 10,7 TO 170,320 BROWSE TRB FIELDS aCampos MARK "MARKA"
	@ 180,80 BUTTON "_Ok"       SIZE 40,15 ACTION fcontETQ()
	@ 180,160 BUTTON "_Cancela" SIZE 40,15 ACTION fSaiETQ()
	ACTIVATE DIALOG oDlg2 CENTERED
EndIf
Return

Static Function fcontETQ()
bBloco := { |lEnd| OkProcs2() }
MsAguarde(bBloco,"Aguarde","Gerando Arquivo...",.f.)
Close(oDlg2)
DBSELECTAREA(TRB)
USE
DBSELECTAREA("TRB1")
USE
Return


Static Function fSaiETQ()
Close(oDlg2)
DBSELECTAREA(TRB)
USE
DBSELECTAREA("TRB1")
USE
Return

