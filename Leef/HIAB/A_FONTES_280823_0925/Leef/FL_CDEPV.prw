#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MTA410T  ³ Autor ³                       ³ Data ³ Set/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto Entrada na confirmacao do pedido de venda            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Impedir alteracao de data do primeiro acordo com cliente.  ³±±
±±³Utilizacao³ Relatorio ML_PDENT													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
MTA410I     É executado durante a gravação do pedido, após a atualização de cada item. 
MTA410T      Ponto de entrada para todos os itens do pedido
/*/

User Function FL_CDEPV(_xNumPed)
local _aLFArea    := GetArea()
Local _aLFAreaSC5 := SC5->(GetArea())
Local _aLFAreaSC6 := SC6->(GetArea())
SetPrvt("oDlg1","oSay1","oMGet1","oBtn1","_C6PRODUTO","_dZ6_ENTREGA")

DbSelectArea("SC6")
DbSetOrder(1)
DbSeek(xFilial("SC6")+_xNumPed)
Do While !Eof() .And. SC6->C6_FILIAL+SC6->C6_NUM == xFilial("SC6")+_xNumPed
	/*----------------------------====================| Leef |====================---------------------------------*
	/*	Aqui é onde vamos fazer os Testes das alteracoes das Datas de  Entregas 
	/*	C6_DTAUXEN CAmpo que receb a Data de Entrega Original, Gatilho Equializa com dado da C6_ENTREG 
	/*  O Teste/Gravação do Log. **********
	/*  Verificar na Alteração, Compara o campo C6_ENTREG(Se recebeu nova data de entrega) com o campo C6_DTAUXEN
	/*	Testar Chave(Pedido+Produto) Verificar a ultima data de entrega digitada (C6_ENTREG) com a Z6_ENTREGA
	/*  Caso C6_ENTREG seja igual a C6_DTAUXEN ou igual a encontrada na Z6_ENTREGA - NADA FAZER.
	/*  Caso C6_ENTREG Diferente que C6_DTAUXEN e Nao encontrada na Z6 ou Encontrada e diferente da Z6_ENTREGA 
	/*  Fazer Novo Registro da Data de Entrega Alterada e Pedir o Motivo com no minimo 15 Caratere
	/*  ****  INICIO DO CODIGO */
	_C6PRODUTO:= SC6->C6_PRODUTO
	if SC6->C6_ENTREG<>SC6->C6_DTAUXEN
        cQryTmp := "SELECT SZ6.Z6_DATA,SZ6.Z6_HORA,SZ6.Z6_MOTIVO,SZ6.Z6_ENTREGA,SZ6.Z6_PRODUTO,SZ6.Z6_USUARIO,SZ6.R_E_C_N_O_ "
        cQryTmp += " FROM DADOSADVSZ6010 SZ6 "
        cQryTmp += " WHERE SZ6.D_E_L_E_T_ = ' ' AND SZ6.Z6_PEDIDO='"+ _xNumPed + "' AND SZ6.Z6_PRODUTO='"+_C6PRODUTO +"' " 	//   AND SZ6.Z6_ENTREGA='" + dtos(SC6->C6_ENTREG) + "' "
        cQryTmp += " ORDER BY SZ6.Z6_DATA,SZ6.Z6_HORA ASC"
        TCQuery cQryTmp NEW ALIAS "TMP"
        DbSelectArea("TMP")
		TMP->(DbGotop())
        _dZ6_ENTREGA:=ctod('  /  /  ')
     	Do While !eof()
            _dZ6_ENTREGA := stod(TMP->Z6_ENTREGA)
            dbskip()
		enddo
        if SC6->C6_ENTREG<>_dZ6_ENTREGA  
          filtmp:=tblSZ6()
          Aadd(a1HoBrw1, {"DATA"   ,"","Data"     ,"99/99/99"          })
          Aadd(a1HoBrw1, {"HORA"   ,"","Hora"      ,"99:99:99"         })
          Aadd(a1HoBrw1, {"USUARIO","","Usuario"          ,"@!"        })
          Aadd(a1HoBrw1, {"ENTREGA","","Dt.Entrega"    ,"99/99/99"     })
          Aadd(a1HoBrw1, {"MOTIVO ","","Motivo"     ,"@!"              })
	      cTxtMot:=""
          oDlg1      := MSDialog():New( 168,317,591,746,"Alteração Data de Entrega no Pedido "+ _xNumPed,,,.F.,,,,,,.T.,,,.T. )
          oSay1      := TSay():New( 004,008,{||"Data de Entrega do item código "+_C6PRODUTO+" foi Alterada,  Informe o Motivo.(15 Caracteres no mínimo) "},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,188,016)
          oMGet1     := TMultiGet():New( 032,008,{| u | if( pCount() > 0, cTxtMot := u, cTxtMot )},oDlg1,188,048,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,{| u | _VerfCarac(15)},,.F.,,  )
          oBtn1      := TButton():New( 188,164,"Confirmar",oDlg1,{||iif(_VerfCarac(15),oDlg1:End(),)},037,012,,,,.T.,,"",,,,.F. )
          o1Brw1     := MsSelect():New( "TMPZ6","","",a1HoBrw1,.F.,,{088,008,184,196},,, oDlg1 ) 
          oBrw1:oBrowse:Refresh(.t.)
          oDlg1:Activate(,,,.T.)
          dbselectarea("TMPZ6")
          DbCloseArea()
          Iif(File(filtmp + GetDBExtension()),FErase(filtmp  + GetDBExtension()) ,Nil)
	//	alert("NA GRAVACAO SZ6 SC6->C6_ENTREG = "+dtoc(SC6->C6_ENTREG)+"  _dZ6_ENTREGA = " + dtoc(_dZ6_ENTREGA))
  	      reclock ("SZ6", .T.)
	      SZ6 -> Z6_FILIAL = xFilial("SC5")
	      SZ6 -> Z6_DATA = date()
	      SZ6 -> Z6_HORA = time()
	      SZ6 -> Z6_USUARIO = UsrRetName(RetCodUsr())
	      SZ6 -> Z6_PEDIDO      = SC6->C6_NUM
	      SZ6 -> Z6_PRODUTO = SC6->C6_PRODUTO
	      SZ6 -> Z6_ENTREGA  = SC6->C6_ENTREG
	      SZ6 -> Z6_MOTIVO = cTxtMot
	      msunlock ("SZ6")
	    endif
	    TMP->(DBCLOSEAREA())
	endif
	DbSelectArea("SC6")
	DbSkip()
