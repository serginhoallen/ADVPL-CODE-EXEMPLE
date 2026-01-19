/*
Função    : RsnCARegras
Objetivo  : Definição dos metodos de análise e metricas no cadastro de produto.
Parametro : Nil
Retorno   : Nil
Autor     : Alexsander Martins dos Santos
Data      : 14/08/2007
Empresa   : Rust Engenharia/Resinar
*/

#Include "Protheus.ch"
#Include "RwMake.ch"
#Include "TopConn.ch"

User Function RsnCARegras()

Local lWorkLoad

Private lInverte := .F.
Static cGetMark  := GetMark()

Begin Sequence

   If WorkSZ1->(RecCount()) = 0

      Processa({|| lWorkLoad := WorkLoad()}, "Aguarde", "Carregando Metodos de Análise")

      If !lWorkLoad
         MsgAlert("Não foram encontrados registros de Metodos de Analises (ZM) em tabelas genericas (SX5).", "Atenção")
         Break
      EndIf

   EndIf

   DialogSelect()

End Sequence

Return(Nil)


/*
Função    : WorkCreate
Objetivo  : Criação de Work.
Parametro : cAlias - Alias que sera aberta/carregada a Work.
Retorno   : Nil
Autor     : Alexsander Martins dos Santos
Data      : 27/08/2007
Empresa   : Rust Engenharia/Resinar
*/

User Function WorkCreate(cAlias)

Local cRet
Local aStruct
Local aGetArea := GetArea()

Begin Sequence

   If SM0->M0_CODIGO <> "02" .and. SM0->M0_CODIGO <> "04" .AND. SM0->M0_CODIGO <> "05"  // George - Resinar e Ananse E YAN 17/11/16
      Break
   EndIf

   Do Case

      Case cAlias == "WorkSZ1"

         aStruct := { { "Z1_FLAG",   "C", 02, 00 },;
                      { "Z1_CODMET", "C", 06, 00 },;
                      { "Z1_DSCMET", "C", 60, 00 },;
                      { "Z1_MI",     "C", 10, 00 },;
                      { "Z1_MF",     "C", 10, 00 },;
                      { "Z1_UM",     "C", 02, 00 },;
                      { "Z1_DESCPO", "C", 40, 00 } }

      Case cAlias == "WorkSZ2"

         aStruct := { { "Z2_LOTE",   "C", 13, 00 },;
                      { "Z2_QUANT",  "N", 12, 02 } }

   EndCase

   /*
   Criação da Work.
   */
   cRet := CriaTrab(aStruct, .T.)

   /*
   Abertura da Work.
   */
   dbUseArea(.T.,, cRet, cAlias, .F., .F.)

End Sequence

RestArea(aGetArea)

Return(cRet)


/*
Função    : WorkLoad
Objetivo  : Carregamento da work.
Parametro : Nil
Retorno   : .T. - Metodos de Analise carregados.
            .F. - Metodos de Analise não carregados.
Autor     : Alexsander Martins dos Santos
Data      : 27/08/2007
Empresa   : Rust Engenharia/Resinar
*/

Static Function WorkLoad()

Local aGetArea := GetArea()
Local lRet     := .F.
Local cSQL

Begin Sequence

   /*
   SQL para contagem.
   */
   cSQL := "SELECT "
   cSQL += "COUNT(*) AS _ROWCOUNT "

   cSQL += "FROM "
   cSQL += RetSQLName("SX5") + " AS SX5 "

   cSQL += "WHERE "
   cSQL += "SX5.X5_FILIAL = '"+xFilial("SX5")+"' AND "
   cSQL += "SX5.X5_TABELA = 'ZM' AND "
   cSQL += "SX5.D_E_L_E_T_ <> '*' "

   TCQuery cSQL Alias "RecordSet" New

   If RecordSet->_ROWCOUNT = 0
      Break
   EndIf

   ProcRegua(RecordSet->_ROWCOUNT)

   RecordSet->(dbCloseArea())

   /*
   SQL para ETL.
   */
   cSQL := "SELECT "
   cSQL += "SX5.X5_CHAVE, "
   cSQL += "SX5.X5_DESCRI, "
   cSQL += "SZ1.Z1_MI, "
   cSQL += "SZ1.Z1_MF, "
   cSQL += "SZ1.Z1_UM, "
   cSQL += "SAH.AH_DESCPO, "
   cSQL += "SZ1.Z1_FLAG "

   cSQL += "FROM "
   cSQL += RetSQLName("SX5") + " AS SX5 "

   cSQL += "LEFT OUTER JOIN "
   cSQL += RetSQLName("SZ1") + " AS SZ1 "
   cSQL += "ON '"+xFilial("SZ1")+"'+'"+M->B1_COD+"'+SX5.X5_CHAVE+SX5.D_E_L_E_T_ = SZ1.Z1_FILIAL+SZ1.Z1_CODPRO+SZ1.Z1_CODMET+SZ1.D_E_L_E_T_ "

   cSQL += "LEFT OUTER JOIN "
   cSQL += RetSQLName("SAH") + " AS SAH "
   cSQL += "ON '"+xFilial("SAH")+"'+SZ1.Z1_UM+SZ1.D_E_L_E_T_ = SAH.AH_FILIAL+SAH.AH_UNIMED+SAH.D_E_L_E_T_ "

   cSQL += "WHERE "
   cSQL += "SX5.X5_FILIAL = '"+xFilial("SX5")+"' AND "
   cSQL += "SX5.X5_TABELA = 'ZM' AND "
   cSQL += "SX5.D_E_L_E_T_ <> '*' "

   TCQuery cSQL Alias "RecordSet" New

   TCSetField("RecordSet", "Z1_FLAG", "L", 1, 0)

   While RecordSet->(!Eof())

      WorkSZ1->(dbAppend())
      WorkSZ1->Z1_CODMET := RecordSet->X5_CHAVE
      WorkSZ1->Z1_DSCMET := RecordSet->X5_DESCRI
      WorkSZ1->Z1_MI     := RecordSet->Z1_MI
      WorkSZ1->Z1_MF     := RecordSet->Z1_MF
      WorkSZ1->Z1_UM     := RecordSet->Z1_UM
      WorkSZ1->Z1_DESCPO := RecordSet->AH_DESCPO
      WorkSZ1->Z1_FLAG   := If(RecordSet->Z1_FLAG, cGetMark, "")

      RecordSet->(dbSkip())

   End

   RecordSet->(dbCloseArea())

   lRet := .T.

