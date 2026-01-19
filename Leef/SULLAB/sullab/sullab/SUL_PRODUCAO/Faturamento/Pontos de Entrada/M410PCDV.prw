
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH" 

User Function M410PCDV()
   //  PONTO EXECUTADO NO RETORNO DO PEDIDO - VERIFICA ITEM A ITEM PARA O PEDIDO.
   Local _InfProd := ""
   Local crLF := chr(13)+ chr(10)
   local oNewDialog
   Local QTD_DEV := 0
   Local _cLote := ""
   Local _cArmazem := ""
   Local nopcao := 0
   LOCAL pc6entreg := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_ENTREG" }) // 20
   LOCAL pc6qtdven := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_QTDVEN" }) // 4
   LOCAL pc6produto:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_PRODUTO" }) // 2
   LOCAL pc6descri := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_DESCRI" }) // 3
   LOCAL pc6prcven := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_PRCVEN" }) // 5
   LOCAL pc6valor  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_VALOR" }) // 6
   LOCAL pc6local  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_LOCAL" }) // 15
   M->C6_PRIORI := M->C5_PRIORI
   _cLote  := Dtoc(aCols[Len(aCols),pc6entreg]) //#28043, item #19. - Ketelen/Machado - Leef em 18/02/2022
   _cArmazem:= aCols[Len(aCols),pc6local]
   _InfProd := "Deseja Retornar Codigo :" + aCols[Len(aCols),pc6produto] + crLF +;
                                         aCols[Len(aCols),pc6descri] + crLF +;
                                         " Qtd : " + str(aCols[Len(aCols),pc6qtdven],6) + crLF +; 
                                         " Lote: " + _cLote  + crLF +; 
                                         " Arm : " + _cArmazem + crLF
   if !MSGYESNO(_InfProd ,"Retorno / Devolução de Compras")
      aCols[Len(aCols),len(aHeader)+1] := .T.  // Se a Linha Não Estiver Deletada Prossegue  
      aDel(aCols,len(aCols)) 
      aSize(aCols,len(aCols)-1)    
   else
      /// Perguntar a A qtd.   
      QTD_DEV := aCols[Len(aCols),pc6qtdven]
      DEFINE MSDIALOG oNewDialog TITLE 'QUANTIDADE A DEVOLVER -> ' + aCols[Len(aCols),pc6produto]  FROM 000, 000  TO 260, 600 COLORS 0, 16777215 PIXEL
      @ 010,010 SAY aCols[Len(aCols),pc6descri] OF oNewDialog PIXEL SIZE 100,009
      @ 020,010 SAY 'Qtd Nota      : ' + str(aCols[Len(aCols),pc6qtdven],6) + " / Lote: " + _cLote + " / Arm:" + _cArmazem OF oNewDialog PIXEL SIZE 060,009
      @ 030,010 SAY 'Qtd Devolução : ' OF oNewDialog PIXEL SIZE 060,009
      @ 030,070 MSGET QTD_DEV PICTURE PesqPict('SC6','C6_QTDVEN') OF oNewDialog PIXEL SIZE 040,009
      @ 040,010 BUTTON '&Cancela' SIZE 55 ,15 ACTION  oNewDialog:End() Of oNewDialog PIXEL
      @ 040,070 BUTTON '&Grava' SIZE 35 ,15 ACTION  (nopcao := 1, oNewDialog:End()) Of oNewDialog PIXEL
      ACTIVATE MSDIALOG oNewDialog CENTERED
      if nopcao =1 
         aCols[Len(aCols),pc6qtdven] := QTD_DEV
         aCols[Len(aCols),pc6valor] := (QTD_DEV * aCols[Len(aCols),pc6prcven])
      endif
   endif
return(nil)

