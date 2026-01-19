#Include 'Protheus.ch'
#include "tbiconn.ch"
#INCLUDE "RWMAKE.CH" 

#DEFINE _sENTER  CHR(13) + CHR(10) 

/*----------------------------------------------------------------------------------------------------*
| Func:  DW_INDE01()                                                     							         |
| Autor: Valmor Marchi                                              							          	   |
| Data:  15/04/2021                                                   								         |
| Desc:  Workflow pra envio de indenizações com mais de 15 e 60 dias aguardando nota fiscal do cliente|
|																									                           |
| Alterações .:  /                                                            						      |
*----------------------------------------------------------------------------------------------------*/
User Function DW_INDE01
   Local _lMenu := .F.
   Local _aMail15d := {}
   Local _aMail60d := {}
   Local _sQuery := ""

   If Select("SX2") <> 0
   _lMenu := .t.
   Endif

   If !_lMenu
      PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00" tables "SA1","SA3", "SZB","ZZK"
   Endif

   _sQuery := "SELECT ZB_CODIGO                                                              " +_sENTER
   _sQuery += "     , ZB_CLIENTE                                                             " +_sENTER
   _sQuery += "     , ZB_NOMCLI                                                              " +_sENTER
   _sQuery += "     , A3_NOME                                                                " +_sENTER
   _sQuery += "     , A3_EMAIL                                                               " +_sENTER
   _sQuery += "     , A1_MUN                                                               " +_sENTER
  /* _sQuery += "    , (SELECT DATEDIFF (day,MAX(ZZK_DATA), GETDATE() )                        " +_sENTER
   _sQuery += "		  FROM ZZK010                                                         " +_sENTER
   _sQuery += "		  WHERE D_E_L_E_T_ = ''                                               " +_sENTER
   _sQuery += "		   AND ZZK_CODIGO = ZB_CODIGO                                         " +_sENTER
   _sQuery += "		   AND ZZK_STATUS = 'ZB_SITUA') 'DIAS'                                 " +_sENTER
   */
   _sQuery += "    , (SELECT MAX(ZZK_DATA)                                                     " +_sENTER
   _sQuery += "		  FROM ZZK010                                                         " +_sENTER
   _sQuery += "		  WHERE D_E_L_E_T_ = ''                                               " +_sENTER
   _sQuery += "		   AND ZZK_CODIGO = ZB_CODIGO                                         " +_sENTER
   _sQuery += "		   AND ZZK_STATUS = ZB_SITUA) AS 'ZZK_DATA'                           " +_sENTER
 /*  _sQuery += "    ,  (STUFF((SELECT ','+ CONVERT(varchar, CONVERT(datetime, ZZK_DATA), 103) " +_sENTER
   _sQuery += "		  FROM ZZK010                   " +_sENTER
   _sQuery += "		  WHERE D_E_L_E_T_ = ''         " +_sENTER
   _sQuery += "		   AND ZZK_CODIGO = ZB_CODIGO   " +_sENTER
   _sQuery += "		   AND ZZK_STATUS = ZB_SITUA    " +_sENTER
   _sQuery += "		   ORDER BY ZZK_DATA            " +_sENTER
   _sQuery += "		   FOR XML PATH('')), 1, 1, '')) AS 'SOLIC'                              " +_sENTER
  */
   _sQuery += "  FROM SZB010 SZB                                                             " +_sENTER
   _sQuery += "     , SA1010 SA1                                                             " +_sENTER
   _sQuery += "     , SA3010 SA3                                                             " +_sENTER
   _sQuery += "  WHERE SZB.D_E_L_E_T_ = ''                                                   " +_sENTER
   _sQuery += "     AND SA1.D_E_L_E_T_ = ''                                                  " +_sENTER
   _sQuery += "     AND SA3.D_E_L_E_T_ = ''                                                  " +_sENTER
   _sQuery += "     AND ZB_CLIENTE = A1_COD                                                  " +_sENTER
   _sQuery += "     AND ZB_LOJA = A1_LOJA                                                    " +_sENTER
   _sQuery += "     AND A1_VEND = A3_COD                                                     " +_sENTER
   _sQuery += "     AND ZB_SITUA = '03A'                                                     " +_sENTER
   //_sQuery += "   AND ZB_CODIGO = '059981'                                                   " +_sENTER
   _sQuery += "     ORDER BY ZB_CODIGO, A3_COD                                               " +_sENTER

   DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),"_SQLBAIXA",.f.,.f.)

   While !_SQLBAIXA->(EOF())
      _nDias := DateDiffDay( STOD(_SQLBAIXA->ZZK_DATA) , DATE() )
      Do Case
      Case  (_nDias >= 60) //sÃ³ baixar depois de 60 dias
         aADD(_aMail60d,{ _SQLBAIXA->ZB_CODIGO,;
                        _SQLBAIXA->ZB_CLIENTE + " - "+_SQLBAIXA->ZB_NOMCLI,;
                        cValToChar(_nDias),;
                        "",; //_SQLBAIXA->SOLIC,;
                        _SQLBAIXA->A3_NOME,;
                        _SQLBAIXA->A3_EMAIL,;
                        _SQLBAIXA->A1_MUN})  

      Case  (_nDias >= 15 .And. _nDias < 60)  //enviar para vendedor apÃ³s o 15 dia
         aADD(_aMail15d,{ _SQLBAIXA->ZB_CODIGO,;
                        _SQLBAIXA->ZB_CLIENTE + " - "+_SQLBAIXA->ZB_NOMCLI,;
                        cValToChar(_nDias),;
                        "",; //_SQLBAIXA->SOLIC,;
                        _SQLBAIXA->A3_NOME,;
                        _SQLBAIXA->A3_EMAIL,;
                        _SQLBAIXA->A1_MUN})   
      EndCase

      _SQLBAIXA->(dbSkip())
	End
	_SQLBAIXA->(DbCloseArea())

   SendMail(_aMail15d, _aMail60d) // Envia E-mail

   If !_lMenu
      RESET ENVIRONMENT
   Endif