End Sequence

RestArea(aGetArea)

Return(lRet)


/*
Função    : WorkErase
Objetivo  : Exclusão de work.
Parametro : cAlias
          : cWkFileName
Retorno   : Nil
Autor     : Alexsander Martins dos Santos
Data      : 27/08/2007
Empresa   : Rust Engenharia/Resinar
*/

User Function WorkErase(cAlias, cWkFileName)

Begin Sequence

   If SM0->M0_CODIGO <> "02"  .and. SM0->M0_CODIGO <> "04" .and. SM0->M0_CODIGO <> "05" // George - Resinar e Ananse E YAN
      Break
   EndIf

   /*
   Fecha a Work
   */
   (cAlias)->(dbCloseArea())

   /*
   Exclui o arquivo fisico da Work.
   */
   fErase(cWkFileName+GetDBExtention())

End Sequence

Return(Nil)


/*
Função    : DialogSelect
Objetivo  : Dialog para associação dos metodos de analises.
Parametro : Nil
Retorno   : Nil
Autor     : Alexsander Martins dos Santos
Data      : 27/08/2007
Empresa   : Rust Engenharia/Resinar
*/

Static Function DialogSelect()

Local oDlg
Local aWkSZ1Fields
Local nOpc         := 0
Local bOk          := {|| nOpc := 1, oDlg:End()}
Local bCancel      := {|| nOpc := 0, oDlg:End()}
Local aGetArea     := GetArea()
Local cWorkSZ1Bak

/*
Objetos do MsSelect
*/
Local oMsSelect

Begin Sequence

   dbSelectArea("WorkSZ1")

   /*
   Backup da Work
   */
   cWorkSZ1Bak := CriaTrab(, .F.)
   Copy To cWorkSZ1Bak

   /*
   Definição dos campos a serem apresentados no MsSelect.
   */
   aWkSZ1Fields := {{ "Z1_FLAG",                "", " "               },;
                    { {|| WorkSZ1->Z1_CODMET }, "", "Metodo"          },;
                    { {|| WorkSZ1->Z1_DSCMET }, "", "Descrição"       },;
                    { {|| WorkSZ1->Z1_MI     }, "", "Metrica Inicial" },;
                    { {|| WorkSZ1->Z1_MF     }, "", "Metrica Final"   },;
                    { {|| WorkSZ1->Z1_DESCPO }, "", "Unid.Medida"     }}

   WorkSZ1->(dbGoTop())

   Define MsDialog oDlg Title "Associação dos Metodos de Analises" From 00, 00 To 400, 852 Of oMainWnd Pixel

   oMsSelect := MsSelect():New("WorkSZ1", "Z1_FLAG",, aWkSZ1Fields, @lInverte, @cGetMark, {16, 04, 197, 424})
   oMsSelect:bAval := {|| FlagMark()}

   Activate MsDialog oDlg On Init EnchoiceBar(oDlg, bOk, bCancel) Centered

   /*
   Restaura Backup da Work
   */
   If nOpc = 0

      WorkSZ1->(__dbZap())
      Append From cWorkSZ1Bak

      /*
      Exclusão do arquivo de Backup.
      */
      fErase(cWorkSZ1Bak+GetDBExtention())

   EndIf

End Sequence

RestArea(aGetArea)

Return(Nil)

/*
Função    : FlagMark
Objetivo  : Marcar e desmarcar checkbox do MsSelect.
Parametro : Nil
Retorno   : Nil
Autor     : Alexsander Martins dos Santos
Data      : 27/08/2007
Empresa   : Rust Engenharia/Resinar
*/

