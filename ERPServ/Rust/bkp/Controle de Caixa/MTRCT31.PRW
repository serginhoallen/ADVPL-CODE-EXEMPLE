#include "Rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMTRCT31   บAutor  ณPaulo Moreto                    บ Data ณ  27/08/2001 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMontagem de Browse de consulta mensal de orcamento com as opcoes de     บฑฑ
ฑฑบ          ณanalitico ou sintetico                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMetra                                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function MTRCT31()

// Declaracao de variaveis 


// Variaveis tipo array
Private _aStr,_aCpo1
// Variaveis tipo caractere
Private _cFiltro,_cConta,_cDesc,_cTipo,_cMvMascara
// Variaveis para arquivos temporarios
Private _Tmp1,_TmpSZ3,_Tmp1Cdx,_TmpSZ1
// Variaveis tipo numericas
Private _nNivel,_nQtdDigCon,_nI,_nRec

//Pergunta quais os parametros
If !U_MTRCT31A()
   Return
Endif

// Matriz com os campos do arquivo temporario
_aStr1 := {}
Aadd( _aStr1, {"CONTA"  ,"C",10,0} )
Aadd( _aStr1, {"DESCRI" ,"C",50,0} )
Aadd( _aStr1, {"TOTAL"  ,"N",14,2} )
Aadd( _aStr1, {"JANEIRO","N",14,2} )
Aadd( _aStr1, {"FEVEREI","N",14,2} )
Aadd( _aStr1, {"MARCO  ","N",14,2} )
Aadd( _aStr1, {"ABRIL  ","N",14,2} )
Aadd( _aStr1, {"MAIO   ","N",14,2} )
Aadd( _aStr1, {"JUNHO  ","N",14,2} )
Aadd( _aStr1, {"JULHO  ","N",14,2} )
Aadd( _aStr1, {"AGOSTO ","N",14,2} )
Aadd( _aStr1, {"SETEMBR","N",14,2} )
Aadd( _aStr1, {"OUTUBRO","N",14,2} )
Aadd( _aStr1, {"NOVEMBR","N",14,2} )
Aadd( _aStr1, {"DEZEMBR","N",14,2} )
Aadd( _aStr1, {"TIPO"   ,"C",01,0} )
Aadd( _aStr1, {"NIVEL"  ,"C",01,0} )


//Cria arquivo temporario com os campos acima
_Tmp1 := CriaTrab(_aStr1,.t.)

If ! Empty(_Tmp1)
  DbUseArea(.t.,,_Tmp1,"TRB1",.t.,.f.)
EndIf

//Matriz com o nome dos campos do arquivo temporario a serem mostrados no Browse
_aCpo1 := {}

Aadd( _aCpo1, {"CONTA"  ,"Conta"       ,10,0} )
Aadd( _aCpo1, {"DESCRI" ,"Descricao"   ,50,0} )
Aadd( _aCpo1, {"TOTAL"  ,"Total no Ano","@E 9,999,999,999.99"} )
Aadd( _aCpo1, {"JANEIRO","Janeiro"     ,"@E 9,999,999,999.99"} )
Aadd( _aCpo1, {"FEVEREI","Fevereiro"   ,"@E 9,999,999,999.99"} )
Aadd( _aCpo1, {"MARCO  ","Marco"       ,"@E 9,999,999,999.99"} )
Aadd( _aCpo1, {"ABRIL  ","Abril"       ,"@E 9,999,999,999.99"} )
Aadd( _aCpo1, {"MAIO   ","Maio"        ,"@E 9,999,999,999.99"} )
Aadd( _aCpo1, {"JUNHO  ","Junho"       ,"@E 9,999,999,999.99"} )
Aadd( _aCpo1, {"JULHO  ","Julho"       ,"@E 9,999,999,999.99"} )
Aadd( _aCpo1, {"AGOSTO ","Agosto"      ,"@E 9,999,999,999.99"} )
Aadd( _aCpo1, {"SETEMBR","Setembro"    ,"@E 9,999,999,999.99"} )
Aadd( _aCpo1, {"OUTUBRO","Outubro"     ,"@E 9,999,999,999.99"} )
Aadd( _aCpo1, {"NOVEMBR","Novembro"    ,"@E 9,999,999,999.99"} )
Aadd( _aCpo1, {"DEZEMBR","Dezembro"    ,"@E 9,999,999,999.99"} )

   
DbSelectArea("SZ3")
DbSetOrder(1)

