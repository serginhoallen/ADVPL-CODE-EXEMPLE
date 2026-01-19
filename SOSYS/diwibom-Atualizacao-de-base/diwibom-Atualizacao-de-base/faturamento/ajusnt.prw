#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAJUSNT    บ Autor ณ Jose Vergani       บ Data ณ  14/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณPrograma criado para ajustar as notas fiscais, boletos e    บฑฑ
ฑฑบ          ณlivros fiscais                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo para Divibom                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function AJUSNT()

//Declaracao de Variaveis
Private cPerg      := Padr("AJUSNT",Len(SX1->X1_GRUPO))

_ValidPerg()
Pergunte(cPerg,.F.)

If Pergunte(cPerg,.T.)

   DbSelectArea("SF2")
   DbSetOrder(1)
   Do While !Eof()
      
      If SF2->F2_EMISSAO != mv_par01
         DbSelectArea("SF2")
      	DbSkip()
      	Loop
      EndIf
      
      If SF2->F2_DESPESA <= 0
         DbSelectArea("SF2")
      	DbSkip()
      	Loop
      EndIf
      
      If SF2->F2_DOC != '443064'
         DbSelectArea("SF2")
      	DbSkip()
      	Loop
      Else
         Alert("aqui")
      EndIf
                                                          
      DbSelectArea("SF2")
		RecLock("SF2",.F.)
		SF2->F2_VALBRUT := Round(SF2->F2_VALMERC+SF2->F2_DESPESA,2)
		If (SF2->F2_VALBRUT - SF2->F2_VALFAT) < 0.99
			SF2->F2_VALFAT := SF2->F2_VALBRUT
		EndIf
		MsUnlock("SF2")
      
      DbSelectArea("SE4")
		DbSetOrder(1)
		If DbSeek(xFilial("SE4")+SF2->F2_COND)
			
			If SE4->E4_NUMPAR == 1
				
				DbSelectArea("SE1")
				DbSetOrder(1)
				DbSeek(xFilial("SE1")+SF2->F2_SERIE+SF2->F2_DOC)
				Do while !EOF() .And. xFilial("SE1")+SF2->F2_SERIE+SF2->F2_DOC == E1_FILIAL+E1_PREFIXO+E1_NUM
					
					RecLock("SE1",.F.)
					SE1->E1_VALOR := SF2->F2_VALFAT
					SE1->E1_SALDO := SF2->F2_VALFAT
					SE1->E1_VLCRUZ:= SF2->F2_VALFAT
					Msunlock("SE1")
					
					DbSelectArea("SE1")
					DbSkip()
			   EndDo
		  
		   Else
		     
		      DbSelectArea("SE1")
			   DbSetOrder(1)
			   DbSeek(xFilial("SE1")+SF2->F2_SERIE+SF2->F2_DOC)
			   Do while !EOF() .and. xFilial("SE1")+SF2->F2_SERIE+SF2->F2_DOC == E1_FILIAL+E1_PREFIXO+E1_NUM
						   
				   RecLock("SE1",.F.)
				   SE1->E1_VALOR := (SF2->F2_VALFAT/_nParc)
				   SE1->E1_SALDO := (SF2->F2_VALFAT/_nParc)
				   SE1->E1_VLCRUZ:= (SF2->F2_VALFAT/_nParc)
				   Msunlock("SE1")
			
					DbSelectArea("SE1")
					DbSkip()
			  
			   EndDo
		  
		   EndIf
			
		Endif
      
      DbSelectArea("SF2")
      DbSkip()
   EndDo
   
EndIf


Return

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Perguntas no SX1                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Static Function _ValidPerg()
   local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3     GRPSXG
   AADD(_aRegs,{cPerg, "01", "Data para Avalia็ใo          ?", "",    "",    "mv_ch1", "D", 08, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})

	DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If ! DbSeek (cPerg + _aRegs [_i, 2])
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