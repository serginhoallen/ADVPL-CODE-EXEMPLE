#include "rwmake.ch"
#include "TopConn.ch"    
#include "ap5mail.ch"
#include "colors.ch"
#include "font.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RCOMR03  ³ Autor ³ Marcos P. de Oliveira ³ Data ³ 26/07/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pedidos de Compras Gráficos e por Email                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RCOMR03()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACOM                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function RCOMR03() 
Private _PedCom
Private nTarget:=0
Private cFOpen :=""
Private aBotoes1 := {{"VENDEDOR",{|| MATA105()     },OemToAnsi("Solicitações ao Armazém"    )},;
                     {"GROUP"   ,{|| TMKA070()     },OemToAnsi("Contatos do Cliente.."      )},;
                     {"CRITICA" ,{|| _mFSAC2ViaNf()},OemToAnsi("2a. Via de Nota Fiscal .."  )}}
     
Private nOpc   := 0
Private bOk    := {||nOpc:=1,_PedCom:End()}
Private bCancel:= {||nOpc:=0,_PedCom:End()} 
Private lCheck1:=.T.
Private _cNumPed :=SC7->C7_NUM   
Private _cPara := ''

lEfet:=IIf(Alltrim(FunName())=="MATA121",.F.,.T.)
aEscolha :={"IMPRESSORA", "EMAIL"}
nEscolha :=1
aObs:=aItem:=aCod:=aDesc:=aQtd:=aDentr:=aTarget  :={}
_cObs    :=""
_cCc     :="                                                             "
_cCco    :="                                                             "

cAlias := Alias()
nRec   := RecNo()
nOrder := IndexOrd()
DbSelectArea("SA2")
dbSeek(xFilial()+SC7->C7_FORNECE+SC7->C7_LOJA) 
_cFornece:=SC7->C7_FORNECE+" "+SC7->C7_LOJA+" - "+SA2->A2_NOME
_cPara   := SA2->A2_EMAIL
_cSolic  :=SC7->C7_NUMSC
_dEmissao:=SC7->C7_EMISSAO
_cContato:=SC7->C7_CONTATO
_cEndEntr:="O MESMO DO CADASTRO"

Define MsDialog _PedCom Title "Pedidos de Compras Gráficos e HTML" From 127,037 To 522,774 Pixel 
@ 013,006 To 043,357 Title OemToAnsi("  Dados do PC ") 
@ 046,006 To 078,357 Title OemToAnsi("  Anexos")  
@ 080,006 To 129,182 Title OemToAnsi("  Destinatários")
@ 080,187 To 129,357 Title OemToAnsi("  Impressão    ") 
@ 131,006 To 160,357 Title OemToAnsi("  Observações Gerais   ")  
@ 162,006 To 194,357 Title OemToAnsi("  Endereço de Entrega  ")  
@ 020,010 Say "Pedido:" Color CLR_HBLUE // Size 25,8 
@ 020,040 Get _cNumPed Picture "@!" Valid fValSC7() F3 "SC7" When lEfet
@ 020,097 Say "Contato: " Color CLR_HBLUE //Size 25,8 
@ 020,125 Say _cContato Object oAutor
@ 020,195 Say "Solicitação:" Color CLR_HBLUE //Size 30,8 
@ 020,227 Say _cSolic    Object oProj
@ 020,280 Say "Emissão:" Color CLR_HBLUE //Size 30,8 
@ 020,305 Say dToc(_dEmissao) Object oEmissao
@ 030,010 Say "Fornecedor: " Color CLR_HBLUE
@ 030,042 Say _cFornece Color CLR_HRED Object oFornece //Size 19,8 
@ 052,008 ListBox nTarget Items aTarget Size 185,20 Object oTarget
@ 050,205 Button OemToAnsi("_Anexar...")      Size 36,12 Action FAbreArq()
@ 060,205 Button OemToAnsi("_Remover..")      Size 36,12 Action FRemovArq()
@ 087,008 Say "Para:"
//@ 087,028 Get _cPara Picture "@" Size 150,08 Object oPara
@ 087,028 Say _cPara Picture "@" Size 150,08 Object oPara
@ 097,008 Say "Cc  :"
@ 097,028 Get _cCc   Picture "@" Size 150,08         
@ 107,008 Say "Cco :"
@ 107,028 Get _cCCo  Picture "@" Size 150,08 
@ 088,192 Radio aEscolha VAR nEscolha 
//@ 117,008 CHECKBOX "Recebe Cópia " VAR lCheck1
@ 137,010 Get _cObs  Object oObs  MEMO Size 340,20
@ 168,010 Get _cEndEntr Object oProd MEMO Size 340,20

Activate MsDialog _PedCom On Init EnchoiceBar(_PedCom,bOk,bCancel,,aBotoes1) Centered
If nOpc == 1
     If nEscolha==1 
        RptStatus({||Relato()})
     Else   
        If SC7->C7_CONAPRO == "B" .or. SC7->C7_RESIDUO == "B" .or. SC7->C7_ENCER == "E"
           Alert("Pedido Invalido! Bloqueado, Encerrado ou Residuo Eliminado ")   
     //   If SC7->C7_RESIDUO == "B" .or. SC7->C7_ENCER == "E" 
     //      Alert("Pedido foi entregue ou eliminado residuo! Escolha pedido valido ")
        Else
          If !empty(_cPara)     
            Processa ({||ImpHtml()}, 'Processando Envio...')                  
          Else  
            Alert("Pedido sem Destinatário !!")
          Endif  
        Endif   
     Endif   
EndIf

DbSelectArea(cAlias)
DbSetOrder(nOrder)
dbGoTo(nRec)

Return

*--------------------------*
Static Function fValSC7()
*--------------------------*
Local lRet:=.F.
Local _cAlias := Alias()
Local _nRec   := RecNo()
Local _nOrder := IndexOrd()

dbSelectArea("SC7")
dbSeek(xFilial()+_cNumPed)
if !Eof()
   lRet:=.T. 
   SA2->(dbSeek(xFilial()+SC7->C7_FORNECE+SC7->C7_LOJA))
   _cFornece:= SC7->C7_FORNECE+" "+SC7->C7_LOJA+" - "+SA2->A2_NOME
   _dEmissao:= C7_EMISSAO
   _cContato:= SA2->A2_CONTATO     
   _cEmailf := alltrim(SA2->A2_EMAIL)
   _cPara   := _cEmailf
Endif
ObjectMethod(oAutor  , "SetText(_cContato)")
ObjectMethod(oProj   , "SetText(_cSolic)")
ObjectMethod(oEmissao, "SetText(_dEmissao)")
ObjectMethod(oFornece, "SetText(_cFornece)")  
ObjectMethod(oPara   , "SetText(_cEmailf)")

DbSelectArea(_cAlias)
DbSetOrder(_nOrder)
dbGoTo(_nRec)
Return lRet

*--------------------------*
Static Function FAbreArq()
*--------------------------*
cFOpen := cGetFile("Todos os Arquivos|*.*|Arquivos Projetos|*.DWG",OemToAnsi("Abrir Arquivo..."),)
If !Empty(cFOpen)
    aAdd(aTarget,cFOpen)
    ObjectMethod(oTarget,"SetItems(aTarget)")
Endif

Return (cFoPen)

*--------------------------*
Static Function FRemovArq()
*--------------------------*
If nTarget != 0
      nNewTam := Len(aTarget) - 1
      aTarget := aSize(aDel(aTarget,nTarget), nNewTam)
      ObjectMethod(oTarget,"SetItems(aTarget)")
