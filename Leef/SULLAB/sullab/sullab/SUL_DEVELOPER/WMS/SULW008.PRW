#include "rwmake.ch"
#include "TOPCONN.CH"
#include "Protheus.ch" 
#include "tbiconn.ch"
#INCLUDE "TOPCONN.CH"
#DEFINE ENTER Chr(10)+Chr(13)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ETQNF02()                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function ETQNF02()

Local aArea := GetArea()

// Declaração de  variáveis utilizadas no programa
SetPrvt("CPERG,CCOMBO,AITENS,VQETIQ,cCidade,nCount,VNFISCAL,VNR")
SetPrvt("cPed,cNomCli,cCodCli,cCliEnte,cSerie,cMarca,cChvNFE")
SetPrvt("VCONF,cNome,cEntrega,cNomeTra, VDTAVAL,VSAIR,_CPORTA,_SALIAS,AREGS")
SetPrvt("I,J,qQetiq","cReduz","cProgra","nLastKey","nRecCount")
Private cCadastro:= "Etiqueta de Volumes"
Private aRotina  :={}
Private aLegenda :={}
Private aCores   :={}
cPerg      := "ETQNF01"
cProgra    := "ETQNF02"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TstPerg(cPerg)
Pergunte(cPerg,.T.)

ETQNFDT2()
restArea(aArea)

RETURN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  TstPerg(cPerg)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
Static Function TstPerg(cPerg)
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

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//  ETQNFDT2()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
Static Function ETQNFDT2()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria a Estrutura do Arquivo de Trabalho                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTrab := {}
AADD(aTrab,{ "MARKA",   "C",   2, 0 })
AADD(aTrab,{ "NFISCAL", "C",   9, 0 })
AADD(aTrab,{ "SERIE",   "C",   3, 0 })
AADD(aTrab,{ "NREDUZ",  "C",  30, 0 })
AADD(aTrab,{ "CODCLI",  "C",   6, 0 })
AADD(aTrab,{ "CLIENTE", "C",  30, 0 })
AADD(aTrab,{ "TRANSPO", "C",  30, 0 })
AADD(aTrab,{ "CIDADE",  "C",  30, 0 })
AADD(aTrab,{ "UF",      "C",   2, 0 })
AADD(aTrab,{ "VOLUME",  "N",   3, 0 })
AADD(aTrab,{ "PEDIDO",  "C",  42, 0 })
AADD(aTrab,{ "CHAVENFE","C",  44, 0 })
AADD(aTrab,{ "IMPRES",  "C",   1, 0 })
cArqDBF0 := CriaTrab( aTrab, .T. )
cArqNTX0 := CriaTrab( NIL, .F. )

