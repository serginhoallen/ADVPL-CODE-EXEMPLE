#INCLUDE "rwmake.ch"
#include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED903    º Autor ³                    º Data ³  28/04/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Este programa atualizará SF2->F2_VALOR2                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function VED903
   if MsgBox("Iniciar Processo de Atualizacao?","AP6","YESNO")
      Processa({|| AtuDados() },"Atualiza SF2->F2_VALOR2...")
   endif

Return

Static Function AtuDados
   cQry := ""
   cQry += "SELECT COUNT(*) AS TOT "
   cQry += "FROM SF2010 WHERE D_E_L_E_T_ <> '*' AND F2_EMISSAO >= '20030101' "
   If Select("QRY") <> 0
	  dbSelectArea("QRY")
	  dbCloseArea("QRY")
   Endif
   TCQUERY cQry NEW ALIAS "QRY"
   DbSelectArea("QRY")
   nTot := QRY->TOT
   DbCloseArea("QRY")
   ProcRegua(nTot)                                                         

   cQry := ""
   cQry += "SELECT F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA, F2_VALMERC,F2_VALIPI "
   cQry += "FROM SF2010 WHERE D_E_L_E_T_ <> '*' AND F2_EMISSAO >= '20030101' "
   If Select("QRY") <> 0
	  dbSelectArea("QRY")
	  dbCloseArea("QRY")
   Endif
   TCQUERY cQry NEW ALIAS "QRY"
   DbSelectArea("QRY")
   DbGotop()
   While !EOF()
      Incproc("Processando NF Nr. --> " + QRY->F2_DOC)
      DbSelectArea("SD2")
      DbSetOrder(3)
      nIpi := 0
      if DbSeek(xFilial("SD2")+QRY->F2_DOC+QRY->F2_SERIE,.T.)
      	 DbSelectArea("SC5")
      	 DbSetOrder(1)
      	 if DbSeek(xFilial("SC5")+SD2->D2_PEDIDO,.T.)
      	     if SC5->C5_DESC1 = 50
      	        DbSelectArea("SA1")
      	        DbSetOrder(1)
      	        if DbSeek(xFilial("SA1")+QRY->F2_CLIENTE+QRY->F2_LOJA,.T.)
      	           if alltrim(SA1->A1_OBS1) = "A"
      	              nIPI := QRY->F2_VALIPI
      	              nF2VALOR := QRY->F2_VALMERC - nIPI
      	              DbSelectArea("SF2")
      	              DbSetOrder(1)
      	              if DbSeek(xFilial("SF2")+QRY->F2_DOC+QRY->F2_SERIE,.T.)
      	                 RecLock("SF2",.F.)
      	                 SF2->F2_VALOR2 := nF2VALOR
      	                 MsUnlock()
      	              endif
      	                else
      	                 if alltrim(SA1->A1_OBS1) = "SUF"       	                    
    	                     DbSelectArea("SF2")
      	                     DbSetOrder(1)
      	                     if DbSeek(xFilial("SF2")+QRY->F2_DOC+QRY->F2_SERIE,.T.)
      	                        RecLock("SF2",.F.)
      	                        SF2->F2_VALOR2 := QRY->F2_VALMERC * (0.93)
        	                    MsUnlock()
      	                     endif      	                          	                
       	                    else      	                       
    	                       DbSelectArea("SF2")
      	                       DbSetOrder(1)    	  	                   
    	  	                   if DbSeek(xFilial("SF2")+QRY->F2_DOC+QRY->F2_SERIE,.T.)
    	  	                     RecLock("SF2",.F.)
    	  	                     SF2->F2_VALOR2 := QRY->F2_VALMERC * (1-(val(SA1->A1_OBS1)/100))
    	  	                     MsUnlock()
    	  	                   endif      		                         	                  	  
      	                 endif      	                
      	           endif 
      	        endif
      	     endif
      	 endif
      endif
   	  DbSelectArea("QRY")
   	  DbSkip()
   End
   Alert("ATUALIZACAO FINALIZADA COM SUCESSO.")
Return         