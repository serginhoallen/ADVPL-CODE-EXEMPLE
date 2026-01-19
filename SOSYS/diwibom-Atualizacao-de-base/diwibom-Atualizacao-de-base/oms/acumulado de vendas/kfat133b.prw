#include "rwmake.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ KFAT133B ณ Autor ณ Silvio Cazela         ณ Data ณ27.04.2000ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Reclassificacao de Potencial                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUtilizacaoณ Especifico para Kibon S/A                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณRetirado o calculo de media e levado em con-ณฑฑ
ฑฑณ          ณ               ณsideracao somente o total de litros realiza-ณฑฑ
ฑฑณ          ณ               ณdo.                                         ณฑฑ
ฑฑณ          ณ               ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function KFAT133B()

Private cPerg := Padr("KF133A",Len(SX1->X1_GRUPO))

_ValidPerg()
Pergunte(cPerg,.f.)

@ 200,001 TO 450,550 DIALOG oDlg TITLE "Reclassificacao de Potencial"
@ 005,005 to 100,267
@ 020,010 Say OemToAnsi("Esta rotina ira reclassificar o potencial de cada cliente, gravando ") Size 250,10
@ 030,010 Say OemToAnsi("o potencial atual do no campo A1_POTANT, e atualizando o campo      ") Size 250,10
@ 040,010 Say OemToAnsi("A1_POTENCI com base na tabela de acumulados.                        ") Size 250,10
@ 060,010 Say OemToAnsi("Atencao: Antes de executar esta rotina, recalcular os acumulados.   ") Size 250,10
@ 108,180 BMPBUTTON TYPE 05 ACTION xRoda2()
@ 108,210 BMPBUTTON TYPE 01 ACTION xRoda1()
@ 108,240 BMPBUTTON TYPE 02 ACTION Close(oDlg)
ACTIVATE DIALOG oDlg CENTERED

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKFAT133B  บAutor  ณMicrosiga           บ Data ณ  07/20/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function xRoda1()

xInicio := mv_par01+mv_par02
xFinal  := iif(val(mv_par01)-1<1,"12",strzero(val(mv_par01)-1,2))+iif(val(mv_par01)-1<1,mv_par02,strzero(val(mv_par02)+1,4))
If mv_par03 == 1
	xTxt := "Reclassificando Potencial de Clientes no periodo de "+subs(xInicio,1,2)+"/"+subs(xInicio,3,4)+" a "+subs(xFinal ,1,2)+"/"+subs(xFinal ,3,4)+"."
Else
	xTxt := "Estornando Potencial"
Endif

Processa( { |lCanc|xRoda() } )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKFAT133B  บAutor  ณMicrosiga           บ Data ณ  07/20/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function xRoda2()