Use &cArqDBF0 Alias "TRB" Exclusive New
cQuery := "SELECT * "
cQuery += "FROM "+RetSqlName("SF2")+" "
cQuery += "WHERE "
cQuery += "F2_EMISSAO  = '" + str(year(mv_par01),4)+ strzero(month(mv_par01),2)+ strzero(day(mv_par01),2) + "'"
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
      cPed     := posicione("SC9",6,xfilial("SC9")+cSerie+_cDoc,"C9_PEDIDO")
      acPed    := posicione("SC9",6,xfilial("SC9")+cSerie+_cDoc,"C9_PEDIDO")
      cNome    := alltrim(posicione("SA1",1,xfilial("SA1")+sf2->f2_cliente+sf2->f2_loja,"A1_Nreduz"))
      cCodCli  := sf2->f2_cliente 
      cChvNFE  := sf2->F2_CHVNFE 
      cNomCli  := alltrim(posicione("SA1",1,xfilial("SA1")+sf2->f2_cliente+sf2->f2_loja,"A1_NOME"))
      cNomeTra := posicione("SA4",1,xfilial("SA4")+sf2->f2_transp,"A4_NREDUZ")
      cCidade  := alltrim(posicione("SA1",1,xfilial("SA1")+sf2->f2_cliente+sf2->f2_loja,"A1_MUN"))
      cUF      := posicione("SA1",1,xfilial("SA1")+sf2->f2_cliente+sf2->f2_loja,"A1_EST")
      sc9->(dbsetorder(6))
      sc9->(dbseek(xfilial("SC9")+cSerie+_cDoc))
     	Do While SC9->(!EOF()) .and. (SC9->C9_SERIENF = cSerie) .and. (SC9->C9_NFISCAL = _cDoc)
   	      if acPed <>  SC9->C9_PEDIDO
             acPed := SC9->C9_PEDIDO
             cPed := cPed + "," + SC9->C9_PEDIDO
   	      endif
          SC9->(dbSkip())
        EndDo

		DbSelectarea("TRB")
		RECLOCK( "TRB", .T. )
            TRB->MARKA   := '  '
            TRB->NFISCAL := _cDoc
            TRB->PEDIDO  := cPed
            TRB->SERIE   := cSerie
            TRB->NREDUZ  := cNome
            TRB->CODCLI  := cCodCli
            TRB->CLIENTE := cNomCli
            TRB->TRANSPO := cNomeTra
            TRB->CIDADE  := cCidade
            TRB->UF      := cUF
            TRB->VOLUME  := VQetiq
            TRB->CHAVENFE:= cChvNFE 
            TRB->IMPRES  := SF2->F2_ETQ
		MSUNLOCK()

		dbSelectArea("TRB1")
		dbSkip()
	EndDo

	dbselectarea("TRB")
	DbGoTop()
   _nRecno := Recno()

   aLegenda:= {}
   aAdd(aLegenda, {"BR_VERMELHO", "ETIQUETA NAO IMPRESSA"})
   aAdd(aLegenda, {"BR_VERDE"   , "ETIQUETA IMPRESSA"})

   aCores:={}
   aCores:={{"IMPRES==' '" ,"BR_VERMELHO" },{"IMPRES=='S'" ,"BR_VERDE" }}
   aRotina := {}
   aRotina := {{"Marca tudo." ,"U_MrkAl02", 0 , 2 },{"Imprime Etiquetas",'U_fIMPETQ02', 0 , 2 },{"Legenda"     ,'U_UETQLG02()' , 0 , 2 }}
	aCampos := {}

	AADD(aCampos,{"MARKA"     ,,"",})
	AADD(aCampos,{"NFISCAL"   ,,"N.FISCAL","@!" })
	AADD(aCampos,{"VOLUME"    ,,"qVOL.","@E 999"})
	AADD(aCampos,{"NREDUZ"    ,,"CLIENTE","@!"  })
	AADD(aCampos,{"TRANSPO"   ,,"TRANSPORTADORA" ,"@!" })

	Private bMark    := {|| uMarca02()}

   cMarca:= GetMark()

   MarkBrowse('TRB',"MARKA","MARKA",aCampos,.T.,cMarca,"U_dMrkAl02()",,,,"eval(bMark)",,,,aCores)
    
EndIf

DBSELECTAREA("TRB")
dbCloseArea() //USE

DBSELECTAREA("TRB1")
dbCloseArea() //USE

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ UETQLG02()                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function UETQLG02()

Local cTitulo := "Legenda"
Local bLegenda:= {}

aAdd(bLegenda, {"BR_VERMELHO" ,"ETIQUETA NAO IMPRESSA"})
aAdd(bLegenda, {"BR_VERDE"   ,"ETIQUETA IMPRESSA"})

BrwLegenda("Legenda do Browse",cTitulo,bLegenda)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ uMarca02()                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function uMarca02()

 //Local lDesmarc := IsMark("MARKA", cMarca, .t.)
