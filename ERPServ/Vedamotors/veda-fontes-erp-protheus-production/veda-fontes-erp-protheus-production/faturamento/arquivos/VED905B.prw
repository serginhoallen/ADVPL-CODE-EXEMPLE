#INCLUDE "rwmake.ch"

User Function VED905B  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED905 º Autor ³                       º Data ³  07/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Travar a inclusão de um produto do tipo PX no Pedido/Orc.  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Faturamento                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
/*_cRet := M->C6_PRODUTO  */

_NomePrg 	:= funname()//410 415  
      /*
if _NomePrg = "MATA410"
   	_cRet := M->C6_PRODUTO 
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+M->C6_PRODUTO,.T.)
	if SB1->B1_TIPO = "PX" .AND. EMPTY(SB1->B1_ALTER)
	   MsgBox("Produto " + alltrim(M->C6_PRODUTO) +" foi Extinto. --> Nao pode ser utilizado <--","AP6","INFO")
	  else
	    if SB1->B1_TIPO = "PX" .AND. !EMPTY(SB1->B1_ALTER)
	        MsgBox("O Produto " + alltrim(M->C6_PRODUTO) +" foi Extinto, e possui um produto alternativo --> " + alltrim(SB1->B1_ALTER) + " <-- que sera utilizado agora.","AP6","INFO")
	        _cRet := SB1->B1_ALTER
	     else
	     	if SB1->B1_ALTER <> " "
	      		MsgBox("O Produto " + alltrim(M->C6_PRODUTO) +" possui um produto alternativo --> " + alltrim(SB1->B1_ALTER) + " <-- que sera utilizado agora.","AP6","INFO")
	        	_cRet := SB1->B1_ALTER
			endif
	    endif
	endif
endif*/
_cRet := ""
if _NomePrg = "MATA415"  
   	_cRet := M->CK_PRODUTO 
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+M->CK_PRODUTO,.T.)
	if SB1->B1_TIPO = "PX" .AND. EMPTY(SB1->B1_ALTER)
	   MsgBox("Produto " + alltrim(M->CK_PRODUTO) +" foi Extinto. --> Nao pode ser utilizado <--","AP6","INFO")
	  else
	    if SB1->B1_TIPO = "PX" .AND. !EMPTY(SB1->B1_ALTER)
	        MsgBox("O Produto " + alltrim(M->CK_PRODUTO) +" foi Extinto, e possui um produto alternativo --> " + alltrim(SB1->B1_ALTER) + " <-- que sera utilizado agora.","AP6","INFO")
	        _cRet := SB1->B1_ALTER
	        	      else  	  
	      	      	if SB1->B1_ALTER <> " "
	      		MsgBox("O Produto " + alltrim(M->CK_PRODUTO) +" possui um produto alternativo --> " + alltrim(SB1->B1_ALTER) + " <-- que sera utilizado agora.","AP6","INFO")
	        	_cRet := SB1->B1_ALTER
			endif    
	    end if
	endif
Else
   	_cRet := M->UB_PRODUTO 
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+M->UB_PRODUTO,.T.)
	if SB1->B1_TIPO = "PX" .AND. EMPTY(SB1->B1_ALTER)
	   MsgBox("Produto " + alltrim(M->UB_PRODUTO) +" foi Extinto. --> Nao pode ser utilizado <--","MP8","INFO")
	  else
	    if SB1->B1_TIPO = "PX" .AND. !EMPTY(SB1->B1_ALTER)
	        MsgBox("O Produto " + alltrim(M->UB_PRODUTO) +" foi Extinto, e possui um produto alternativo --> " + alltrim(SB1->B1_ALTER) + " <-- que sera utilizado agora.","AP6","INFO")
	        _cRet := SB1->B1_ALTER
	        	      else  	  
	      	      	if SB1->B1_ALTER <> " "
	      		MsgBox("O Produto " + alltrim(M->UB_PRODUTO) +" possui um produto alternativo --> " + alltrim(SB1->B1_ALTER) + " <-- que sera utilizado agora.","AP6","INFO")
	        	_cRet := SB1->B1_ALTER
			endif    
	    end if
	endif

endif    

Return(_cRet)