EndDo

RestArea(_aLFAreaSC6)
RestArea(_aLFAreaSC5)
RestArea(_aLFArea)
Return



User Function 

Static function _VerfCarac(_nCaract)
if len(alltrim(cTxtMot))>_nCaract
   Return(.T.)
else
   Alert("Digite pelo menos "+str(_nCaract,3)+" Caracteres")
endif  
return(.F.)


static function tblSZ6  // cria tabela temporaria
   Local aFds := {}
   Local cSUA
   // area pode ter ficado aberta desde a ultima utilização, testa e fecha para recriar.
   if SELECT("TMPZ6")>0
      dbselectarea("TMPZ6")
      dbclosearea()
   endif
   Aadd( aFds , {"DATA"    ,"D",08,0})   // Data da Alteração 
   Aadd( aFds , {"HORA"    ,"C",08,0})   // Hora da Alteração 
   Aadd( aFds , {"USUARIO" ,"C",15,0})   // Nome do usuario que efetuo a alteração 
   Aadd( aFds , {"ENTREGA" ,"D",08,0})   // Nova Data de Entrega 
   Aadd( aFds , {"MOTIVO"  ,"C",150,0})   // Motivo da Alteração
   cSUA := CriaTrab( aFds, .T. )
   Use (cSUA) Alias TMPZ6 New Exclusive
   DBGoTop()
   dbselectarea("TMP")
   TMP->(DbGotop())
  	Do While !eof()
         dbselectarea("TMPZ6")
         reclock("TMPZ6",.t.)
         TMPZ6->DATA    :=stod(TMP->Z6_DATA  )
         TMPZ6->HORA    :=TMP->Z6_HORA  
         TMPZ6->ENTREGA :=stod(TMP->Z6_ENTREGA)
         TMPZ6->USUARIO :=TMP->Z6_USUARIO
         TMPZ6->MOTIVO  :=TMP->Z6_MOTIVO
         msunlock()
         TMP->(dbskip())
    enddo
return cSUA
