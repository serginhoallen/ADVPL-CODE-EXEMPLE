#INCLUDE "TOTVs.CH"

/*/{Protheus.doc} MTA103MNU

    @see (http://tdn.totvs.com/pages/releaseview.action?pageId=6085783)

@type function
@version  
@author DWT Luciano
@since 20221117
@return variant, return_description
/*/
User Function MTA103MNU()
Local lOnOffPE := SuperGetMV( "DW_MTA103MNU", .F., .T. )

    If lOnOffPE

	    aAdd( aRotina[16][2], { "Monitorar", "U_DWMTA103MNU", 0 , 2, 0, .F. } )
    EndIf

Return

/*/{Protheus.doc} DWMTA103MNU
    

    @type  User Function
    @author DWT Luciano
    @since 20221118
    @version version
    @param param_name, param_type, param_descr
    @return return_var, return_type, return_description
    @example
    (examples)
    @see (links_or_references)
/*/
User Function DWMTA103MNU()
Local aMvPar := {}
Local nmvpar := 0    

    // Guardar os parametros MV_PAR??  pra  restaur depois pois na função de impressão de boleto se altera os MV_PAR??
    aMvPar := {}
    For nMvPar := 1 To 40

        aAdd( aMvPar, &( "MV_PAR" + StrZero( nMvPar, 2, 0 ) ) )
    Next nMvPar


    SPEDMANIFE()
    // MontaMonitor()

    // Restaura os MV_PAR??  originais da impressão da DANFE
    For nMvPar := 1 To Len( aMvPar )

        &( "MV_PAR" + StrZero( nMvPar, 2, 0 ) ) := aMvPar[ nMvPar ]
    Next nMvPar    
Return 


