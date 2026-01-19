#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_METAX  º Autor ³ Jose Vergani       º Data ³  16/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descricao ³ Botao de copia                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ML_METAX(nReg)

Private nUsado    := 0
Private y         := 0
Private aHeader   := {}
Private aCols     := {}
Private aC        := {}
Private _aAreaQry := {}
Private aR        :={}
Private aCGD      := {}
Private aCordw    := {}
Private cAliasTmp := ""
Private _sQuery   := ""
Private cCodi     := ""
Private cDescri   := ""
Private cEstCxs   := ""
Private cEstDin   := ""
Private cEstTon   := ""
Private cEstLts   := ""
Private cAtivo    := ""
Private cEnvDmis  := ""
Private _cVendedo := ""
Private _cNomeVen := ""
Private _cAnoMes  := ""
Private _cTabPre  := ""
Private cTitulo   := ""
Private cTudoOk  := ""
Private cLinhaOk := ""
Private lRetMod2 := .F.

//Monta o aHeader
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("SZM")
nUsado  := 0
aHeader := {}
Do While !Eof() .And. (X3_ARQUIVO == "SZM")
   If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
      If Alltrim(X3_CAMPO)=="ZM_COD"    .Or. Alltrim(X3_CAMPO)=="ZM_DESC"   .Or. ;
         Alltrim(X3_CAMPO)=="ZM_ESTCXS" .Or. Alltrim(X3_CAMPO)=="ZM_ESTDIN" .Or. ;
         Alltrim(X3_CAMPO)=="ZM_ESTTON" .Or. Alltrim(X3_CAMPO)=="ZM_ESTLTS" .Or. ;
         Alltrim(X3_CAMPO)=="ZM_ATIVO"  .Or. Alltrim(X3_CAMPO)=="ZM_ENVDMIS"       

         nUsado:=nUsado+1
         AADD(aHeader,{TRIM(X3_TITULO),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"",X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
      Endif
   Endif
   DbSkip()
Enddo

_aAreaSZM := GetArea()
DbSelectArea("SZM")                  
DbGoTo(nReg)
If !eof()
	_cVendedo := SZM->ZM_VEND    
	_cNomeVen := SZM->ZM_NOME 
	_cAnoMes  := SZM->ZM_ANOMES
	_cTabPre  := SZM->ZM_TABPRE
EndIf
RestArea(_aAreaSZM)

//Monta o aCols
aCols     := {}
_aAreaQry := GetArea()
cAliasTmp := GetNextAlias()
_sQuery   := ""
_sQuery += " SELECT SZM.ZM_COD, "
_sQuery += "        SZM.ZM_DESC, "
_sQuery += "        SZM.ZM_ESTDIN, "
_sQuery += "        SZM.ZM_ESTTON, "
_sQuery += "        SZM.ZM_ESTLTS, "
_sQuery += "        SZM.ZM_ATIVO, "
_sQuery += "        SZM.ZM_ENVDMIS "
_sQuery += "   FROM "+RetSqlName("SZM")+" SZM "
_sQuery += "  WHERE SZM.D_E_L_E_T_ = '' "
_sQuery += "    AND SZM.ZM_FILIAL  = '"+xFilial("SZM")+"' "
_sQuery += "    AND SZM.ZM_VEND    = '"+_cVendedo+"' "
_sQuery += "    AND SZM.ZM_ANOMES  = '"+_cAnoMes+"' "
_sQuery += "    AND SZM.ZM_TABPRE  = '"+_cTabPre+"' "
_sQuery := ChangeQuery(_sQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.f.,.f.)
Do While !(cAliasTmp)->(EOF())

   //AADD(aCols,{SZM->ZM_COD,SZM->ZM_DESC,SZM->ZM_ESTCXS,SZM->ZM_ESTDIN,SZM->ZM_ESTTON,SZM->ZM_ESTLTS,SZM->ZM_ATIVO,SZM->ZM_ENVDMIS, .F.})
   AADD(aCols,{ (cAliasTmp)->ZM_COD,;
                (cAliasTmp)->ZM_DESC,;
                0,;
                0,;
                0,;
                0,;
                (cAliasTmp)->ZM_ATIVO,;
                (cAliasTmp)->ZM_ENVDMIS,;
                .F.})
                
   (cAliasTmp)->(DbSkip())
   
Enddo
(cAliasTmp)->(DbCloseArea())
RestArea(_aAreaQry)

y:=Len(aCols)

cCodi    := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZM_COD"})
cDescri  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZM_DESC"})
cEstCxs  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZM_ESTCXS"})
cEstDin  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZM_ESTDIN"})
cEstTon  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZM_ESTTON"})
cEstLts  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZM_ESTLTS"})
cAtivo   := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZM_ATIVO"})
cEnvDmis := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "ZM_ENVDMIS"})

//Titulo da Janela
cTitulo :="Estimativa de Vendas"

_cAnoMes  := Space(6) //zera a variavel para carregar no cabecalho

//Array com descricao dos campos do Cabecalho do Modelo 2
aC:={} 
AADD(aC,{"_cVendedo" ,{020,001} ,"Zona"         ,"@!"         ,'ExecBlock("ML_META1",.F.,.F.)',"SA3" ,.T.})
AADD(aC,{"_cNomeVen" ,{020,064} ,"Nome da Zona" ,"@S35"       ,                               ,      ,.F.})
AADD(aC,{"_cAnoMes"  ,{020,320} ,"Ano / Mês"    ,"@R 9999/99" ,'ExecBlock("ML_META2",.F.,.F.)',      ,.T.})
AADD(aC,{"_cTabPre"  ,{035,001} ,"Tabela Preço" ,"@!"         ,                               ,"DA0" ,.T.})

//Array com descricao dos campos do Rodape do Modelo 2
aR:={}

//Array com coordenadas da GetDados no modelo2
aCGD   := {055,2,175,393}
aCordw := {115,2,516,800}

//Validacoes na GetDados da Modelo 2
cTudoOk  := "AllwaysTrue()"
cLinhaOk := "U__xLineOK()"

//Chamada da Modelo2
lRetMod2 := Modelo2(cTitulo,aC,aR,aCGD,3,cLinhaOk,cTudoOk,,,,99,aCordw)

If lRetMod2

   DbSelectArea("SZM")
   dbSetOrder(1)
   For x:=1 to Len(aCols)
      RecLock("SZM",.T.)
      SZM->ZM_FILIAL  := xFilial("SZM")
      SZM->ZM_VEND    := _cVendedo
      SZM->ZM_NOME    := _cNomeVen
      SZM->ZM_ANOMES  := _cAnoMes
      SZM->ZM_TABPRE  := _cTabPre
      SZM->ZM_COD     := aCols[x][cCodi]
      SZM->ZM_DESC    := aCols[x][cDescri]
      SZM->ZM_ESTCXS  := aCols[x][cEstCxs]
      SZM->ZM_ESTDIN  := aCols[x][cEstDin]
      SZM->ZM_ESTTON  := aCols[x][cEstTon]
      SZM->ZM_ESTLTS  := aCols[x][cEstLts]
      SZM->ZM_ATIVO   := aCols[x][cAtivo]
      SZM->ZM_ENVDMIS := aCols[x][cEnvDmis]
      If aCols[x][Len(aHeader)+1]
         DbDelete()
      Endif
      MsUnlock("SZM")
      
      DbSelectArea("SZM")
      DbSkip()
   Next

EndIf

//SysRefresh()

Return
