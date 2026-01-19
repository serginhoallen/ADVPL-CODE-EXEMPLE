#Include 'Protheus.ch'

User Function FB205FAT(cCampoT,nOpc)

Local lRet := .T.

If nOpc == 1 	 //campo PRODUTO  - U_FB205FAT(M->ZD_PRODUTO,1)  .AND. ExistChav("SZD",M->ZD_CLIENTE+M->ZD_LOJA+M->ZD_SEGMENT+M->ZD_BLOQUEI+M->ZD_PRODUTO)
	If VAZIO(cCampoT) .or.  cCampoT == "XXXXXXXXXXXXXXX" .OR. (iif(cCampoT == "XXXXXXXXXXXXXXX" , .t., EXISTCPO("SB1",cCampoT) .AND. U_fVlCotrl(cCampoT))) 
	    lRet := .T.                     
	Else
		lRet := .F.
	EndIf
ElseIf nOpc == 2 // campo CLIENTE - U_FB205FAT(M->ZD_CLIENTE,2)  .AND. ExistChav("SZD",M->ZD_CLIENTE+M->ZD_LOJA+M->ZD_SEGMENT+M->ZD_BLOQUEI+M->ZD_PRODUTO)          
	If VAZIO(cCampoT) .OR. EXISTCPO("SA1",cCampoT)  .or.  cCampoT == "XXXXX"
	    lRet := .T.                     
	Else
		lRet := .F.
	EndIf                                                                                    
ElseIf nOpc == 3 // campo LOJA    - U_FB205FAT(M->ZD_LOJA,3)  .AND. ExistChav("SZD",M->ZD_CLIENTE+M->ZD_LOJA+M->ZD_SEGMENT+M->ZD_BLOQUEI+M->ZD_PRODUTO)          
	If VAZIO(cCampoT) .OR. EXISTCPO("SA1",cCampoT)  
	    lRet := .T.                     
	Else
		lRet := .F.
	EndIf     
ElseIf nOpc == 4 // campo SEGMENT - U_FB205FAT(M->ZD_SEGMENT,4)  .AND. ExistChav("SZD",M->ZD_CLIENTE+M->ZD_LOJA+M->ZD_SEGMENT+M->ZD_BLOQUEI+M->ZD_PRODUTO)                                                                               
	If VAZIO(cCampoT) .OR. ExistCpo("SX5","T3"+cCampoT)     .or.  cCampoT == "XXXXX"
	    lRet := .T.                     
	Else
		lRet := .F.
	EndIf   
	ElseIf nOpc == 5 // campo Grupo    - U_FB205FAT(M->ZD_LOJA,3)  .AND. ExistChav("SZD",M->ZD_CLIENTE+M->ZD_LOJA+M->ZD_SEGMENT+M->ZD_BLOQUEI+M->ZD_PRODUTO)          
	If VAZIO(cCampoT) .OR. EXISTCPO("SBM",cCampoT)  
	    lRet := .T.                     
	Else
		lRet := .F.
	EndIf      
EndIf
     
                         
Return lRet