Return

Static Function SendMail(_aMail15d, _aMail60d)
   Local _sNomeFrom := ""
	Local _sFrom := ""
	Local _sDest := ""
	Local _sCC := ""
	Local _sLayout := ""
	Local oProcess := Nil
	Local _sSubject := ""
	Local _nX := 0
   Local _nY := 0
   lOCAL _sVend := ""

	_sNomeFrom := "Diwibom - Indenizacoes"
	_sFrom     := SuperGetMv("DW_MEDIFRO")

   

   For _nX := 1 to Len(_aMail15d)      
      if _sVend <> UPPER(Alltrim(_aMail15d[_nX][05]))

         _sVend := UPPER(Alltrim(_aMail15d[_nX][05]))

         oProcess := TWFProcess():New( "INDE", "Indenizacoes" )
         
         _sLayout := 'AguardandoNF.html'
         _sSubject := "DIWIBOM - Indenizacoes aguardando Nota Fiscal do Cliente
         _sOrienta := "Sr. Vendedor, favor solicitar a NF ao(s) cliente(s) acima e informar ao setor de logistica."
         _sDest    := "ti@diwibom.com.br"//"valmor.marchi@dwtti.com.br" //Alltrim(_aMail15d[_nX][06])

         oProcess:NewTask("INDE", "\workflow\fontes\"+_sLayout) 
         oHtml := oProcess:oHTML
         oHtml:ValByName( "USUARIO", _sVend)
         //oHtml:ValByName( "CLIENTE", UPPER(Alltrim(_aInfo[01][02])))
         
         _nY := 0
         For _nY := 1 to Len(_aMail15d)
            if _sVend == UPPER(Alltrim(_aMail15d[_nY][05]))
               AAdd( (oHtml:ValByName( "p.codInde")), Alltrim(_aMail15d[_nY][01]))
               AAdd( (oHtml:ValByName( "p.cliente")), Alltrim(_aMail15d[_nY][02]))
               AAdd( (oHtml:ValByName( "p.cidade" )), Alltrim(_aMail15d[_nY][07]))
               AAdd( (oHtml:ValByName( "p.dias"   )), Alltrim(_aMail15d[_nY][03]))
            EndIf
         Next

         oHtml:ValByName( "ORIENTACAO", _sOrienta)

         oProcess:cSubject := _sSubject
         oProcess:cFromName:= _sNomeFrom
         oProcess:cFromAddr:= _sFrom
         oProcess:cTo      := _sDest
         oProcess:cCC      := _sCC
         oProcess:Start()

         oProcess:Free()

      EndIf  	

   Next

   If Len(_aMail60d) > 0
      oProcess := TWFProcess():New( "INDE", "Indenizacoes" )
         
      _sLayout := 'BaixarIndeSemNF.html'
      _sSubject := "DIWIBOM - Baixar Indenizacoes por Falta de NF
      _sDest    := "ti@diwibom.com.br" //"valmor.marchi@dwtti.com.br" //email da Amanda

      oProcess:NewTask("INDE", "\workflow\fontes\"+_sLayout) 
      oHtml := oProcess:oHTML
      oHtml:ValByName( "USUARIO", "Amanda")
      //oHtml:ValByName( "CLIENTE", UPPER(Alltrim(_aInfo[01][02])))
      
      _nY := 0
      For _nY := 1 to Len(_aMail60d)
         AAdd( (oHtml:ValByName( "p.codInde")), Alltrim(_aMail60d[_nY][01]))
         AAdd( (oHtml:ValByName( "p.cliente")), Alltrim(_aMail60d[_nY][02]))
         AAdd( (oHtml:ValByName( "p.cidade" )), Alltrim(_aMail60d[_nY][07]))
         AAdd( (oHtml:ValByName( "p.dias"   )), Alltrim(_aMail60d[_nY][03]))
         //AAdd( (oHtml:ValByName( "p.datas"   )), Alltrim(_aMail60d[_nY][04]))
         AAdd( (oHtml:ValByName( "p.vendedor")), Alltrim(_aMail60d[_nY][05]))
       
      Next

      oProcess:cSubject := _sSubject
      oProcess:cFromName:= _sNomeFrom
      oProcess:cFromAddr:= _sFrom
      oProcess:cTo      := _sDest
      oProcess:cCC      := _sCC
      oProcess:Start()

      oProcess:Free()

   EndIf

Return