Static Function FlagMark()

Begin Sequence

   Do Case

      Case WorkSZ1->Z1_FLAG == cGetMark

         WorkSZ1->Z1_FLAG := ""

      OtherWise

         If DialogEdit()
            WorkSZ1->Z1_FLAG := cGetMark
         EndIf

   End Case

End Sequence

Return(Nil)


/*
Função    : DialogEdit
Objetivo  : Edição da linha do MsSelect.
Parametro : Nil
Retorno   : .T. - Confirmado
            .F. - Cancelado
Autor     : Alexsander Martins dos Santos
Data      : 28/08/2007
Empresa   : Rust Engenharia/Resinar
*/

Static Function DialogEdit()

Local bOk     := {|| lRet := .T., If(ValidEdit(), oDlg:End(),)}
Local bCancel := {|| lRet := .F., oDlg:End()}
Local lRet    := .F.
Local oFontBold
Local oDlg

/*
Objetos e variaveis para campos.
*/
Private oGetMI, cGetMI
Private oGetMF, cGetMF
Private oGetUM, cGetUM
Private oGetDSCUM, cGetDSCUM

Begin Sequence

   /*
   Atribuição de conteúdo as variaveis.
   */
   cGetMI    := WorkSZ1->Z1_MI
   cGetMF    := WorkSZ1->Z1_MF
   cGetUM    := WorkSZ1->Z1_UM
   cGetDSCUM := WorkSZ1->Z1_DESCPO

   Define MsDialog oDlg Title "Regra" From 00, 00 To 140, 560 Of oMainWnd Pixel

   oFontBold := TFont():New("Arial", -11,,, .T.,,,,, .F.)

   @ 17, 05 Say "Metodo" Font oFontBold Of oDlg Pixel
   @ 25, 06 Say WorkSZ1->Z1_CODMET Of oDlg Pixel

   @ 17, 39 Say "Descrição" Font oFontBold Of oDlg Pixel
   @ 25, 40 Say WorkSZ1->Z1_DSCMET Of oDlg Pixel

   @ 39, 05 Say "Medida Inicial" Font oFontBold Of oDlg Pixel
   @ 47, 05 MsGet oGetMI Var cGetMI Picture X3Picture("Z1_MI") Size 50, 09 Of oDlg Pixel

   @ 39, 59 Say "Medida Final" Font oFontBold Of oDlg Pixel
   @ 47, 59 MsGet oGetMF Var cGetMF Picture X3Picture("Z1_MF") Size 50, 09 Of oDlg Pixel

   @ 39, 115 Say "UM" Font oFontBold Of oDlg Pixel
   @ 47, 115 MsGet oGetUM Var cGetUM Picture "@!" F3 "SAH" Valid (Vazio() .and. gatilho_UM()) .or. (ExistCpo("SAH", cGetUM, 1) .and. gatilho_UM()) Size 20, 09 Of oDlg Pixel

   @ 39, 139 Say "Descrição" Font oFontBold Of oDlg Pixel
   @ 47, 139 MsGet oGetDscUM Var cGetDscUM Picture "@!" Size 130, 09 When .F. Of oDlg Pixel

   Activate MsDialog oDlg On Init EnchoiceBar(oDlg, bOk, bCancel) Centered

   If lRet

      WorkSZ1->Z1_MI     := cGetMI
      WorkSZ1->Z1_MF     := cGetMF
      WorkSZ1->Z1_UM     := cGetUM
      WorkSZ1->Z1_DESCPO := cGetDscUM

      If Empty(cGetMI) .or. Empty(cGetMF) .or. Empty(cGetUM)
         lRet := .F.
      EndIf

   EndIf

End Sequence

Return(lRet)


/*
Função    : gatilho_UM
Objetivo  : Gatilho da unidade de medida.
Parametro : Nil
Retorno   : .T.
Autor     : Alexsander Martins dos Santos
Data      : 28/08/2007
Empresa   : Rust Engenharia/Resinar
*/

Static Function gatilho_UM()

Begin Sequence

   If Empty(cGetUM)
      cGetDscUM := ""
   Else
      cGetDscUM := GetAdvFVal("SAH", "AH_DESCPO", xFilial("SAH")+cGetUM, 1, "")
   EndIf

End Sequence

Return(.T.)


/*
Função    : ValidEdit
Objetivo  : Validação da digitação
Parametro : Nil
Retorno   : .T. - Dados consistentes
            .F. - Dados inconsistentes
Autor     : Alexsander Martins dos Santos
Data      : 28/08/2007
Empresa   : Rust Engenharia/Resinar
*/

Static Function ValidEdit()

Local lRet := .F.

Begin Sequence

   Do Case

      Case Empty(cGetMI) .and. Empty(cGetMF) .and. Empty(cGetUM)
         lRet := .T.

      Case !Empty(cGetMI) .and. !Empty(cGetMF) .and. !Empty(cGetUM)
         lRet := .T.

      OtherWise
         MsgStop("Dados Incompletos.", "Atenção")

   End Case

End Sequence

Return(lRet)