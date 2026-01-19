//{IX} ================================================================================
//{IX} 000023 = User Function PNM80GRV()
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
///*
//Edson Silva   - Leef Tecnologia - 17/07/19 - adequação IPS
//Paulo Machado - Leef Tecnologia - 17/07/19 - adequação IPS
//------> gravar verbas de horas extras 50, 80% e 80% Comissionado em verbas separadas
//
//Leef - 05/05/2022 - Alteração para Medilife.
//Objetivo: Apurar se o saldo entre o crédito e o débito é positivo e gravar nas verbas de Proventos, se saldo
//entre crédito e o débito for negativo gravar na verba de desconto:
//Ponto de entrada: PNM80GRV - Módulo: SIGAPON - Rotina: PONM080 / Fechamento Banco de Horas
//
//Parâmetros: cEveProv : Evento de Provento do Banco de Horas
//cEveDesc : Evento de Desconto do Banco de Horas
//aSPI     : Array com os Valores do Banco de Horas
//aDelSPI  : Array com os Registros a serem Baixados
//dDataGrv : Data Para a Gravacao dos Valores nos Resultados
//cEveResc : Evento de Base para total de meses do B.Horas na Rescisão
//*/

User Function PNM80GRV()

   Local aSaveArea 	:= GetArea()
   Local lRet      	:= .F.

   Local cEveProv  	:= Paramixb[ 1 ]
   Local cEveDesc  	:= Paramixb[ 2 ]
   Local aSPI      	:= Paramixb[ 3 ]
   Local aDelSPI   	:= Paramixb[ 4 ]
   Local dDataGrv  	:= Paramixb[ 5 ]
   Local cEveResc  	:= Paramixb[ 6 ]

   Local aSPIAux	:= aClone( aSPI )
   Local aMesesBh	:= {} // Meses que funcionario teve Banco de Horas.
   Local bAsCan		:= { || NIL }
   Local cFilMat	:= SRA->( RA_FILIAL + RA_MAT )
   Local cMsgErr	:= ""
   Local lAddNew	:= .F.
   Local nPos		:= 0.00
   Local nX			:= 0.00
   Local nLenX		:= 0.00
   Local nTotMes	:= 0 // Total de Competencias do Banco de horas para rescisao
   Local aTemp		:= {}
   Local aItem		:= {}
   Local nValC50	:= 0
   Local nValC80	:= 0
   Local nValC8C	:= 0
   Local nValDeb 	:= 0
   Local cvb50   	:=""
   Local cvb80   	:=""
   Local cvb8C   	:=""
   Local cvbdeb  	:=""
   Local adados  	:={}     

   private filspb	:=xFilial("SPB")

      // Tratamento padrão para os registros do SPI contidos no array aSPI
   aSPI := {}

   cEveProv := AllTrim( PosSP9( cEveProv, SRA->RA_FILIAL, "P9_CODFOL", 1 ) )
   cEveDesc := AllTrim( PosSP9( cEveDesc, SRA->RA_FILIAL, "P9_CODFOL", 1 ) )
   cEveResc := AllTrim( PosSP9( cEveResc, SRA->RA_FILIAL, "P9_CODFOL", 1 ) )
   
   IF !Empty( cEveProv ) .and. !Empty( cEveDesc ) .and. cEveProv != "@" .and. cEveDesc != "@"

      bAsCan := { |x| x[5] == aDelSPI[ nX ] }

      nLenX := Len( aDelSPI )

      For nX := 1 To nLenX
         If ( nPos := aScan( aSPIAux, bAsCan ) ) > 0.00
            aAdd( aSPI, aClone( aSPIAux[ nPos ] ) )
         EndIf
      Next nX

      aSPIAux := aClone( aSPI ) ; aSPI := {}

      bAsCan := { |x| x[3] + If( x[4] == "3", "1", x[4] ) == aSPIAux[ nX, 3 ] + If( aSPIAux[ nX, 4 ] == "3" , "1" , aSPIAux[ nX, 4 ] ) .and. x[1]==aSPIAux[ nX, 1 ]}

      nLenX := Len( aSPIAux )

      For nX := 1 To nLenX

         If ( nPos := aScan( aSPI, bAsCan ) ) > 0.00
            aSPI[ nPos, 2 ] := __TimeSum( aSPI[ nPos, 2 ] , aSPIAux[ nX, 2 ] )
         Else
            aAdd( aSPI, aClone( aSPIAux[ nX ] ) )
         EndIf

         If lTotBhRes
            If Ascan( aMesesBh, { |x| x[1] == aSPIAux[ nX, 6 ] } ) == 0
               nTotMes++
               aAdd( aMesesBh, { aSPIAux[ nX, 6 ] } )
            EndIf
         EndIf

      Next nX

      If lTotBhRes  .and. nLenX > 0
         Aadd( aSPI, { cEveResc, nTotMes, aSPIAux[ 1, 3 ], "3", "", "" } )
      EndIf

      nLenX := Len( aSPI )

      For nX := 1 To nLenX
         aItem := {}
         if aSPI[ nX,1]$"018,200,204,208,210,212,216,400,401,402,403,409,437,462,463,466,759,760"
            aAdd( aItem, aSPI[ nX, 1 ])
            aAdd( aItem, fConvHr(aSPI[nX,2],"D"))      //  passa para decimal pq a SPB é em decimal
            aAdd( aTemp, aItem )
         endif
      Next nX


      for nx:=1 to len(aTemp)
         if aTemp[nx][1]$"208,210,401"				// credito 50% 
            nValC50 := nValC50 + aTemp[ nx, 2 ]
         elseif aTemp[nx][1]$"200,204,402"			// credito 80% 
            nValC80 := nValC80 + aTemp[ nx, 2 ]
		elseif aTemp[nx][1]$"212,216,403"			// credito 80%C 
            nValC8C := nValC8C + aTemp[ nx, 2 ]
         elseif aTemp[nx][1] $"018,400,409,437,462,463,466,759,760" // "Débitos"
            nValDeb := nValDeb+aTemp[ nx, 2 ]	
         endif   
      next   
	  
	  if nValDeb >= nValC50
	     nValDeb := nValDeb - nValC50
		 nValC50 := 0
	  else
    	nValC50 := nValC50 - nValDeb
		nValDeb := 0
	  endif
	  
	  if nValDeb >= nValC80 
	     nValDeb := nValDeb - nValC80
		 nValC80 := 0
	  else
    	nValC80 := nValC80 - nValDeb
		nValDeb := 0
	  endif
	  
	  if nValDeb >= nValC8C 
	     nValDeb := nValDeb - nValC8C
		 nValC8C := 0
	  else
    	nValC8C := nValC8C - nValDeb
		nValDeb := 0
	  endif

     cvb50 := "311"
	 cvb80 := "319"
	 cvb8C := "385"
	cvbdeb := "442"
	  
	  adados:={{cvb50, nvalc50}, {cvb80, nValC80}, {cvb8C, nValC8C}, {cvbdeb, nvaldeb}}
	  for nx:=1 to len(adados)
   	     if adados[nx][2]>0     
   	        dbselectarea("SPB")
   	        dbsetorder(1)  //filial+mat+pd+cc+depto     
   	        dbseek(filspb+SRA->RA_MAT+adados[nx][1]+aSPI[ 1, 3 ])
   	        if found()
               RecLock( "SPB" , .F. )
            else   
               RecLock( "SPB" , .T. )
            endif   
            SPB->PB_FILIAL := SRA->RA_FILIAL
            SPB->PB_CC     := aSPI[ 1, 3 ]
            SPB->PB_MAT    := SRA->RA_MAT
            SPB->PB_PD     := adados[nx][1]
            SPB->PB_HORAS  := adados[nx][2]
            SPB->PB_DATA   := dDataGrv
            SPB->PB_TIPO1  := "H"
            SPB->PB_TIPO2  := "G"
            SPB->PB_VALOR  := 0
            SPB->( MsUnlock() )
         EndIf
	  next
	  
	  For nX := 1 To nLenX
         lAddNew := SPB->( dbSeek( cFilMat + If( aSPI[ nX, 4 ] $ "1*3", cEveprov, cEveDesc ) + aSPI[ nX, 3 ] ) )
         If aSPI[ nX, 1 ] == cEveResc
            lAddNew := SPB->( dbSeek( cFilMat + cEveResc + aSPI[ nX, 3 ] ) )
         Endif         
         if laddnew                  
            RecLock( "SPB", .f. )  // deleta
            dbdelete()
            msunlock()
         endif
      next      
	  
      For nX := 1 To nLenX
         
         lAddNew := !SPB->( dbSeek( cFilMat + If( aSPI[ nX, 4 ] $ "1*3", cEveprov, cEveDesc ) + aSPI[ nX, 3 ] ) )
         If aSPI[ nX, 1 ] == cEveResc
            lAddNew := !SPB->( dbSeek( cFilMat + cEveResc + aSPI[ nX, 3 ] ) )
         Endif    

         If RecLock( "SPB", lAddNew )
            If SPB->PB_TIPO2 == "I"
               SPB->PB_HORAS := ( SPB->PB_HORAS + fConvHr( aSPI[ nX, 2 ] , "D" ) )
            Else
               SPB->PB_FILIAL := SRA->RA_FILIAL
               SPB->PB_CC     := aSPI[ nX , 3 ]
               SPB->PB_MAT    := SRA->RA_MAT
               SPB->PB_PD     := Iif( aSPI[ nX, 1 ] # cEveResc, Iif( aSPI[ nX, 4 ] $ "1*3", cEveprov, cEveDesc ), cEveResc)
               SPB->PB_HORAS  := SPB->PB_HORAS+Iif( aSPI[ nX, 1 ] # cEveResc, fConvHr( aSPI[ nX, 2 ], "D" ), 0 )
               SPB->PB_DATA   := dDataGrv
               SPB->PB_TIPO1  := Iif( aSPI[ nX, 1 ] # cEveResc, "H", "V" )
               SPB->PB_TIPO2  := "G"
               SPB->PB_VALOR  := Iif( aSPI[ nX, 1 ] # cEveResc, 0, aSPI[ nX , 2 ] )
            EndIf
            SPB->( MsUnlock() )
         EndIf
      Next nX

      // Ponto-de-Entrada para customizar fechamento de banco
      If ( ExistBlock("PN80GRBH") )
         ExecBlock( "PN80GRBH", .F., .F., { cEveProv, cEveDesc, aSPI, aDelSPI, dDataGrv, cEveResc } )
      EndIf

      // Tratamento para os lançamentos que devem ser excluídos ou baixados, conforme parâmetro
      nLenX := Len( aDelSPI )
      For nX := 1 To nLenX
         SPI->( dbGoto( aDelSPI[ nX ] ) )
         If RecLock("SPI")
            If nLimpa == 1 // Limpa
               If !SPI->( FkDelete( @cMsgErr ) )
                  SPI->( RollBackDelTran( cMsgErr ) )
               EndIf
            Else  // Baixa
               SPI->PI_STATUS := "B"
               SPI->PI_DTBAIX := dDtPagto
            EndIf
            SPI->( MsUnlock() )
         EndIf
      Next nX
   EndIf

   RestArea( aSaveArea )

Return lRet
