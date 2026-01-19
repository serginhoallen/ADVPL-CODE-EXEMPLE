#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetCtaTX  ºAutor  ³Carlos Galimberti   º Data ³  08/14/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Obtem o numero da conta contabil dos titulos da uniao      º±±
±±º          ³ (PIS/COFINS/CSLL/IRRF                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function GetCtaTX(cTitPai)
Local cResCta := ""

aArea :=  GetArea()
aSE5 :=  se5->( GetArea() )

cQuery := "SELECT R_E_C_N_O_ RECSE5 FROM " + RetSQLName("SE5")
cQuery += " WHERE E5_FILIAL = '" + xFilial("SE5") + "' AND E5_PREFIXO + E5_NUMERO + E5_PARCELA + E5_TIPO + E5_CLIFOR + E5_LOJA = '" + cTitPai
cQuery += " ' AND D_E_L_E_T_ = '' "

cQuery :=  ChangeQuery(cQuery)

IF Select("TRBSE5") <> 0
   TRBSE5->( DBCloseArea() )
ENDIF
   
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBSE5", .F., .T.)
TCSetField("TRBSE5", "RECSE5", "N",12,0)

While !eof()
   
   DBSelectArea("SE5")
   DBGoto( TRBSE5->RECSE5 )  
       
    
   if SE2->E2_VLCRUZ == SE5->E5_VRETPIS
      cResCta := "2120201007001" // PIS
   elseif SE2->E2_VLCRUZ == SE5->E5_VRETCOF   
      cResCta := "2120201008001" // COFINS
   elseif SE2->E2_VLCRUZ == SE5->E5_VRETCSL   
      cResCta := "2120201009001" //CSLL
   elseif ALLTRIM(SE2->E2_NATUREZ) = "26201"
      cResCta := "2120201005001" //IRRF
   elseif empty(cResCta)
      cResCta := if(!EMPTY(SED->ED_CONTA),SED->ED_CONTA,"S/ CONTA")
   endif  
   
   DBSelectArea("TRBSE5")   
   DBSkip()
End              
TRBSE5->( DBCloseArea() ) 

RestArea( aSE5 )
RestArea( aArea )
Return cResCta