//Filtra e indexa tabela de orcamentos de acordo com parametros def pelo usuario
_TmpSZ3 := CriaTrab(,.f.)
_cFiltro:= "Z3_EXERCIC == mv_par01 .And. Z3_CODIGO >= mv_par02 .And. Z3_CODIGO <= mv_par03"
IndRegua("SZ3",_TmpSZ3,"Z3_CODIGO+Dtos(Z3_PERIODO)",,_cFiltro,"Organizando Registros...")

DbSelectArea("SZ3")
DbGotop()

DbSelectArea("TRB1")
//Criacao de indice teporario para organizacao da tabela
_Tmp1Cdx := CriaTrab(,.f.)
IndRegua("TRB1",_Tmp1Cdx,"CONTA",,,"Organizando Registros...")

DbSelectArea("SZ1")
DbSetOrder(1)

//Filtra e indexa tabela de contas de acordo com parametros def pelo usuario
_TmpSZ1 := CriaTrab(,.f.)
_cFiltro:= "Z1_CODIGO >= mv_par02 .And. Z1_CODIGO <= mv_par03 "
IndRegua("SZ1",_TmpSZ1,"Z1_CODIGO",,_cFiltro,"")

DbSelectArea("SZ1")
DbGotop()

//Monta regua de processamento
_nRec := 0

DbEval({|| _nrec := _nrec + 1  })

Processa({|| MTRCT31D()})

//Criacao de indice teporario para organizacao da tabela
DbSelectArea("TRB1")
_Tmp1Cdx := CriaTrab(,.f.)
IndRegua("TRB1",_Tmp1Cdx,"CONTA",,,"Organizando Registros...")

//Posiciona no primeiro registro do temporario
DbSelectArea("TRB1")
DbGotop()

//Montagem de Browse para interface com o usuario
@ 074,009 To 500,791 Dialog oDlgMTRCT31 Title OemToAnsi("Orcamento ")
@ 020,002 To 210,390
@ 003,275 Button OemToAnsi("Pesquisar") Size 35,12 Action MTRCT31B()
@ 002,315 BmpButton Type 6 Action MTRCT31C()
@ 002,350 BmpButton Type 1 Action Close(oDlgMTRCT31)
@ 024,004 To 208,388 Browse "TRB1" Fields _aCpo1 Object oMTRCT31
Activate Dialog oDlgMTRCT31 Centered

//Deleta Arquivo/Indice temporarios
DbSelectArea("TRB1")
DbCloseArea()
Ferase(_Tmp1Cdx+OrdBagExt())
Ferase(_Tmp1+".Dbf")

//Deleta indice temporario e restaura ordem original da tabela
DbSelectArea("SZ3")
Ferase(_TmpSZ3+OrdBagExt())
RetIndex("SZ3")

//Deleta indice temporario e restaura ordem original da tabela
DbSelectArea("SZ1")
Ferase(_TmpSZ1+OrdBagExt())
RetIndex("SZ1")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMTRCT31B  บAutor  ณPaulo Moreto        บ Data ณ  30/08/2001 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa de conta em cima de tabela temporaria              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMetra                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MTRCT31B()

DbSelectArea("SZ1")
DbSetOrder(1)
aXPesqui()
DbSelectArea("TRB1")
DbSeek(SZ1->Z1_CODIGO,.t.)
oMTRCT31:Obrowse:Refresh()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMTRCT31C  บAutor  ณPaulo Moreto        บ Data ณ  30/08/2001 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMontagem de relatorio de valores orcados dentro do ano      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMetra                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MTRCT31C()

Local  oFont, oFont1, oFont3, oFont5,oFont7 ,oFont9, oPrn, cCode
Local  nHeight, nSedex, nLin, nX , nTotal
Local  lBold, lUnderL, lPixel, lPrint

nSedex := 1
nHeigh := 8
lBold  := .f.
lUnderL:= .f.
lPixel := .t.
lPrint := .f.
nLin   := 3000                             