Pergunte(cPerg,.T.)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKFAT133B  บAutor  ณMicrosiga           บ Data ณ  07/20/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function xRoda()

   Local xLit    := 0
   Local _lGrava := .F.
   Local _sQuery := ""

	If mv_par03 == 1

		_sQuery := " SELECT ZY_CLI, "
		_sQuery += "        ZY_LOJA, "
		_sQuery += "        SUM(ZY_LITROS) AS TOTLIT, "
		_sQuery += "        MAX(A1.A1_DTCAD) AS DTCAD "
		_sQuery += " FROM " + RetSqlName("SZY") + " ZY ,"
		_sQuery += "      " + RetSqlName("SA1") + " A1 "
		_sQuery += " WHERE ZY.D_E_L_E_T_ = '' "
		_sQuery += "   AND A1.D_E_L_E_T_ = '' "
		_sQuery += "   AND ZY.ZY_FILIAL  = '"+XFILIAL("SZY")+"' "
		_sQuery += "   AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
		_sQuery += "   AND A1.A1_COD     = ZY_CLI "
		_sQuery += "   AND A1.A1_LOJA    = ZY_LOJA "
		_sQuery += "   AND A1.A1_DTCANC  = '' "
		_sQuery += "   AND A1.A1_COD     BETWEEN '"+mv_par04+"' AND '"+mv_par05+"' "
      _sQuery += "   AND ZY_ANO+ZY_MES BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
		_sQuery += " GROUP BY ZY_CLI, "
		_sQuery += "          ZY_LOJA "
		_sQuery += " ORDER BY ZY_CLI, "
		_sQuery += "          ZY_LOJA "
		_sQuery := ChangeQuery(_sQuery)
		TCQUERY _sQuery NEW Alias "TMP"

		DbSelectArea("SA1")
		DbSetOrder(1)

		DbSelectArea("TMP")
		ProcRegua(RecCount())
		
		DbSelectArea("TMP")
		DbGoTop()
		While !EOF()

			IncProc("Reclassificando Potencial - Cliente "+TMP->ZY_CLI+"/"+TMP->ZY_LOJA)
			
			xChv  := xFilial("SA1")+TMP->ZY_CLI+TMP->ZY_LOJA
			xData := Subs(TMP->DTCAD,1,6)
			xLit  := TMP->TOTLIT
           			
			If xLit > 3000 .and. xLit <= 6000
				xPot := "A"
			Elseif xLit > 1000 .and. xLit <= 3000
				xPot := "B"
			Elseif xLit >  500 .and. xLit <= 1000
				xPot := "C"
			Elseif xLit <= 500
				xPot := "D"
			Elseif xLit > 6000
				xPot := "E"
			EndIf
			
			DbSelectArea("SA1")
			DbSetOrder(1)
			If DbSeek(xChv)
				RecLock("SA1",.f.)
				SA1->A1_POTANT  := A1_POTENCI
				SA1->A1_POTENCI := xPot
				MsUnLock("SA1")
			Endif		
			
			DbSelectArea("TMP")
			DbSkip()
			xLit := 0
			
		End
	
		DbSelectArea("TMP")
		DbCloseArea()
	
	Elseif mv_par03 == 2
		
		DbSelectArea("SA1")
		DbGoTop()
		ProcRegua(RecCount())
		While !eof()
			IncProc("Estornando Potencial - Cliente "+SA1->A1_COD+"/"+SA1->A1_LOJA)
			If !empty(A1_POTANT)
				RecLock("SA1",.F.)
				SA1->A1_POTENCI := SA1->A1_POTANT
				SA1->A1_POTANT  := Space(1)
				MsUnLock("SA1")
			EndIf

			DbSelectArea("SA1")
			DbSkip()
		End
	
	ENdif

	Close(oDlg)

Return


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Perguntas no SX1                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Static Function _ValidPerg()

	local _aArea  := GetArea()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05    F3   GRPSXG
	AADD(_aRegs,{cPerg, "01", "Ano/Mes inicial              ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",	 "",			   "",			  "",				 "",	 "",	 "",					"",				  "",					 "",   "",   "",                "",					 "",					"",   "",   "",      "",		"",		"",	"",    ""})
	AADD(_aRegs,{cPerg, "02", "Ano/Mes final                ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",	 "",	 "",				"",			  "",				 "",	 "",	 "",					"",				  "",					 "",   "",   "",					  "",					 "",					"",   "",   "",      "",		"",		"",	"",    ""})
	AADD(_aRegs,{cPerg, "03", "Operacao                     ?", "",	 "",    "mv_ch3", "N", 01, 0,  0,     "C", "",   "mv_par03", "Reprocessa", "",           "",           "",	 "",	 "Estorna",		"",			  "",				 "",	 "",	 "",					"",				  "",					 "",   "",   "",					  "",					 "",					"",   "",   "",      "",		"",		"",	"",    ""})
	AADD(_aRegs,{cPerg, "04", "Do cliente                   ?", "",    "",	  "mv_ch4", "C", 06, 0,  0,     "G", "",	 "mv_par04", "",				"",			  "",			    "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",                "",              "",              "",   "",	"",		"",		"",		"",	"SA1", ""})
	AADD(_aRegs,{cPerg, "05", "Ate o cliente                ?", "",    "",	  "mv_ch5", "C", 06, 0,  0,     "G", "",	 "mv_par05", "",				"",			  "",			    "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",                "",              "",              "",   "",   "",		"",		"",		"",	"SA1", ""})

	DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If !DbSeek (cPerg + _aRegs [_i, 2])
         RecLock ("SX1", .T.)
      else
         RecLock ("SX1", .F.)
      endif
      For _j := 1 to FCount ()

         // Campos CNT nao sao gravados para preservar conteudo anterior.
         If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
            FieldPut (_j, _aRegs [_i, _j])
         Endif
      Next
      MsUnlock ()

   Next

   // Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   do while ! eof () .and. x1_grupo == cPerg
      if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete ()
         msunlock ()
      endif
      dbskip ()
   enddo
   
   restarea(_aArea)

Return