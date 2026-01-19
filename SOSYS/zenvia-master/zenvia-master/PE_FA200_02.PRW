#INCLUDE "TOTVS.CH"     
#DEFINE  ALTERACAO  .F. 

User Function FA200_02()
Local aArea := GetArea()

	// Observar as ocorrencias pra pegar somente 06 - Liquidação normal
	If Select( "SE1" )  .and.  .F. 

		//SE1->( dbSelectArea( "SE1" ) )
		SE1->( RecLock( "SE1", ALTERACAO )	)
		SE1->E1_ZENMTBX := SE5->E5_MOTBX
		//SE1->( MsUnlock() )
		
		QOut( "[INFO][ZENVIA] [FA200_02] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "];" + SE1->( E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO + E1_CLIENTE + E1_LOJA ) ) 
    Endif

RestArea( aArea )
Return NIL


Static Function ZENMS() 
Local nHH, nMM , nSS, nMS := seconds() 

nHH := int(nMS/3600) 
nMS -= (nHH*3600) 
nMM := int(nMS/60) 
nMS -= (nMM*60) 
nSS := int(nMS) 
nMS := (nMs - nSS)*1000 

Return strzero(nHH,2)+":"+strzero(nMM,2)+":"+strzero(nSS,2)+"."+strzero(nMS,3) 