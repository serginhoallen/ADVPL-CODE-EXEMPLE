#INCLUDE "TOTVS.CH"

 /*/{Protheus.doc} FR650FIL
    Ponto de Entrada no retorno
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
User Function FR650FIL()

Local aValores  := ParamIXB[1]
Local cNumTit   := AllTrim( aValores[1] )
Local lRetFun   := .T.

If mv_par07 == 2 .and. mv_par03 == "104"

    SE2->( DBOrderNickname( "E2XIDCNAB" ) )
    lRetFun := SE2->( dbSeek( cNumTit ) )

Endif

Return lRetFun