Endif
Return

*------------------------*
Static Function Relato()
*------------------------*
Local nReem
Local nOrder
Local cCondBus
Local nSavRec
Local aSavRec := {}
Private lEnc    := .f.
Private cTitulo
Private oFont, cCode, oPrn
Private cCGCPict, cCepPict    
Private lPrimPag :=.t.
Private  nPag  := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definir as pictures                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCepPict:=PesqPict("SA2","A2_CEP")
cCGCPict:=PesqPict("SA2","A2_CGC")

oFont1 := TFont():New( "Arial",,16,,.t.,,,,,.f. )
oFont2 := TFont():New( "Arial",,16,,.f.,,,,,.f. )
oFont3 := TFont():New( "Arial",,10,,.t.,,,,,.f. )
oFont4 := TFont():New( "Arial",,10,,.f.,,,,,.f. )
oFont5 := TFont():New( "Arial",,08,,.t.,,,,,.f. )  
oFont6 := TFont():New( "Arial",,08,,.f.,,,,,.f. )
oFont7 := TFont():New( "Arial",,14,,.t.,,,,,.f. )  
oFont8 := TFont():New( "Arial",,14,,.f.,,,,,.f. )
oFont9 := TFont():New( "Arial",,12,,.t.,,,,,.f. )  
oFont10:= TFont():New( "Arial",,12,,.f.,,,,,.f. ) 
oFont11:= TFont():New( "Arial",,07,,.t.,,,,,.f. )  
oFont12:= TFont():New( "Arial",,07,,.f.,,,,,.f. )

oFont1c := TFont():New( "Courier New",,16,,.t.,,,,,.f. )
oFont2c := TFont():New( "Courier New",,16,,.f.,,,,,.f. )
oFont3c := TFont():New( "Courier New",,10,,.t.,,,,,.f. )
oFont4c := TFont():New( "Courier New",,10,,.f.,,,,,.f. )
oFont5c := TFont():New( "Courier New",,09,,.t.,,,,,.f. )  
oFont6c := TFont():New( "Courier New",,09,,.T.,,,,,.f. )
oFont7c := TFont():New( "Courier New",,14,,.t.,,,,,.f. )  
oFont8c := TFont():New( "Courier New",,14,,.f.,,,,,.f. )
oFont9c := TFont():New( "Courier New",,12,,.t.,,,,,.f. )  
oFont10c:= TFont():New( "Courier New",,12,,.f.,,,,,.f. ) 

nDescProd:= 0
nTotal   := 0
nTotMerc := 0
nOrder	 :=	1

//Calculo de numero de Linhas
cQry:= "SELECT  Count(*) PAGINAS "
cQry+= "FROM "+RetSqlName("SC7")+" "
cQry+= "WHERE C7_FILIAL ='"+ xFilial("SC7")	+"' AND "
cQry+= "C7_NUM = '"+ SC7->C7_NUM +"'"

TcQuery cQry New Alias "DIG"
    
nPagD := 0         
For nY:=1 to DIG->PAGINAS Step 30
    nPagD += 1
Next nY

DIG->(dbCloseArea())
//nPagD:=1
dbSelectArea("SC7")
dbSetOrder(nOrder)
SetRegua(nPagD)
dbSeek(xFilial("SC7")+_cNumPed)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz manualmente porque nao chama a funcao Cabec()                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//@ 0,0 PSay AvalImp(Iif(nDifColCC > 0,132,220))

While !Eof() .And. C7_FILIAL = xFilial("SC7") .And. C7_NUM == _cNumPed
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria as variaveis para armazenar os valores do pedido        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nOrdem   := 1
	nReem    := 0
	
	If C7_TIPO == 2
		dbSkip()
		Loop
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra Tipo de SCs Firmes ou Previstas                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	MaFisEnd()
	MaFisIniPC(SC7->C7_NUM)
   
    ImpCabec()
		
	nTotal   := 0
	nTotMerc	:= 0
	nDescProd:= 0
	nReem    := SC7->C7_QTDREEM + 1
	nSavRec  := SC7->(Recno())
	NumPed   := SC7->C7_NUM
    li       := 465        
    nTotDesc := 0
    cFornece := SC7->(C7_FORNECE+C7_LOJA)

	While !Eof() .And. SC7->C7_FILIAL = xFilial("SC7") .And. SC7->C7_NUM == NumPed
		
			dbSelectArea("SC7")
			If Ascan(aSavRec,Recno()) == 0		// Guardo recno p/gravacao
				AADD(aSavRec,Recno())
			Endif
			
			IncRegua()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se havera salto de formulario                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If li > 1550
				nOrdem++
				ImpRodape()			// Imprime rodape do formulario e salta para a proxima folha
				ImpCabec()
				li  := 465
			Endif
			
			li:=li+60
			
			oPrn:Say( li, 0060, StrZero(Val(SC7->C7_ITEM),2)  ,oFont4,100 )//Alterado por JP em 13/06/2011 de 0070 para 0060
            oPrn:Say( li, 0125, UPPER(SC7->C7_PRODUTO),oFont6,100 ) //alterado para 0135 (0165)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa Descricao do Produto                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ImpProd()

			If SC7->C7_DESC1 != 0 .or. SC7->C7_DESC2 != 0 .or. SC7->C7_DESC3 != 0
				nDescProd+= CalcDesc(SC7->C7_TOTAL,SC7->C7_DESC1,SC7->C7_DESC2,SC7->C7_DESC3)
			Else
				nDescProd+=SC7->C7_VLDESC
			Endif

			dbSkip()
	EndDo
		
	dbGoto(nSavRec)

	If li>1550
			nOrdem++
			ImpRodape()		// Imprime rodape do formulario e salta para a proxima folha
			ImpCabec()
			li  := 465
	Endif

	FinalPed()		// Imprime os dados complementares do PC

	MaFisEnd()

	dbGoto(aSavRec[Len(aSavRec)])		// Posiciona no ultimo elemento e limpa array

	aSavRec := {}
	
	dbSkip()
EndDo

dbSelectArea("SC7")
Set Filter To
dbSetOrder(1)

dbSelectArea("SX3")
dbSetOrder(1)

If lEnc
   oPrn:Preview()
   MS_FLUSH()
EndIf
   
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImpCabec ³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o Cabecalho do Pedido de Compra                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpCabec(Void)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatR110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpCabec()
Local nOrden, cCGC
LOCAL cMoeda
Local cComprador:=""
LOcal cAlter	:=""
Local cAprova	:=""
Local cCompr	:=""
Private cSubject
cMoeda := "1"

If !lPrimPag
   oPrn:EndPage()
   oPrn:StartPage() 
   nPag += 1
Else
   lPrimPag := .f.
   lEnc     := .t.
   oPrn  := TMSPrinter():New()
   oPrn:Setup()
EndIF  
oPrn:Say( 0020, 0020, " ",oFont,100 ) // startando a impressora   
cCompr:= LEFT(UsrFullName(SC7->C7_USER),16)           