oFont  := TFont():New("Arial",,nHeight,,lBold,,,,,lUnderL)
oFont5 := TFont():New("Arial",,10,,.f.,,,,,.f.)
oFont9 := TFont():New("Times New Roman",,07,,.f.,,,,,.f.)
oFont10:= TFont():New("Times New Roman",,07,,.t.,,,,,.f.)
oFont7 := TFont():New("Times New Roman",,07,,.t.,,,,,.f.)
oFont1 := TFont():New("Times New Roman",,10,,.t.,,,,,.f.)
oFont3 := TFont():New("Times New Roman",,12,,.t.,,,,,.f.)
oFont4 := TFont():New("Times New Roman",,09,,.t.,,,,,.f.)
oPrn   := TMSPrinter():New("Or็amento Mensal")
// Define formato da pagina - LandScape
oPrn:SetLandscape()


DbSelectarea("TRB1")
DbGotop()

DbSelectArea("TRB1")
If RecCount() < 1
   MsgBox("Nao ha relatorio para exibir!","A T E N C A O","ALERT")
   Return
Endif

While !Eof()

  If nLin > 2120                   
  
    oPrn:EndPage()
    oPrn:StartPage()
    nLin:= 0
    nX  := 0
    
    nLin += 50
    
    cBitMap := "lgmetra.bmp"
    oPrn:Box(050,050,150,3200)
    oPrn:SayBitmap(060,060,cBitMap,150,080) 
    oPrn:Say(75,1200, "Or็amento Mensal "+Iif(Mv_par04==1,"Analํtico","Sint้tico")+" Exercํcio "+Mv_par01,oFont3,50)
    
    nLin += 100
        
    oPrn:Box(200, 050,350,3200)
    oPrn:Say(270,0680,"Total"    ,oFont10,50)
    oPrn:Say(235,0830,"Previsto" ,oFont10,50)        
    oPrn:Say(270,0830,"Jan"+"/"+mv_par01  ,oFont10,50) 
    oPrn:Say(235,1030,"Previsto" ,oFont10,50)        
    oPrn:Say(270,1030,"Fev"+"/"+mv_par01,oFont10,50)
    oPrn:Say(235,1230,"Previsto" ,oFont10,50)        
    oPrn:Say(270,1230,"Mar"+"/"+mv_par01,oFont10,50)
    oPrn:Say(235,1430,"Previsto" ,oFont10,50)        
    oPrn:Say(270,1430,"Abr"+"/"+mv_par01,oFont10,50)   
    oPrn:Say(235,1630,"Previsto" ,oFont10,50)        
    oPrn:Say(270,1630,"Mai"+"/"+mv_par01,oFont10,50) 
    oPrn:Say(235,1830,"Previsto" ,oFont10,50)        
    oPrn:Say(270,1830,"Jun"+"/"+mv_par01,oFont10,50)
    oPrn:Say(235,2030,"Previsto" ,oFont10,50)        
    oPrn:Say(270,2030,"Jul"+"/"+mv_par01,oFont10,50) 
    oPrn:Say(235,2230,"Previsto" ,oFont10,50)        
    oPrn:Say(270,2230,"Ago"+"/"+mv_par01,oFont10,50)  
    oPrn:Say(235,2430,"Previsto" ,oFont10,50)        
    oPrn:Say(270,2430,"Set"+"/"+mv_par01,oFont10,50) 
    oPrn:Say(235,2630,"Previsto" ,oFont10,50)        
    oPrn:Say(270,2630,"Out"+"/"+mv_par01,oFont10,50) 
    oPrn:Say(235,2830,"Previsto" ,oFont10,50)        
    oPrn:Say(270,2830,"Nov"+"/"+mv_par01,oFont10,50) 
    oPrn:Say(235,3030,"Previsto" ,oFont10,50)        
    oPrn:Say(270,3030,"Dez"+"/"+mv_par01,oFont10,50)
    
    nLin += 180
 
  EndIf 

  nLin+=40
  // Se conta de nivel 1 desenha linha de separacao
  If Len(Trim(TRB1->CONTA)) == 1
     nLin+=20
     oPrn:Line(nLin,050,nLin,3200)
     nLin+=10
  Endif
  
  If Len(Trim(TRB1->CONTA)) == 1
    oPrn:Say(nLin, 50, SubStr(TRB1->CONTA,1,9)+" - "+Trim(TRB1->DESCRI),oFont1, 50)
  Else
    // Verifica se conta analitica e totalizadora - negrito
    If Mv_par04 == 1 .and. TRB1->TIPO == "T"
       oPrn:Say(nLin, 50, SubStr(TRB1->CONTA,1,9)+" - "+Substr(TRB1->DESCRI,1,25),oFont7, 50)
    Endif
    // Normal
    If TRB1->TIPO == "N"
       oPrn:Say(nLin, 50, SubStr(TRB1->CONTA,1,9)+" - "+Substr(TRB1->DESCRI,1,25),oFont9, 50)
    Endif
    // Sintetica - normal
    If Mv_par04 == 2 
       oPrn:Say(nLin, 50, SubStr(TRB1->CONTA,1,9)+" - "+Substr(TRB1->DESCRI,1,25),oFont9, 50)
    Endif
    
  EndIf  
  
  // Verifica se analitico e conta totalizadora - negrito
  If Mv_par04 == 1 .and. TRB1->TIPO == "T"
     oPrn:Say(nLin, 0550, Transform(TRB1->TOTAL  ,"@E 99,999,999,999.99" ),oFont7,50)
     oPrn:Say(nLin, 0750, Transform(TRB1->JANEIRO,"@E  9,999,999,999.99" ),oFont7,50)
     oPrn:Say(nLin, 0950, Transform(TRB1->FEVEREI,"@E  9,999,999,999.99" ),oFont7,50)
     oPrn:Say(nLin, 1150, Transform(TRB1->MARCO  ,"@E  9,999,999,999.99" ),oFont7,50)
     oPrn:Say(nLin, 1350, Transform(TRB1->ABRIL  ,"@E  9,999,999,999.99" ),oFont7,50)
     oPrn:Say(nLin, 1550, Transform(TRB1->MAIO   ,"@E  9,999,999,999.99" ),oFont7,50)
     oPrn:Say(nLin, 1750, Transform(TRB1->JUNHO  ,"@E  9,999,999,999.99" ),oFont7,50)
     oPrn:Say(nLin, 1950, Transform(TRB1->JULHO  ,"@E  9,999,999,999.99" ),oFont7,50)
     oPrn:Say(nLin, 2150, Transform(TRB1->AGOSTO ,"@E  9,999,999,999.99" ),oFont7,50)
     oPrn:Say(nLin, 2350, Transform(TRB1->SETEMBR,"@E  9,999,999,999.99" ),oFont7,50)
     oPrn:Say(nLin, 2550, Transform(TRB1->OUTUBRO,"@E  9,999,999,999.99" ),oFont7,50)
     oPrn:Say(nLin, 2750, Transform(TRB1->NOVEMBR,"@E  9,999,999,999.99" ),oFont7,50)
     oPrn:Say(nLin, 2950, Transform(TRB1->DEZEMBR,"@E  9,999,999,999.99" ),oFont7,50)
  Endif
  
