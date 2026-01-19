#Include 'Protheus.ch'

//***************************************
User Function MA650BUT()
   //Não declarar o array aRotina
   //Adiciona um novo item no menu principal do MATA650
   AAdd(aRotina,{'Gera Lantek','u_ExpLntk()',0,5 })
Return aRotina
//***************************************
User function ExpLntk
   local cDirDest:=""
   cDirDest:=cGetFile('*.XML' , 'Exportar Arquivo Para Lantek ? OS: '+sc2->c2_num, 1, 'C:\', .F., GETF_LOCALHARD+GETF_RETDIRECTORY+GETF_NETWORKDRIVE)
   If !empty(cDirDest)
      u_lantek(sc2->c2_num, sc2->c2_item, sc2->c2_sequen, cDirDest)
   Endif
return
//***************************************
user function lantek(cC2Num, cC2Item, cC2Sequen, cDir)
   local aLtkArea   := getarea()
   local cFilSC2    := xFilial("SC2")
   local cFilSG2    := xFilial("SG2")
   local cArqLtk    := "LNTKOS"+alltrim(cC2Num)
   local aLantek    := {}
   local nHandle    := 0
   local nn         := 0 
   DEFAULT cC2Num   := sc2->c2_num
   DEFAULT cC2Item  := SC2->C2_ITEM
   DEFAULT cC2Sequen:= SC2->C2_SEQUEN
   DEFAULT cDir     := "c:\temp\"
   cArqLtk:=cArqLtk+"_"+dtos(date())+strtran(time(),":","")+".xml"
   cArqLtk:=cDir+cArqLtk
   dbselectarea("SC2")
   dbsetorder(1)  // filial+num+item+sequen
   dbseek(cFilSc2+cC2Num)
   if !found()
      restarea(aLtkArea)   
      return
   endif
   do while !eof() .and. cFilSC2==sc2->c2_filial .and. cC2Num==SC2->c2_num
      dbselectarea("SG2")
      dbsetorder(1)  // filial+produto
      dbseek(cFilSG2+sc2->c2_produto)
      do while !eof() .and. cFilSG2+sc2->c2_produto==sg2->g2_filial+sg2->g2_produto
         if sg2->g2_recurso=='200   '
            aadd(aLantek,{sc2->c2_num+sc2->C2_ITEM+sc2->C2_SEQUEN, sc2->c2_produto, sc2->c2_quant})
         endif
         dbskip()
      enddo
      dbselectarea("SC2")
      dbskip() 
   enddo
   //
   nHandle := FCreate(cArqLtk) 
   if nHandle<=0
      if !isblind()
         msgalert(cArqLtk,"1-Erro ao Criar arquivo")
      endif   
      conout("1-Falha ao gerar arquivo "+cArqLtk)
      restarea(aLtkArea)
      RETURN
   endif            
   //
   cC5Num   :='NumPed'
   cB1Desc  :='Descricao da peca'
   cA1NReduz:='Nome do Cliente'
   //
   FWrite(nHandle,"<DATAEX>")	
   for nn:=1 to len(aLantek)
      //fldTypes   //  10 =Boolean  20 =Text  70 =Enumerated  80 =Whole  100 =Double  120 =Date (yyyymmdd)
      FWrite(nHandle,'<COMMAND TblRef="MANUFACTURING" Name="IMPORT">')
      FWrite(nHandle,'<FIELD FldRef="CreationDate" FldValue="'+dtos(date())+time()+'" FldType="20"/>')
      FWrite(nHandle,'<FIELD FldRef="DeliveryDate" FldValue="'+dtos(date())+time()+'" FldType="120"/>')
      FWrite(nHandle,'<FIELD FldRef="SaleOrder" FldValue="'+cC5Num+'" FldType="20"/>')
      FWrite(nHandle,'<FIELD FldRef="Quantity" FldValue="'+alltrim(str(aLantek[nn,3],10,3))+'" FldType="20"/>')
      FWrite(nHandle,'<FIELD FldRef="Description" FldValue="'+cB1Desc+'" FldType="20"/>')
      FWrite(nHandle,'<FIELD FldRef="Reference" FldValue="'+aLantek[nn,1]+'" FldType="20"/>')
      FWrite(nHandle,'<FIELD FldRef="Priority" FldValue="0" FldType="80"/>')
      FWrite(nHandle,'<FIELD FldRef="Product" FldValue="'+aLantek[nn,2]+'" FldType="20"/>')
      FWrite(nHandle,'<FIELD FldRef="Customer" FldValue="'+cA1NReduz+'" FldType="20"/>')
      FWrite(nHandle,'<FIELD FldRef="OrdRef" FldValue="'+aLantek[nn,1]+'" FldType="20"/>')
      FWrite(nHandle,'</COMMAND>')
   next
   FWrite(nHandle,"</DATAEX>")	
   FCLOSE( nHandle )
   if file(cArqLtk)
      if !isblind()
         alert("Aruivo gerado com sucesso !")
      endif
   else
      if !isblind()
         msgalert(cArqLtk,"2-Erro ao Criar arquivo")
      endif   
      conout("2-Falha ao gerar arquivo "+cArqLtk)
   endif   
   restarea(aLtkArea)
return   
//***************************************