dbSelectArea("SC7")
If C7_CONAPRO != "B"
	dbSelectArea("SCR")
	dbSetOrder(1)
	dbSeek(xFilial()+"PC"+SC7->C7_NUM)
	While !Eof() .And. SCR->CR_FILIAL+Alltrim(SCR->CR_NUM)==xFilial("SCR")+SC7->C7_NUM .And. SCR->CR_TIPO == "PC"
		IF SCR->CR_STATUS=="03"
			cAprova += AllTrim(UsrFullName(SCR->CR_USER))
		EndIF
		dbSelectArea("SCR")
		dbSkip()
	Enddo
	If !Empty(SC7->C7_GRUPCOM)
		dbSelectArea("SAJ")
		dbSetOrder(1)
		dbSeek(xFilial()+SC7->C7_GRUPCOM)
		While !Eof() .And. SAJ->AJ_FILIAL+SAJ->AJ_GRCOM == xFilial("SAJ")+SC7->C7_GRUPCOM
			If SAJ->AJ_USER != SC7->C7_USER
				cAlter += AllTrim(UsrFullName(SAJ->AJ_USER))+"/"
			EndIf
			dbSelectArea("SAJ")
			dbSkip()
		EndDo
	EndIf
Else
   cAprova := "Não Aprovado"
EndIF

//oPrn:SayBitmap( 0100,0040,"termo.bmp",0360,0200 )

//Cabecalho (Enderecos da Empresa e Fornecedor)
oPrn:Box( 0000, 0010, 0420,0430)//Alterado por JP em 13/06/2011 de 0410 para 0430
oPrn:Box( 0000, 0430, 0175,2550)//Alterado por JP em 13/06/2011 de 0410 para 0430
oPrn:Box( 0000, 2550, 0175,2900) //3000
oPrn:Box( 0000, 2900, 0175,3300) //3340

oPrn:Box( 0175, 0430, 0420,1380)//Alterado por JP em 13/06/2011 de 0410 para 0430
oPrn:Box( 0175, 1380, 0420,2550)
oPrn:Box( 0175, 2550, 0420,3300)

//Cabecalho Produto do Pedido
oPrn:Box( 0420, 0010, 0480,0120)//Alterado por JP em 13/06/2011 de 0140 para 130
oPrn:Box( 0420, 0120, 0480,0430)//Alterado por JP em 13/06/2011 de 0410 para 0430
oPrn:Box( 0420, 0430, 0480,2019)//Alterado por JP em 13/06/2011 de 0410 para 0430
oPrn:Box( 0420, 2019, 0480,2105)
oPrn:Box( 0420, 2105, 0480,2280)
oPrn:Box( 0420, 2280, 0480,2550)
oPrn:Box( 0420, 2550, 0480,2715)
oPrn:Box( 0420, 2715, 0480,2850)     
oPrn:Box( 0420, 2850, 0480,3120)
oPrn:Box( 0420, 3120, 0480,3300)

//Espaco dos Itens do Pedido
oPrn:Box( 0480, 0010, 1730,0120)//Alterado por JP em 13/06/2011 de 0140 para 130
oPrn:Box( 0480, 0120, 1730,0430)//Alterado por JP em 13/06/2011 de 0140 para 0130 e de 0410 para 0430
oPrn:Box( 0480, 0430, 1730,2019)//Alterado por JP em 13/06/2011 de 0410 para 0430
oPrn:Box( 0480, 2019, 1730,2105)
oPrn:Box( 0480, 2105, 1730,2280)
oPrn:Box( 0480, 2280, 1730,2550)
oPrn:Box( 0480, 2550, 1730,2715)
oPrn:Box( 0480, 2715, 1730,2850)
oPrn:Box( 0480, 2850, 1730,3120)
oPrn:Box( 0480, 3120, 1730,3300)

if  SM0->M0_CODIGO = "01"
oPrn:SayBitmap( 0100,0040,"lgrl01.bmp",0360,0200 ) 
ELSE                         
oPrn:SayBitmap( 0100,0040,"02LOGO.BMP",0360,0200 )
ENDIF

dbSelectArea("SA2")
dbSetOrder(1)
dbSeek(xFilial()+SC7->C7_FORNECE+SC7->C7_LOJA)

//Titulo
oPrn:Say( 0080, 0620, "PEDIDO DE COMPRA DE MATERIAL E / OU SERVIÇO",oFont1,100 )
oPrn:Say( 0085, 2600, "Nº "+SC7->C7_NUM,oFont1,100 )

oPrn:Say( 0080, 2980, "FOLHA:" ,oFont3,100 )
oPrn:Say( 0080, 3132, Alltrim(StrZero(nPag,2))+" / "+Alltrim(StrZero(nPagD,2)) ,oFont3,100 )


//Itens das Empresas

oPrn:Say( 0185, 0435, "EMPRESA",oFont3,100 )//Alterado por JP em 13/06/2011 mudei o 0430 para 0435
oPrn:Say( 0185, 1400, "FORNECEDOR",oFont3,100 )
oPrn:Say( 0185, 2570, "DATA EMISSÃO:" ,oFont3,100 )
oPrn:Say( 0185, 2940, DTOC(SC7->C7_EMISSAO) ,oFont4,100 )

oPrn:Say( 0230, 0435, SM0->M0_NOMECOM ,oFont6,100 )//Alterado por JP em 13/06/2011 mudei o 0430 para 0435
//oPrn:Say( 0230, 0430, "TERMOPAR IMPORT LTDA",oFont6,100 )
oPrn:Say( 0230, 1400, Alltrim(Substr(SA2->A2_NOME,1,40))+"  -  ("+SA2->A2_COD+")" ,oFont6,100 )

DbSelectArea("CTT")
DbSetOrder(1)
If DbSeek(xFilial("CTT") + SC7->C7_CC) //Alterado por JP em 13/06/2011 nudei para a Tabela CTT de centro de custos
   oPrn:Say( 0230, 2570, UPPER("C.Custo: " ) ,oFont5,100 )
   oPrn:Say( 0230, 2720, UPPER("(" +Alltrim(SC7->C7_CC) + ") - "+Alltrim(Substr(CTT->CTT_DESC01,1,25))) ,oFont6,100 )//Alterado por JP em 14/06/2011 para a tabela CTT
Else                                                   
   oPrn:Say( 0230, 2570, UPPER("C.Custo: Não Informado") ,oFont5,100 )
EndIF
oPrn:Say( 0265, 0435, UPPER(SM0->M0_ENDENT) ,oFont6,100 )//Alterado por JP em 13/06/2011 mudei o 0430 para 0435
//oPrn:Say( 0265, 0430, "RUA GRÃ NICCO, 113 - TORRE 3, CJ 605",oFont6,100 )
oPrn:Say( 0265, 1400, UPPER(Substr(SA2->A2_END,1,30)+ Substr(SA2->A2_BAIRRO,1,10)) ,oFont6,100 )

DbSelectArea("AFG")  //Projetos x Sol. Compras
dbSetOrder(2)
dbSeek(xFilial()+SC7->C7_NUMSC+SC7->C7_ITEMSC)
If !Empty(SC1->C1_PROJETO)               //alterado por JP em 04/07/11. Era If !eof()  e mudei para o conteudo ao lado.
   dbSelectArea("AF8")  //Projetos
   dbSeek(xFilial()+AFG->AFG_PROJET)
   oPrn:Say( 0275, 2570, "PROJETO: "+Alltrim(AF8_PROJET),oFont5,100 )
Else
   oPrn:Say( 0275, 2570, "SOLICITANTE: ",oFont5,100 )
         //alterado por JP em 04/07/11. Era  If !Empty(SC7->C7_NUMSC)
      SC1->(dbSeek(xFilial()+SC7->C7_NUMSC+SC7->C7_ITEMSC))
      oPrn:Say( 0275, 2870, SC1->C1_SOLICIT ,oFont6,100 )
   //Endif