// Verifica se sintetico e conta de nivel 1 - negrito
  If Mv_par04 == 2 .and. TRB1->NIVEL == "1"
     oPrn:Say(nLin, 0550, Transform(TRB1->TOTAL  ,"@E 99,999,999,999" ),oFont7,50)
     oPrn:Say(nLin, 0750, Transform(TRB1->JANEIRO,"@E  9,999,999,999" ),oFont7,50)
     oPrn:Say(nLin, 0950, Transform(TRB1->FEVEREI,"@E  9,999,999,999" ),oFont7,50)
     oPrn:Say(nLin, 1150, Transform(TRB1->MARCO  ,"@E  9,999,999,999" ),oFont7,50)
     oPrn:Say(nLin, 1350, Transform(TRB1->ABRIL  ,"@E  9,999,999,999" ),oFont7,50)
     oPrn:Say(nLin, 1550, Transform(TRB1->MAIO   ,"@E  9,999,999,999" ),oFont7,50)
     oPrn:Say(nLin, 1750, Transform(TRB1->JUNHO  ,"@E  9,999,999,999" ),oFont7,50)
     oPrn:Say(nLin, 1950, Transform(TRB1->JULHO  ,"@E  9,999,999,999" ),oFont7,50)
     oPrn:Say(nLin, 2150, Transform(TRB1->AGOSTO ,"@E  9,999,999,999" ),oFont7,50)
     oPrn:Say(nLin, 2350, Transform(TRB1->SETEMBR,"@E  9,999,999,999" ),oFont7,50)
     oPrn:Say(nLin, 2550, Transform(TRB1->OUTUBRO,"@E  9,999,999,999" ),oFont7,50)
     oPrn:Say(nLin, 2750, Transform(TRB1->NOVEMBR,"@E  9,999,999,999" ),oFont7,50)
     oPrn:Say(nLin, 2950, Transform(TRB1->DEZEMBR,"@E  9,999,999,999" ),oFont7,50)
  Endif

  // Verifica se analitico e conta normal - normal
  If Mv_par04 == 1 .and. TRB1->TIPO <> "T"
     oPrn:Say(nLin, 0550, Transform(TRB1->TOTAL  ,"@E 99,999,999,999.99" ),oFont9,50)
     oPrn:Say(nLin, 0750, Transform(TRB1->JANEIRO,"@E  9,999,999,999.99" ),oFont9,50)
     oPrn:Say(nLin, 0950, Transform(TRB1->FEVEREI,"@E  9,999,999,999.99" ),oFont9,50)
     oPrn:Say(nLin, 1150, Transform(TRB1->MARCO  ,"@E  9,999,999,999.99" ),oFont9,50)
     oPrn:Say(nLin, 1350, Transform(TRB1->ABRIL  ,"@E  9,999,999,999.99" ),oFont9,50)
     oPrn:Say(nLin, 1550, Transform(TRB1->MAIO   ,"@E  9,999,999,999.99" ),oFont9,50)
     oPrn:Say(nLin, 1750, Transform(TRB1->JUNHO  ,"@E  9,999,999,999.99" ),oFont9,50)
     oPrn:Say(nLin, 1950, Transform(TRB1->JULHO  ,"@E  9,999,999,999.99" ),oFont9,50)
     oPrn:Say(nLin, 2150, Transform(TRB1->AGOSTO ,"@E  9,999,999,999.99" ),oFont9,50)
     oPrn:Say(nLin, 2350, Transform(TRB1->SETEMBR,"@E  9,999,999,999.99" ),oFont9,50)
     oPrn:Say(nLin, 2550, Transform(TRB1->OUTUBRO,"@E  9,999,999,999.99" ),oFont9,50)
     oPrn:Say(nLin, 2750, Transform(TRB1->NOVEMBR,"@E  9,999,999,999.99" ),oFont9,50)
     oPrn:Say(nLin, 2950, Transform(TRB1->DEZEMBR,"@E  9,999,999,999.99" ),oFont9,50)
  Endif
 
  // Verifica se sintetico e conta nivel maior que 1 - normal                                                                              
  If Mv_par04 == 2 .and. TRB1->NIVEL <> "1"
     oPrn:Say(nLin, 0550, Transform(TRB1->TOTAL  ,"@E 99,999,999,999" ),oFont9,50)
     oPrn:Say(nLin, 0750, Transform(TRB1->JANEIRO,"@E  9,999,999,999" ),oFont9,50)
     oPrn:Say(nLin, 0950, Transform(TRB1->FEVEREI,"@E  9,999,999,999" ),oFont9,50)
     oPrn:Say(nLin, 1150, Transform(TRB1->MARCO  ,"@E  9,999,999,999" ),oFont9,50)
     oPrn:Say(nLin, 1350, Transform(TRB1->ABRIL  ,"@E  9,999,999,999" ),oFont9,50)
     oPrn:Say(nLin, 1550, Transform(TRB1->MAIO   ,"@E  9,999,999,999" ),oFont9,50)
     oPrn:Say(nLin, 1750, Transform(TRB1->JUNHO  ,"@E  9,999,999,999" ),oFont9,50)
     oPrn:Say(nLin, 1950, Transform(TRB1->JULHO  ,"@E  9,999,999,999" ),oFont9,50)
     oPrn:Say(nLin, 2150, Transform(TRB1->AGOSTO ,"@E  9,999,999,999" ),oFont9,50)
     oPrn:Say(nLin, 2350, Transform(TRB1->SETEMBR,"@E  9,999,999,999" ),oFont9,50)
     oPrn:Say(nLin, 2550, Transform(TRB1->OUTUBRO,"@E  9,999,999,999" ),oFont9,50)
     oPrn:Say(nLin, 2750, Transform(TRB1->NOVEMBR,"@E  9,999,999,999" ),oFont9,50)
     oPrn:Say(nLin, 2950, Transform(TRB1->DEZEMBR,"@E  9,999,999,999" ),oFont9,50)
  Endif
  
  If Len(Trim(TRB1->CONTA)) == 1
     nLin+=40
     oPrn:Line(nLin,050,nLin,3200)
  Endif
  
  DbSelectArea("TRB1")
  DbSkip()
  
