#INCLUDE "TOTVS.CH"

 /*/{Protheus.doc} FA430SE2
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
User Function FA430SE2()

Local aValores  := ParamIXB[1]
Local cNumTit   := AllTrim( aValores[1] )

If mv_par10 == 2 .and. mv_par05 == "104"

    SE2->( DBOrderNickname( "E2XIDCNAB" ) )
    SE2->( dbSeek( cNumTit ) )

Endif

Return