Endif
oPrn:Say( 0300, 0435, UPPER("CEP: "+Trans(SM0->M0_CEPENT,cCepPict)),oFont6,100 )//Alterado por JP em 13/06/2011 mudei o 0430 para 0435
//oPrn:Say( 0300, 0430, "CEP: 81200-200",oFont6,100 )
oPrn:Say( 0300, 1060, UPPER(Trim(SM0->M0_CIDENT)+" - "+SM0->M0_ESTENT) ,oFont6,100 )
//oPrn:Say( 0300, 1060, "CURITIBA-PR", oFont6,100 )
oPrn:Say( 0300, 1400, Upper(Trim(SA2->A2_MUN)+" - "+SA2->A2_EST+"   "+"CEP: "+SA2->A2_CEP) ,oFont6,100 )
oPrn:Say( 0300, 2170, "EMAIL: " + SA2->A2_EMAIL ,oFont6,100 )
//("+Substr(SA2->A2_DDD,1,3)+") "+SA2->A2_FAX ,oFont6,100 )
oPrn:Say( 0320, 2570, "COMPRADOR : ",oFont5,100 )
oPrn:Say( 0320, 2820, UPPER(Alltrim(cCompr)),oFont6,100 )

oPrn:Say( 0335, 0435, "TEL: " + SM0->M0_TEL ,oFont6,100 )//Alterado por JP em 13/06/2011 mudei o 0430 para 0435
//oPrn:Say( 0335, 0430, "TEL: (41) 373 4030",oFont6,100 )
oPrn:Say( 0335, 1060, "EMAIL: " + iif(SM0->M0_CODIGO = "01","","industrial@quisvi.com.br") ,oFont6,100 )
//oPrn:Say( 0335, 1060, "FAX: (41) 373 7452",oFont6,100 )

oPrn:Say( 0335, 1400, "VENDEDOR: " + Upper(Substr(SC7->C7_CONTATO,1,10)),oFont6,100 )
oPrn:Say( 0335, 2170, "FONE: " + "("+Substr(SA2->A2_DDD,1,3)+") "+Substr(SA2->A2_TEL,1,15) ,oFont6,100 )
oPrn:Say( 0365, 2570, "APROVADO POR : ",oFont5,100 )
oPrn:Say( 0365, 2870, UPPER(Alltrim(cAprova)),oFont6,100 )

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("A2_CGC")
cCGC := Alltrim(X3TITULO())
nOrden = IndexOrd()

oPrn:Say( 0370, 0435,  (cCGC) + " "+ Transform(SM0->M0_CGC,cCgcPict) ,oFont6,100 )//Alterado por JP em 13/06/2011 mudei o 0430 para 0435
//oPrn:Say( 0370, 0430, "CNPJ: 03.501.856/0001-39" ,oFont6,100 )
oPrn:Say( 0370, 1060, "IE:" + InscrEst() ,oFont6,100 )
//oPrn:Say( 0370, 1060, "IE: 901.98662-27" ,oFont6,100 )

dbSelectArea("SA2")
dbSetOrder(nOrden)
oPrn:Say( 0370, 1400, "CNPJ: " + Transform(SA2->A2_CGC,cCgcPict) ,oFont6,100 )
oPrn:Say( 0370, 2170, "IE: " + SA2->A2_INSCR ,oFont6,100 )

oPrn:Say( 0435, 0025, "Item"  ,oFont3,100 )  //Alterado por JP em 13/06/2011 de 0035 para 0025
oPrn:Say( 0435, 0185, "Código" ,oFont3,100 )//Alterado por JP em 13/06/2011 de 0165 para 0185
oPrn:Say( 0435, 0480, "Descrição do Material e/ou Serviço" ,oFont3,100 )//Alterado por JP em 13/06/2011 de 0430 para 0480
oPrn:Say( 0435, 1400, "Observações" ,oFont3,100 ) 
oPrn:Say( 0435, 2034, "UM" ,oFont3,100 )
oPrn:Say( 0435, 2148, "Qtde"  ,oFont3,100 )
oPrn:Say( 0435, 2300, "Valor Unitário" ,oFont3,100 )
oPrn:Say( 0435, 2575, "%Desc" ,oFont3,100 )
oPrn:Say( 0435, 2750, "IPI%" ,oFont3,100 )
oPrn:Say( 0435, 2895, "Valor Total" ,oFont3,100 )
oPrn:Say( 0435, 3135, "Dt Entr" ,oFont3,100 )