EndDo

// Exibe spool de impressao
oPrn:Preview()

DbSelectArea("TRB1")
DbGotop()

oMTRCT31:Obrowse:Refresh()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMTRCT31D  บAutor  ณPaulo Moreto        บ Data ณ  16/10/2001 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMontagem do arquivo temporario base do browse apresentado   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMetra                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MTRCT31D()

DbSelectArea("SZ1")
DbGotop()

ProcRegua(_nRec)

While !Eof()   

   _cTipo := SZ1->Z1_TIPO
   
   //Verifica se a conta e totalizadora ou normal para atender o parametro de 
   //consulta Analitica ou Sintetica
   //Analitico -> Todas os tipos de contas
   //Sintetico -> So contas Normais
   If mv_par04 == 2
      If _cTipo == "N"
         DbSelectArea("SZ1")
         DbSkip()
         IncProc()
         Loop
      Endif   
   Endif  
   
   _nNivel := Val(SZ1->Z1_NIVEL)
   _cConta := Alltrim(SZ1->Z1_CODIGO)
   _cDesc  := Iif(_nNivel == 1,SZ1->Z1_DESC,Space(_nNivel)+SZ1->Z1_DESC)
   
   DbSelectArea("SZ3") 
   DbGoTop()
    
   //Verifica a formatacao da mascara em parametro pre-definido no SIGACFG
   _cMvMascara := GetMv("MTR_MASC")
   _nQtdDigCon := 0

   //Acumula em variavel a quntidade de digitos da conta em questao
   For _nI := 1 To _nNivel
       _nQtdDigCon += Val(Substr(_cMvMascara,_nNivel,1)) 
   Next _nI
                              
   //Totaliza saldos de contas de acordo com o nivel de conta
   //e valores para cada mes
   While SZ3->Z3_EXERCIC == mv_par01 .And. !Eof()
      
      If Substr(SZ3->Z3_CODIGO,1,_nQtdDigCon) <> _cConta
         DbSelectArea("SZ3") 
         Dbskip()
         Loop
      Endif
   
      DbSelectArea("TRB1")
   
      If DbSeek(_cConta)
         
         //Se ja existirem valores gravados para a conta
         If RecLock("TRB1",.f.)
            TRB1->TOTAL    += SZ3->Z3_VLORCAD
            If Month(SZ3->Z3_PERIODO) == 1
               If _cTipo == "T"
                  TRB1->JANEIRO += SZ3->Z3_VLORCAD
               Else   
                  TRB1->JANEIRO := SZ3->Z3_VLORCAD
               Endif
            ElseIf Month(SZ3->Z3_PERIODO) == 2
      		   If _cTipo == "T"
        		  TRB1->FEVEREI += SZ3->Z3_VLORCAD
               Else
                  TRB1->FEVEREI := SZ3->Z3_VLORCAD
               Endif   
            ElseIf Month(SZ3->Z3_PERIODO) == 3      
      		   If _cTipo == "T"   
      		      TRB1->MARCO += SZ3->Z3_VLORCAD
      		   Else   
      		      TRB1->MARCO := SZ3->Z3_VLORCAD
               Endif
            ElseIf Month(SZ3->Z3_PERIODO) == 4      
		       If _cTipo == "T"
		          TRB1->ABRIL += SZ3->Z3_VLORCAD
		       Else  
		          TRB1->ABRIL :=SZ3->Z3_VLORCAD
               Endif
            ElseIf Month(SZ3->Z3_PERIODO) == 5      
      		   If _cTipo == "T"
      		      TRB1->MAIO += SZ3->Z3_VLORCAD
      		   Else   
      		      TRB1->MAIO := SZ3->Z3_VLORCAD
               Endif
            ElseIf Month(SZ3->Z3_PERIODO) == 6      
      		   If _cTipo == "T"
                  TRB1->JUNHO += SZ3->Z3_VLORCAD      		      
               Else 
                  TRB1->JUNHO := SZ3->Z3_VLORCAD
               Endif
            ElseIf Month(SZ3->Z3_PERIODO) == 7      
      		   If _cTipo == "T"
        		  TRB1->JULHO += SZ3->Z3_VLORCAD
      		   Else
      		      TRB1->JULHO := SZ3->Z3_VLORCAD
               Endif
            ElseIf Month(SZ3->Z3_PERIODO) == 8      
      		   If _cTipo == "T"
      		      TRB1->AGOSTO += SZ3->Z3_VLORCAD
      		   Else
      		      TRB1->AGOSTO := SZ3->Z3_VLORCAD
               Endif
            ElseIf Month(SZ3->Z3_PERIODO) == 9      
      		   If _cTipo == "T"
      		      TRB1->SETEMBR += SZ3->Z3_VLORCAD
      		   Else 
      		      TRB1->SETEMBR := SZ3->Z3_VLORCAD
               Endif
            ElseIf Month(SZ3->Z3_PERIODO) == 10     
      		   If _cTipo == "T"
      		      TRB1->OUTUBRO += SZ3->Z3_VLORCAD
      		   Else   
      		      TRB1->OUTUBRO := SZ3->Z3_VLORCAD
               Endif
            ElseIf Month(SZ3->Z3_PERIODO) == 11     
      		   If _cTipo == "T"
      		      TRB1->NOVEMBR += SZ3->Z3_VLORCAD
      		   Else 
      		      TRB1->NOVEMBR := SZ3->Z3_VLORCAD
               Endif
            ElseIf Month(SZ3->Z3_PERIODO) == 12     
      		   If _cTipo == "T"
      		      TRB1->DEZEMBR += SZ3->Z3_VLORCAD
      		   Else   
      		      TRB1->DEZEMBR := SZ3->Z3_VLORCAD
               Endif
            Endif
            MsUnlock()
         Endif
   
      Else
         
         //Se for o primeiro valor para a conta
         If RecLock("TRB1",.t.)
            TRB1->CONTA    := _cConta
            TRB1->DESCRI   := _cDesc
            TRB1->TIPO     := _cTipo     
            TRB1->NIVEL    := SZ1->Z1_NIVEL 
            TRB1->TOTAL    += SZ3->Z3_VLORCAD
            If Month(SZ3->Z3_PERIODO) == 1
               TRB1->JANEIRO :=SZ3->Z3_VLORCAD
            ElseIf Month(SZ3->Z3_PERIODO) == 2
      		   TRB1->FEVEREI :=SZ3->Z3_VLORCAD
            ElseIf Month(SZ3->Z3_PERIODO) == 3      
      		   TRB1->MARCO  :=SZ3->Z3_VLORCAD
            ElseIf Month(SZ3->Z3_PERIODO) == 4      
		       TRB1->ABRIL  :=SZ3->Z3_VLORCAD
            ElseIf Month(SZ3->Z3_PERIODO) == 5      
      		   TRB1->MAIO   :=SZ3->Z3_VLORCAD
            ElseIf Month(SZ3->Z3_PERIODO) == 6      
      		   TRB1->JUNHO  :=SZ3->Z3_VLORCAD
            ElseIf Month(SZ3->Z3_PERIODO) == 7      
      		   TRB1->JULHO  :=SZ3->Z3_VLORCAD
            ElseIf Month(SZ3->Z3_PERIODO) == 8      
      		   TRB1->AGOSTO :=SZ3->Z3_VLORCAD
            ElseIf Month(SZ3->Z3_PERIODO) == 9      
      		   TRB1->SETEMBR:=SZ3->Z3_VLORCAD
            ElseIf Month(SZ3->Z3_PERIODO) == 10     
      		   TRB1->OUTUBRO:=SZ3->Z3_VLORCAD
            ElseIf Month(SZ3->Z3_PERIODO) == 11     
      		   TRB1->NOVEMBR:=SZ3->Z3_VLORCAD
            ElseIf Month(SZ3->Z3_PERIODO) == 12     
      		   TRB1->DEZEMBR:=SZ3->Z3_VLORCAD
            Endif
            MsUnlock()
         Endif
      
      Endif
      //Posiciona no proximo registro de orcamento
      DbSelectArea("SZ3")
      DbSkip()
   
   EndDo
   //Posiciona no proximo registro de conta
   DbSelectArea("SZ1")
   DbSkip()
   //Alimenta regua de processamento
   IncProc()
EndDo                            

Return