//MsgAlert('Entrou uMarca02',' ATENCAO ')
If MARKA = cMarca
//  MsgAlert('Nao esta marcado- ira marcar com ' + ThisMark() , ' ATENCAO ')
    RECLOCK( "TRB", .F. )
       TRB->MARKA := space(2)
    MSUNLOCK("TRB")
Else
//    MsgAlert('Esta marcado com ' + MARKA + " Cmarca=" + cMarca,' ATENCAO ')
    RECLOCK( "TRB", .F. )
       TRB->MARKA := cMarca
    MSUNLOCK("TRB")
EndIf

return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MrkAl02()                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function MrkAl02()

TRB->(DbGoTop())
While TRB->(!EOF())
   uMarca02()
   TRB->(DbSkip())
End

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ dMrkAl02()                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function dMrkAl02()

TRB->(DbGoTop())
While TRB->(!EOF())
    RECLOCK( "TRB", .F. )
      TRB->MARKA := '  '
    MSUNLOCK("TRB")
    TRB->(DbSkip())
End

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ fImpEtq02()                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function fIMPETQ02()

bBloco := { |lEnd| OkProcs02() }

MsAguarde(bBloco,"Aguarde","Imprimindo Etiquetas...",.f.)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ OkProcs02()                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function OkProcs02()

Private cporta,cEnd,cModel,oQrCode,lgravou := .F.

cModel:= "GT800" // "ZEBRA"
cModel:= "GC420T" // "ZEBRA"
cPorta:= "LPT2"

MSCBPRINTER( "GC420t", cPorta,,, .F.,,,,1536,,.T., )

MSCBCHKSTATUS (.F.)

ImpETQNF02() //imprime etiqueta

MSCBCLOSEPRINTER()

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ImpEtqNF02()                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ImpEtqNF02() //imprime etiqueta 

Local cData   := DToC(ddatabase)
Local KK      := 0

dbselectarea("TRB")
dbGotop()
Do While !eof()
	IF MARKED("MARKA")
       For KK:= 1 to VOLUME
            cNFISCAL := alltrim(str(val(NFISCAL)))
            cKK      := Alltrim(STR(KK)) 
            cVolume  := Alltrim(STR(VOLUME))
            cNomRed  := NREDUZ 
            cCliente := CLIENTE
            cCodCli  := CODCLI
            cCidade  := CIDADE
            cUF      := UF
            cPedido  := PEDIDO
            cChvNFe  := CHAVENFE
            cTranspo := alltrim(TRANSPO) 

            ImpEtqVl2(cData,cNFISCAL,cKK,cVolume,cCliente,cNomRed,cCodCli,AllTrim(cCidade),cUF,AllTrim(cPedido),cChvNFe,cTranspo)

	   Next(KK)

      dbselectarea("SF2")
      sf2->(dbsetorder(1))
      sf2->(dbseek(xfilial("SF2") + TRB->NFISCAL))
	   RECLOCK( "SF2", .F. )
	      SF2->F2_ETQ := "S"
	   MSUNLOCK()

      dbselectarea("TRB")
	   RECLOCK( "TRB", .F. )
	      TRB->IMPRES := "S"
	   MSUNLOCK()
	ENDIF
	dbSkip()
EndDo

Return NIL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ImpEtqVl2()                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ImpEtqVl2(cDt,cNF,cKK,cVol,cCli,cNRed,cCdCli,cCid,cUF,cPed,cChvNFe,cTrans)

//Local cPedQrC  := Substr(cPed,1,6)
Local cCNPJ    := Alltrim(SM0->M0_CGC)
Local cNomEmp  := SubStr(Alltrim(SM0->M0_NOMECOM),1,25) 
Local aTelEmit := FisGetTel(SM0->M0_TEL)
Local cFoneEmit:= IIF(aTelEmit[2] > 0,"("+ConvType(aTelEmit[2],3)+")","")  // Código da Área
cFoneEmit += IIF(aTelEmit[3] > 0," "+ConvType(aTelEmit[3],9),"") // Código do Telefone

MSCBBEGIN(1,5)    