cSubject := "Pedido de Compras nr."+SC7->C7_NUM+" / "+AllTrim(Left(SA2->A2_NOME,30))

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImpProd  ³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pesquisar e imprimir  dados Cadastrais do Produto.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpProd(Void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatR110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpProd()
LOCAL cDesc, nLinRef := 1, nBegin := 0, cDescri := "", nLinha:=0,;
		nTamDesc := 50 , aColuna := Array(8)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao da descricao generica do Produto.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cDescri := Trim(Posicione("SB1",1,xFilial("SB1")+SC7->C7_PRODUTO,"SB1->B1_DESC"))
cDescri := If(Empty(cDescri),Trim(SC7->C7_DESCRI),cDescri)  	// opcao 3
cObs := Trim(SC7->C7_OBS)

dbSelectArea("SC7")
nLinhaD:= MLCount(cDescri,nTamDesc)
nLinhaO:= MLCount(cObs,30)
nLinha := If(nLinhaD>nLInhaO,nLinhaD,nLinhaO)
oPrn:Say( li, 0440, MemoLine(cDescri,nTamDesc,1) ,oFont4,100 )//Alterado por JP em 13/06/2011 mudei o 0430 para 0435
oPrn:Say( li, 1400, If(nLinhaO>0,MemoLine(cObs,30,1),""),oFont6,100 )

ImpCampos()

For nBegin := 2 To nLinha
	//	li+=35
	li+=50 
	If nLinhaD>=nBegin
		oPrn:Say( li, 0435, MemoLine(cDescri,nTamDesc,nBegin) ,oFont4,100 )//Alterado por JP em 13/06/2011 mudei o 0430 para 0435
	EndIf
	If nLinhaO>=nBegin
		oPrn:Say( li, 1400, MemoLine(cObs,30,nBegin),oFont6,100 )
	EndIf
Next nBegin

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImpCampos³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprimir dados Complementares do Produto no Pedido.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpCampos(Void)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatR110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpCampos()

dbSelectArea("SC7")   
oPrn:Say( li, 2040, SC7->C7_UM ,oFont6,100 )
oPrn:Say( li, 2000, Transform(SC7->C7_QUANT,PesqPict("SC7","C7_QUANT",14,2)) ,oFont6c,100 ) //alterado de 2000 p 2030
oPrn:Say( li, 2270, Transform(xMoeda(SC7->C7_PRECO,SC7->C7_MOEDA,1,SC7->C7_DATPRF),PesqPict("SC7","C7_PRECO",14,1)) ,oFont6c,100 )            //alterado de 2270 p 2295

oPrn:Say( li, 2390, Transform(SC7->C7_DESC1,PesqPict("SC7","C7_DESC1",16,1)) ,oFont6c,100 ) //alterado de 2390 p 2415
oPrn:Say( li, 2510, Transform(SC7->C7_IPI,PesqPict("SC7","C7_IPI",16,1)) ,oFont6c,100 )  //alterado de 2510 p 2555
oPrn:Say( li, 2830, Transform(xMoeda(SC7->C7_TOTAL,SC7->C7_MOEDA,1,SC7->C7_DATPRF),PesqPict("SC7","C7_TOTAL",14,1)) ,oFont6c,100 ) //alterado de 2830 p 2855
oPrn:Say( li, 3130, DTOC(SC7->C7_DATPRF) ,oFont4,100 )

nTotal  :=nTotal+SC7->C7_TOTAL
nTotMerc:=MaFisRet(,"NF_TOTAL")
nTotDesc+=SC7->C7_VLDESC

Return .T.  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImpRodape³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o rodape do formulario e salta para a proxima folha³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpRodape(Void)   			         					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 					                     				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatR110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpRodape()

oPrn:Say( 1700, 0070, "CONTINUA ..." ,oFont3,100 )

Return .T. 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FinalPed ³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime os dados complementares do Pedido de Compra        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FinalPed(Void)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatR110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FinalPed()

Local nk 		:= 1,nG
Local nQuebra	:= 0
Local lNewAlc	:= .F.
Local lLiber 	:= .F.
Local lImpLeg	:= .T.
Local cComprador:=""
LOcal cAlter	:=""
Local cAprova	:=""
Local cCompr	:=""
Local aColuna   := Array(8), nTotLinhas 
Local nTotIpi	:= MaFisRet(,'NF_VALIPI')
Local nTotIcms	:= MaFisRet(,'NF_VALICM')
Local nTotDesp	:= MaFisRet(,'NF_DESPESA')
Local nTotFrete	:= MaFisRet(,'NF_FRETE')
Local nTotalNF	:= MaFisRet(,'NF_TOTAL')
Local nTotSeguro:= MaFisRet(,'NF_SEGURO')
Local aValIVA   := MaFisRet(,"NF_VALIMP")

//Rodape
//oPrn:Box( 1380, 0010, 1460,2550)
//oPrn:Box( 1380, 2550, 1460,3375)
oPrn:Box( 1730, 0010, 1950,1820)
oPrn:Box( 1730, 1820, 1950,2550)
oPrn:Box( 1730, 2550, 1950,3300)
oPrn:Box( 1840, 2550, 1950,3300)
//oPrn:Box( 1625, 0010, 1705,1820)
//oPrn:Box( 1625, 1820, 1705,3375)
oPrn:Box( 1950, 0010, 2130,3300)
oPrn:Box( 2130, 0010, 2350,3300)   

If cPaisLoc <> "BRA" .And. !Empty(aValIVA)
   For nG:=1 to Len(aValIVA)
       nValIVA+=aValIVA[nG]
   Next
Endif

/*
cMensagem:= Formula(C7_MSG)

If !Empty(cMensagem)
	li++
	@ li,002 PSAY Padc(cMensagem,129)
Endif
*/

//oPrn:Say( 1400, 0420, "D E S C O N T O S -->" ,oFont3,100 )
//oPrn:Say( 1400, 0950, Transform(SC7->C7_DESC1,"@E999.99") ,oFont4,100 )
//oPrn:Say( 1400, 1170, Transform(SC7->C7_DESC2,"@E999.99") ,oFont4,100 )
//oPrn:Say( 1400, 1400, Transform(SC7->C7_DESC3,"@E999.99") ,oFont4,100 )
//oPrn:Say( 1400, 1750, Transform(xMoeda(nTotDesc,SC7->C7_MOEDA,1,SC7->C7_DATPRF),PesqPict("SC7","C7_VLDESC",14, 1)) ,oFont4,100 )

oPrn:Say( 1765, 2580, "SUB TOTAL: " ,oFont9,100 )
oPrn:Say( 1765, 2810, Transform(xMoeda(nTotal,SC7->C7_MOEDA,1,SC7->C7_DATPRF),tm(nTotal,14,MsDecimais(1))) ,oFont9c,100 )
                          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acessar o Endereco para Entrega do Arquivo de Empresa SM0.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias := Alias()
dbSelectArea("SM0")
dbSetOrder(1)   // forca o indice na ordem certa
nRegistro := Recno()
dbSeek(SUBS(cNumEmp,1,2)+SC7->C7_FILENT)

oPrn:Say( 1750, 0050, "Local de Entrega  : " ,oFont3,100 )  
//oPrn:Say( 1750, 0420, "RUA ENG. JULIO CESAR ARAUJO, 281 - CIDADE INDUSTRIAL - CURITIBA-PR", oFont4,100 )
oPrn:Say( 1750, 0420, Upper(Alltrim(_cEndEntr)) ,oFont4,100 )
li:=1705
For j:= 1 To 2
	li+=45              
	If 2>=j
		oPrn:Say( li, 0420, MemoLine(_cEndEntr,100,j) ,oFont4,100 )
	EndIf
Next j

dbGoto(nRegistro)
dbSelectArea( cAlias )

oPrn:Say( 1840,0050, "Local de Cobrança  : ",oFont3,100 )
oPrn:Say( 1840, 0420,"O MESMO DO CADASTRO ", oFont4,100 )

dbSelectArea("SE4")
dbSetOrder(1)
dbSeek(xFilial()+SC7->C7_COND)
dbSelectArea("SC7")

oPrn:Say( 1885, 0050, "Condição de Pagto  :",oFont3,100 ) 

If !Empty(SE4->E4_DESCRI)//Alterado por JP em 13/06/2011 campo não existe SE4->E4_COMPDES deve criar campo maior p descrição da condição de pagto
	oPrn:Say( 1885, 0420, Alltrim(SE4->E4_DESCRI) ,oFont4,100 )
Else
	oPrn:Say( 1885, 0420, Alltrim(SE4->E4_DESCRI),oFont4,100 )
EndIf
oPrn:Say( 1870, 2580, "TOTAL : ",oFont9,100 )
oPrn:Say( 1870, 2810, Transform(xMoeda(nTotMerc,SC7->C7_MOEDA,1,SC7->C7_DATPRF),tm(nTotMerc,14,MsDecimais(1))),oFont9c,100 )

dbSelectArea("SM4")
dbSetOrder(1)
dbSelectArea("SC7")

//oPrn:Say( 1885, 0050, "Reajuste :",oFont3,100 )
//oPrn:Say( 1885, 0420, Upper(Alltrim(SC7->C7_REAJUS) + " - " + Alltrim(SM4->M4_DESCR)),oFont4,100 )
//oPrn:Say( 1885, 0800, SM4->M4_DESCR,oFont4,100 )

oPrn:Say( 1735, 1850, "IPI :" ,oFont3,100 )
oPrn:Say( 1735, 2050, Transform(xMoeda(nTotIPI,SC7->C7_MOEDA,1,SC7->C7_DATPRF),tm(nTotIpi,14,MsDecimais(1))) ,oFont4c,100 )
oPrn:Say( 1780, 1850, "ICMS :" ,oFont3,100 )
oPrn:Say( 1780, 2050, Transform(xMoeda(nTotIcms,SC7->C7_MOEDA,1,SC7->C7_DATPRF),tm(nTotIcms,14,MsDecimais(1))) ,oFont4c,100 )
oPrn:Say( 1825, 1850, "Frete :" ,oFont3,100 )
oPrn:Say( 1825, 2050, Transform(xMoeda(nTotFrete,SC7->C7_MOEDA,1,SC7->C7_DATPRF),tm(nTotFrete,14,MsDecimais(1))) ,oFont4c,100 )
oPrn:Say( 1870, 1850, "Seguro :" ,oFont3,100 )
oPrn:Say( 1870, 2050, Transform(xMoeda(nTotSeguro,SC7->C7_MOEDA,1,SC7->C7_DATPRF),tm(nTotSeguro,14,MsDecimais(1))) ,oFont4c,100 )
oPrn:Say( 1915, 1850, "Desconto:" ,oFont3,100 )
oPrn:Say( 1915, 2050, Transform(xMoeda(nTotDesc,SC7->C7_MOEDA,1,SC7->C7_DATPRF),tm(nTotSeguro,14,MsDecimais(1))) ,oFont4c,100 )
//oPrn:Say( 1835, 1850, "Despesas :" ,oFont3,100 )
//oPrn:Say( 1835, 2200, Transform(xMoeda(nTotDesp,SC7->C7_MOEDA,1,SC7->C7_DATPRF),tm(nTotDesp,14,MsDecimais(1))) ,oFont4,100 )
                                                   
//inserido por JP em 13/06/2011
oPrn:Say( 1980, 1850, "Ass. APROVADOR :" ,oFont3,100 )
//oPrn:Say( 1735, 2050, Transform(xMoeda(nTotIPI,SC7->C7_MOEDA,1,SC7->C7_DATPRF),tm(nTotIpi,14,MsDecimais(1))) ,oFont4c,100 )

oPrn:Say( 1980, 0050, "Observações: ",oFont3,100 )
nLinha:= MLCount(_cObs,150)
li:=1930
For nBegin := 1 To nLinha
	li+=50              
	If nLinha>=nBegin
		oPrn:Say( li, 0265, MemoLine(_cObs,150,nBegin) ,oFont3,100 )
	EndIf
Next nBegin

oPrn:Say( 2150, 0050,  " NOTAS: ",oFont7,100 )
oPrn:Say( 2150, 0265,  "1)  Serão tomadas as medidas judiciais cabíveis no caso do Fornecedor negociar Titulos com base neste Pedido;",oFont3,100 )
oPrn:Say( 2200, 0265,  "2)  É obrigatório constar o nº e item deste pedido na nota fiscal, sob pena de não ser aceita a mercadoria e/ou serviço. ",oFont3,100 )
oPrn:Say( 2250, 0265,  "3)  Não serão aceitas entregas em desconformidade com as condições expressas neste Pedido.",oFont3,100 )    
if  SM0->M0_CODIGO = "01" 
oPrn:Say( 2300, 0265,  "4)  Enviar XML da nota eletronica para nfe@convip.com.br ",oFont3,100 )
else
oPrn:Say( 2300, 0265,  "4)  Enviar XML da nota eletronica para nfe@quisvi.com.br ",oFont3,100 )
endif

Return .T.
//incio do pedido em html

*------------------------*                               
Static Function ImpHtml()
*------------------------*
Local nTotIpi
Local nTotIcms
Local nTotFrete
Local nTotalNF
local nCondPagDescr
Local cDescri
Local CodProd
Local nCondpagCod

Private cMsg
Private cCGCPict
Private cCepPict    
ProcRegua(10)

cCepPict:=PesqPict("SA2","A2_CEP")
cCGCPict:=PesqPict("SA2","A2_CGC")

dbSelectArea("SC7")
dbSetOrder(1)
dbSeek(xFilial()+_cNumPed)
SA2->(dbSeek(xFilial()+SC7->C7_FORNECE+SC7->C7_LOJA))

cSubject := "Pedido de Compra Nº."+SC7->C7_NUM+" / "+AllTrim(Left(SA2->A2_NOME,30))

nCondPagDescr:=" "
nCondpagCod:=" "
nCondPagDescr:=Trim(Posicione("SE4",1,"01"+Trim(SC7->C7_COND),"SE4->E4_DESCRI"))
nCondpagCod :=Trim(SC7->C7_COND)
cMsg :="<html>"
cMsg += "<head>"
cMsg += "<meta http-equiv='Content-Type' content='text/html; charset=windows-1252'>"
cMsg += "<meta name='GENERATOR' content='Microsoft FrontPage 4.0'>"
cMsg += "<meta name='ProgId' content='FrontPage.Editor.Document'>"
cMsg += "<title>Pedido de Compras </title>"
cMsg += "</head>"
cMsg += "<body>"       
//cMsg += "<font face='Arial' size='3'>Viemos por meio deste ...</font>"
cMsg += "<table border='1' width='745' cellspacing='1' cellpadding='0'>"
cMsg += "<tr>"
cMsg += "<th width='566' height='19' colspan='6' valign='middle' align='center'>"
cMsg += "<div align='center'>"
cMsg += "<center>"
//cMsg += "<pre align='center'><font face='Arial' size='1'><b><img "
//cMsg += "src='http://www.termopar.com.br/images/logo_home.gif' width='57' height='40' align='left'></b></font>"
//logotipo
//if  SM0->M0_CODIGO = "01"
//oPrn:SayBitmap( 0100,0040,"lgrl01.bmp",0360,0200 ) 
//ELSE                         
//oPrn:SayBitmap( 0100,0040,"02LOGO.BMP",0360,0200 )
//ENDIF

cMsg += "<b><font face='Arial' size='3'> PEDIDO DE COMPRA DE MATERIAL E / OU SERVIÇO</font></b></pre>"
cMsg += "</center>"
cMsg += "</div>"
cMsg += "</th>"
cMsg += "<td width='150' height='19' colspan='3'>"
cMsg += "<pre><center><font face='Arial' size='3'><b>Nº"+SC7->C7_NUM+"</b></font></center></pre>"
cMsg += "</td>"
cMsg += "</tr>"
cMsg += "<tr>"
cMsg += "<td width='425' colspan='3' height='94'>"
cMsg += "<font face='Arial' size='1'><b>EMPRESA</b></font><b>  <font face='Arial' size='1'><br>"
cMsg += "</font></b>"
cMsg += "<font face='Arial' size='2'color='red'><b>"+SM0->M0_NOMECOM+"</b>&nbsp;</font><br>"
cMsg += "<font face='Arial' size='1'>"+SM0->M0_ENDENT+"&nbsp;<br>"
cMsg += ""+UPPER("CEP: "+Trans(SM0->M0_CEPENT,cCepPict))+"&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"
cMsg += "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"
cMsg += ""+UPPER(Trim(SM0->M0_CIDENT)+" - "+SM0->M0_ESTENT)+"<br>"
cMsg += ""+"TEL: " + SM0->M0_TEL+"&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"
cMsg += "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"
cMsg += "EMAIL: "+iif(SM0->M0_CODIGO = "01","","industrial@quisvi.com.br")+"<br>"
cMsg += "CNPJ: "+Transform(SM0->M0_CGC,cCgcPict)+"&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"
cMsg += "&nbsp;&nbsp;"
cMsg += "IE: "+InscrEst()+"</font>"
cMsg += "    </td>"
cMsg += "    <td width='347' colspan='6' height='94'>"
cMsg += "      <font face='Arial' size='1'><b>FORNECEDOR&nbsp;<br></b>"
cMsg += " "+Alltrim(Substr(SA2->A2_NOME,1,28))+ "- ("+SA2->A2_COD+")&nbsp;<br>"
cMsg += " VENDEDOR:"+SA2->A2_CONTATO+"&nbsp;<br>"
cMsg += " "+Upper(Substr(SA2->A2_END,1,30)+" - Bairro:"+ Substr(SA2->A2_BAIRRO,1,10))+"&nbsp;<br>"
cMsg += " CIDADE: "+SA2->A2_MUN +"&nbsp;<br>"
cMsg += " CEP: "+Upper(SA2->A2_CEP)+"&nbsp;<br>"
cMsg += " FONE:"+"("+Substr(SA2->A2_DDD,1,3)+") "+Substr(SA2->A2_TEL,1,9)+"&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; FAX: "+SA2->A2_FAX +"<br>"
cMsg += " CNPJ:"+ Upper(Trim(SA2->A2_CGC))+ "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;IE:"  +Upper(Trim(SA2->A2_INSCR))+"</font>"
cMsg += "    </td>"
cMsg += "  </tr>"
//Comprador 
cMsg += "  <tr>"
cMsg += "    <td width='716' height='16' colspan='9'>"
cMsg += "      <address>"
cMsg += "        <font face='Arial' size='1'><b>Data de Emissão:</b>"+Substr(Dtos(dDataBase),7,2)+"/"+Substr(Dtos(dDataBase),5,2)+"/"+Substr(Dtos(dDataBase),1,4)+"<br>"
cMsg += "        <b>Comprador:</b> "+LEFT(UsrFullName(SC7->C7_USER),16)+"<br>"
//cMsg += "        <b>E-mail: fabio@termopar.com.br</b></font>"
cMsg += "      </address>"
cMsg += "    </td>"
cMsg += "  </tr>"
cMsg += "  <tr>"
cMsg += "    <td width='11' height='16' align='center'>"
cMsg += "      <pre><font face='Arial' size='1'><b>ITEM</b></font></pre>"
cMsg += "    </td>"
cMsg += "    <td width='50' height='16' align='center'>"
cMsg += "      <pre><font face='Arial' size='1'><b>CODIGO</b></font></pre>"
cMsg += "    </td>"
cMsg += "    <td width='357' height='16' align='center'>"
cMsg += "      <pre><font face='Arial' size='1'><b>Descrição do Material e Observações do Item</b></font></pre>"
cMsg += "    </td>"
cMsg += "    <td width='21' height='16' align='center'>"
cMsg += "      <pre><font face='Arial' size='1'><b>UN</b></font></pre>"
cMsg += "    </td>"
cMsg += "    <td width='58' height='16' align='center'>"
cMsg += "      <pre><font face='Arial' size='1'><b>QTD</b></font></pre>"
cMsg += "    </td>"
cMsg += "    <td width='69' height='16' align='center'>"
cMsg += "      <pre><font face='Arial' size='1'><b>VLR. UNIT.</b></font></pre>"
cMsg += "    </td>"
cMsg += "    <td width='24' height='16' align='center'>"
cMsg += "      <pre><font face='Arial' size='1'><b>%IPI</b></font></pre>"
cMsg += "    </td>"
cMsg += "    <td width='69' height='16' align='center'>"
cMsg += "      <pre><font face='Arial' size='1'><b>VLR. TOTAL</b></font></pre>"
cMsg += "    </td>"
cMsg += "    <td width='57' height='16' align='center'>"
cMsg += "      <pre><font size='1' face='Arial'><b>ENTREGA</b></font></pre>"
cMsg += "    </td>"
cMsg += "  </tr>"    

//VARIAVEL DE CONTAGEM 
nTotIpi := 0
nTotIcms := 0
nTotFrete := 0
nTotalNF := 0 
CodProd:=" "
//Imprime Itens do no formato HTML
nItem:=0

While !Eof() .And. SC7->C7_NUM == _cNumPed 
         //atribuindo a variavel ao produto
         CodProd:= SC7->C7_PRODUTO 
         cDescri:= " "
  	    
         IncProc()  
     	 nItem++
		
	     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	     //³ Pesquisa Descricao do Produto                                ³
	     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
     	 cDescri := Trim(Posicione("SB1",1,xFilial("SB1")+SC7->C7_PRODUTO,"SB1->B1_DESC"))
	     cDescri := If(Empty(cDescri),Trim(SC7->C7_DESCRI),cDescri)  	// opcao 3
	     cObs := Trim(SC7->C7_OBS)
	     //atribuido a cotação a variavel
       	 cMsg += "  <tr>"
    	 cMsg += "    <td width='11'>"
	     cMsg += "      <pre><font face='Arial' size='1'>"+StrZero(nItem,2)+"</font></pre>" 
	     cMsg += "    </td>"
    	 cMsg += "    <td width='50'>"
	     cMsg += "      <pre><font face='Arial' size='1'>"+CodProd+"</font></pre>" 
    	 cMsg += "    </td>"
	     cMsg += "    <td width='357'>"
    	 cMsg += "<font face='Arial' size='1'>"+Trim(cDescri)+"</font><br>"
	     IF !Empty(SC7->C7_OBS)
		    cMsg += "<font face='Arial' size='1'>Obs:"+Trim(SC7->C7_OBS)+"</font>"
     	 ENDIF
	     cMsg += "    </td>"
	     cMsg += "    <td width='21'>"
	     cMsg += "      <pre><font face='Arial' size='1'>"+SC7->C7_UM+"</font></pre>"
	     cMsg += "    </td>"
	     cMsg += "    <td width='58'>"
	     cMsg += "      <div align='right'>"
	     cMsg += "        <pre><font face='Arial' size='1'>"+TransForm(SC7->C7_QUANT,"@E 9999,999.99")+"</font></pre>"
	     cMsg += "      </div>"
	     cMsg += "    </td>"
	     cMsg += "    <td width='69'>"
	     cMsg += "      <div align='right'>"
	     cMsg += "        <pre><font face='Arial' size='1'>"+TransForm(SC7->C7_PRECO,"@E 9,999,999.99")+"</font></pre>"
	     cMsg += "      </div>"
         cMsg += "    </td>"
	     cMsg += "    <td width='24'>"
	     cMsg += "      <div align='center'>"
	     cMsg += "        <center>"
	     cMsg += "        </center><font face='Arial' size='1'>"+TransForm(SC7->C7_IPI,"@E 9999,999.9")+"</font>"
	     //Somando o IPI
	     nTotIpi += SC7->C7_VALIPI
         nTotIcms += SC7->C7_VALICM
         nTotFrete += SC7->C7_FRETE
         nTotalNF += SC7->C7_TOTAL 
    
	     cMsg += "        </center>"
	     cMsg += "      </div>"
         cMsg += "    </td>"
	     cMsg += "    <td width='69'>"
	     cMsg += "      <div align='center'>"
	     cMsg += "        <center>"
	     cMsg += "        <pre></center><font face='Arial' size='1'>"+TransForm(SC7->C7_TOTAL,"@E 9999,999.99")+"</center></font></pre>"
	     cMsg += "        </center>"
	     cMsg += "      </div>"
	     cMsg += "    </td>"
	     cMsg += "    <td width='57'>"
	     cMsg += "      <pre><font face='Arial' size='1'>"+Substr(Dtos(SC7->C7_DATPRF),7,2)+"/"+Substr(Dtos(SC7->C7_DATPRF),5,2)+"/"+Substr(Dtos(SC7->C7_DATPRF),1,4)+ "</font></pre>"
	     cMsg += "    </td>"
	     cMsg += "  </tr>"
	
	     dbSelectArea("SC7")
         SC7->(dbSkip())
EndDo
cMsg += "</table>"
cMsg += "<table border='1' width='745' cellspacing='1' height='115'>"
cMsg += "  <tr>"
cMsg += "    <td width='340' height='59' rowspan='2'>"         
cMsg += "  <pre><font face='Arial' size='1'><b>Local de Entrega:  </b>"+_cEndEntr+"<b>&nbsp;<br>"
cMsg += "Local de Cobrança: </b>O mesmo do cadastro<b>&nbsp;<br>"
cMsg += "Condição de Pagto:&nbsp;<b>(&nbsp;"+nCondpagCod +"&nbsp;)&nbsp;&nbsp;"+nCondPagDescr+"</b><br>"
cMsg += "Reajuste</b></font>:</pre>"
cMsg += "    </td>"
cMsg += "    <td width='188' height='59' rowspan='2'>"
cMsg += "<font face='Arial' size='1'><b>IPI:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"+TransForm(nTotIpi,"@E 9999,999.99")+"<br>"
cMsg += "ICMS:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"+TransForm(nTotIcms,"@E 9999,999.99")+"<br>"
cMsg += "FRETE:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"+TransForm(nTotFrete,"@E 9999,999.99")+"<br>"
cMsg += "SEGURO:&nbsp;&nbsp;&nbsp;&nbsp;0,00<br></b></font>"
cMsg += "    </td>"
cMsg += "    <td width='195' height='30'>"
cMsg += "      <pre><b><font face='Arial' size='2'>SUB TOTAL:"+TransForm(nTotalNF,"@E 9999,999.99")+"</font></b></pre>"
cMsg += "    </td>"
cMsg += "  </tr>"
cMsg += "  <tr>"
cMsg += "    <td width='195' height='29'>"
cMsg += "      <pre><b><font face='Arial' size='2'>TOTAL:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"+TransForm(nTotalNF+nTotFrete+nTotIpi,"@E 9999,999.99")+"</font></b></pre>"
cMsg += "    </td>"
cMsg += "  </tr>"
cMsg += "   <tr>"
cMsg += "    <td width='723' height='19' colspan='3'>"
cMsg += "      <pre><b><font face='Arial' size='2'>Observações Gerais:</font></b><br>"
cMsg += "<font face='Arial' size='1'><b>&nbsp;-&nbsp;"+_cObs+"</font></b>"
cMsg += "    </td>"
cMsg += "  </tr>"
cMsg += "  <tr>"
cMsg += "    <td width='723' height='19' colspan='3'>"
cMsg += "<pre><font face='Arial' size='1'><b>Solicitamos a V.Sas Pedido de Compra para os materias " 
cMsg += " e ou/ serviços discrimidados conforme os padrões acima estabelecidos:&nbsp;<br>"
cMsg += "- É obrigatório constar o nº e item deste pedido na nota fiscal, sob pena de não ser aceita a mercadoria e/ou serviço.<br>" 
cMsg += "- Não serão aceitas entregas em desconformidade com as condições expressas neste Pedido.<br>"
//dependendo da empresa ele muda a mensagem do pedido    
if  SM0->M0_CODIGO = "01"                                      
cMsg += "- Enviar XML da nota eletronica para nfe@convip.com.br<br>"
else
cMsg += "- Enviar XML da nota eletronica para nfe@quisvi.com.br<br>"
endif

cMsg += " </b></font></pre>"
cMsg += "    </td>"
cMsg += "  </tr>"     

cMsg += "</table>"
cMsg += "</body>"
cMsg += "</html>" 

//EnvEMail() 
StkMail()

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ENVEMAIL ³ Autor ³ Jader Correa          ³ Data ³ 07/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envia e-mail do pedido  para o Fornecedor                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico Convip/Quisvi                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 

static function StkMail()
local cAssinatura := ""
//local cAccount    := "nfe@convip.com.br"
//local cPassword   := "QiMVP6Xu"
//local cServer     := "smtp.convip.com.br"
//local cFrom       := "nfe@convip.com.br" //"compras@naoresponda.com.br"
local cEmail      := _cPara+';'+_cCc+';'
local cAssunto    := cSubject
local cMensagem   := ""
local cAnexos     := "" 
local CRLF        := Chr(13) + Chr(10)   
Private cServer  := Trim(GetMV("MV_RELSERV")) 
Private cUser    := Trim(GetMV("MV_RELACNT")) 
Private cPass    := Trim(GetMV("MV_RELPSW")) 
Private cFrom    := Trim(GetMV("MV_RELFROM"))   // Campo FROM no e-mail.

for nI:=1 to Len(aTarget)
  cAnexos+=aTarget[nI]+";"  
next                 

cAnexos:=Left(cAnexos,Len(cAnexos)-1)

cMensagem := cMsg


if ACSendMail(cUser,cPass,cServer,cFrom,cEmail,cAssunto,cMensagem,cAnexos)   
	MsgInfo("Pedido Enviado com Sucesso!", "ENVIO OK") 
else	
	MsgAlert("A mensagem não pode ser Enviada!", "FALHA NO ENVIO")
	conout("Erro ao enviar o email do pedido "+_cNumPed+" a "+cEmail+". Erro numero: ", FERROR() )

endif 

return

/*/
Static Function EnvEmail()
Local nI        := 1
Local cMensagem := ''
Local CRLF      := Chr(13) + Chr(10)
Local cAnexos:=""
//Local _cUsr  :=U_EmailUser(RetCodUsr()) 
Private cServer := Trim(GetMV("MV_RELSERV")) // Ex: mail.madeiranit.com.br
Private cUser    := Trim(GetMV("MV_RELACNT")) // Ex: workflow@madeiranit.com.br
Private cPass    := Trim(GetMV("MV_RELPSW")) // Ex: madeiranit
Private cFrom    := Trim(GetMV("MV_RELFROM"))   // Campo FROM no e-mail.

For nI:=1 to Len(aTarget)
  cAnexos+=aTarget[nI]+";"  
Next
cAnexos:=Left(cAnexos,Len(cAnexos)-1)
//iif(lCheck1:=.T., _cCc:=_cCc+';'+_cUsr,_cCc:=_cCc) 
cMensagem := 'Encaminhamos a esta conceituosa empresa nosso pedido de Compra abaixo, conforme'+ CRLF+;
			 'seu retorno sobre nossa cotação '+CRLF+CRLF +;
			 'No Aguardo da confirmação de recebimento, bem como condição e data de entrega.'+ CRLF+CRLF+;
			 'Subscrevemos-nos'+CRLF+;
			 'TERMOPAR IMPORT LTDA'+CRLF
//CONNECT SMTP SERVER "smtp.apwinner.com.br" ACCOUNT "marcos-priotto@apwinner.com.br" PASSWORD "priotto"  TIMEOUT 60 RESULT lOk
CONNECT SMTP SERVER cServer ACCOUNT cUser PASSWORD cPass TIMEOUT 60 RESULT lOk
If (lOk)
   SEND MAIL FROM cUser;
               TO "jescosteguy@yahoo.com.br";// _cPara;
               CC _cCc;
              BCC _cCco;
  	      SUBJECT cSubject ;
		     BODY cMensagem + CRLF + cMsg ;
	   ATTACHMENT cAnexos;
           RESULT lOK
   DISCONNECT SMTP SERVER 
Endif 
If (lOk)
   MsgAlert("Pedido Enviado com Sucesso!", "ENVIO OK")
Else
   MsgAlert("A mensagem não pode ser Enviada!", "FALHA NO ENVIO")
Endif
Return
/*/        