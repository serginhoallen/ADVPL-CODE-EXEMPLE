#INCLUDE "TOTVS.CH"

 /*/{Protheus.doc} F240TBOR
    Ponto de Entrada na geração do Borderô
    @type  Function
    @author Ivan Morelatto Toré
    @since 22/03/2023
    @version 1.0
    @param param_name, param_type, param_descr
    @return return_var, return_type, return_description
    @example
    (examples)
    @see https://tdn.totvs.com/pages/releaseview.action?pageId=6070994
/*/
User Function F240TBOR()

//Local cOldPort := ParamIXB[1]
Local cNewPort := ParamIXB[2]

If cNewPort == "104"

    If Empty( SE2->E2_XIDCNAB )
        RecLock( "SE2", .F. )
        SE2->E2_XIDCNAB := U_GetMVNum( "GR_XIDCNAB", 6 )
        SE2->( MsUnLock() )

    Endif

Endif
    
Return