//       col, li, col, li,espessura // 1.5,2.5,132,76.5,4
MSCBBOX(1.5, 1.5, 132, 69, 4)  

//          Direita,Pra Baixo(aumentar a numeracao )   ,Tamanho da Etiqueta
MSCBWRITE("^FO035,145^BQN,6.2,6.4^FDQA," + cChvNFe + "^FS") //^FO040,162^BQN,3.2,4.4^FDQA, 
//        col lin col         li
MSCBLineH(85,11.5,132,4)   // 14.5
MSCBLineH(1.5,22.5,132,4)  // 25.5
MSCBLineH(1.5,54.5,132,4)  // 53.5
//MSCBLineH(1.5,69,132,4) 

//        col,lin,lin  
MSCBLineV(85,2.5,22.5,4) 
MSCBLineV(35,22.5,54.5,4)
//CBLineV(41.5,50.5,69,4)
//MSCBLineV(76.5,50.5,69,4)

MSCBSAY(4.5,3.8,'Remetente:',"N","A","017,013")            
MSCBSAY(8,8,cNomEmp,"N","B","015,013") //MSCBSAY(8,8,'Sullab Diagnósticos Ltda.',"N","B","015,013")
MSCBSAY(8,12.5,'CNPJ: '+cCNPJ,"N","B","015,013") //MSCBSAY(8,12.5,'CNPJ: 88.484.969/0001-26',"N","B","015,013")
MSCBSAY(8,17,'Telef: '+cFoneEmit,"N","B","015,013") //MSCBSAY(8,17,'Telef: (51) 3302-3433',"N","B","015,013")
MSCBSAY(87,3.8,'Data:',"N","A","017,013")          
MSCBSAY(94,7.5,cDt,"N","B","017,013")
MSCBSAY(87,14.5,'Nota:',"N","A","017,010")
MSCBSAY(95,18.3,cNF,"N","B","017,013") 

//      col,lin
MSCBSAY(37,24,'Destinatario:',"N","A","018,012")
MSCBSAY(67,24,cCdCli,"N","B","017,012")
MSCBSAY(37,29.3,AllTrim(cCli),"N","B","017,012")
MSCBSAY(37,35,'Cidade:',"N","A","018,012")
MSCBSAY(37,38.3,cCid,"N","B","017,012")
MSCBSAY(115,35,'UF:',"N","A","018,012")
MSCBSAY(115,38.3,cUF,"N","B","017,012") 
MSCBSAY(37,44,'Transportadora:',"N","A","018,012")
MSCBSAY(37,47.3,cTrans,"N","B","028,015")

//      col,lin
MSCBSAY(4.5,55.8,'Nro do Pedido:',"N","A","018,012")
MSCBSAY(4.5,60,cPed,"N","B","028,015")
MSCBSAY(117,55.8,'Volume:',"N","A","018,012")
MSCBSAY(117,60,cKK + "/" + cVol,"N","B","028,015")

//MSCBSAY(20,78,cDescCli,"N","B","028,015")

MSCBEND()

Static Function ConvType(xValor,nTam,nDec)

Local cNovo := ""
DEFAULT nDec := 0
Do Case
	Case ValType(xValor)=="N"
		If xValor <> 0
			cNovo := AllTrim(Str(xValor,nTam,nDec))	
		Else
			cNovo := "0"
		EndIf
	Case ValType(xValor)=="D"
		cNovo := FsDateConv(xValor,"YYYYMMDD")
		cNovo := SubStr(cNovo,1,4)+"-"+SubStr(cNovo,5,2)+"-"+SubStr(cNovo,7)
	Case ValType(xValor)=="C"
		If nTam==Nil
			xValor := AllTrim(xValor)
		EndIf
		DEFAULT nTam := 60
		cNovo := AllTrim(NoAcento(SubStr(xValor,1,nTam)))
EndCase

Return(cNovo)

Return
