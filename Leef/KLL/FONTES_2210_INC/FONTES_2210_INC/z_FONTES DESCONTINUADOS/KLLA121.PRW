//ALTERACAO DE PEDIDOS DE VENDAS
#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"

#Define ENTER  Chr(10) + Chr (13) // SALTO DE LINHA (CARRIAGE RETURN + LINE FEED)

/*/{Protheus.doc} KLLA121
Rotina de manutenção de Pedidos de Compra
- Grid com campos editáveis - Nao interfere nas liberacoes e padrao MATA121

@type function
@author Rafael Scheibler
@since 16/02/2021
@version P12.1.25

@return char
/*/
User Function KLLA121()

Local oDlg, oPanel
Local nCont
Local cPerg        := FunName()
Local aSize        := MsAdvSize(.F.)
Local nMSEsq       := aSize[7]        //Margem Superior Esquerda
Local nMIEsq       := 0            //Margem Inferior Esquerda
Local nMIDir       := aSize[6]        //Margem Superior Direita
Local nMSDir       := aSize[5]      //Margem Inferior Direita
Local nWidth       := 0
Local bConfirma    := {||GravaDados(),oDlg:End()}
Local bClose       := {||oDlg:End()}

Private cProduto   := Space(TamSx3("C6_PRODUTO")[1])
Private cCnpj      := Space(TamSx3("A1_CGC")[1])
Private aCampos    := {}, aColunas := {}, aBrowse    := {}, aFields := {}, aSeek := {}, aFiltro := {}
Private aDados     := {}
Private lEditar    := .T.
Private lItemPC    := .T.
Private oItemPC    := Nil
Private oBrowse    := FWBrowse():New()
Private oProduto, oCnpj, btnConfirma, btnClose

Private cAliasX3 := ""
Private cEditavel := ""
Private cCampoAtu := ""
Private aDadosAtu := {} //Linha atualizada + um x no campo 

If !Pergunte(cPerg,.T.)
     return
endif

/* Definição de campos que serão exibidos na visualização. */
aCampos:= {"C7_NUM", "C7_ITEM", "C7_PRODUTO", "C7_DESCRI", "C7_QUANT", "C7_QUJE", "SALDO" ,"C7_EMISSAO", "C7_DATPRF", "C7_DINICQ","C7_RESIDUO","C7_NUMSC","C7_ITEMSC"}
cEditavel := "C7_DATPRF,C7_DINICQ,C7_QUANT,C7_RESIDUO"

Define MsDialog oDlg Title "Altercao Pedidos de Compra PCP" From nMSEsq,nMIEsq To nMIDir,nMSDir Of oMainWnd Pixel STYLE nOR( WS_VISIBLE, WS_POPUP )
oDlg:lMaximized := .T.

SetKey(VK_F12, {|| Pergunte("KLLA121",.T.) , PsqDados() } ) //Criando tecla de atalho

/* Parte superior */
cAliasX3 := GetNextAlias()
OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,cAliasX3,"SX3",Nil,.F.)

For nCont := 1 To Len(aCampos)

     //Alimenta com o campo atual
     cCampoAtu := aCampos[nCont]

     dbSelectArea(cAliasX3)
     (cAliasX3)->(dbSetOrder(2))
     if (cAliasX3)->(dbSeek(cCampoAtu))
     
          aAdd( aColunas , MontaColunas("{|| aDados[oBrowse:nAt,"+cValToChar(nCont)+"] }",aDados,.T.) )
          
          If (cAliasX3)->X3_CONTEXT <> "V" // Apenas campos REAIS
               aAdd(aFields, { ;
                    (cAliasX3)->X3_CAMPO  , ;
                    (cAliasX3)->X3_TITULO , ;
                    (cAliasX3)->X3_TIPO   , ;
                    (cAliasX3)->X3_TAMANHO, ;
                    (cAliasX3)->X3_DECIMAL, ;
                    (cAliasX3)->X3_PICTURE, ;
                    AllTrim(X3CBox()), ;
                    (cAliasX3)->X3_F3, ;
                    {|| .T. }, ;
                    Nil ;
                    })

               //Montar filtro de pesquisa de determinados campos
               If Alltrim((cAliasX3)->X3_CAMPO)$"C7_NUM|C7_ITEM|C7_PRODUTO"
                    Aadd(aFiltro, {(cAliasX3)->X3_CAMPO, (cAliasX3)->X3_TITULO, (cAliasX3)->X3_TIPO, (cAliasX3)->X3_TAMANHO, 5, PesqPict((cAliasX3)->X3_ARQUIVO, (cAliasX3)->X3_CAMPO, )})
                    Aadd(aSeek  , {(cAliasX3)->X3_TITULO, {{"",(cAliasX3)->X3_TIPO, (cAliasX3)->X3_TAMANHO, (cAliasX3)->X3_TAMANHO, 5, (cAliasX3)->X3_CAMPO}} } )
               Endif
               
          endif

     else

          if "SALDO" $ aCampos[nCont]

               aAdd( aColunas , MontaColunas("{|| aDados[oBrowse:nAt,"+cValToChar(nCont)+"] }",aDados,.F.) )

               aAdd(aFields, { ;
               "SALDO"  , ;
               "Saldo" , ;
               'N'   , ;
               12, ;
               2, ;
               "@E 999999999.99", ;
               "", ;
               "", ;
               {|| .T. }, ;
               Nil ;
               })

          endif

     EndIf
     
Next nCont

/*Browse*/
oBrowse:SetOwner(oDlg)
oBrowse:SetDescription("Ajuste de Programação MATERIAIS")
oBrowse:SetDataArray()
oBrowse:SetColumns(aColunas)
oBrowse:SetArray(aDados)
oBrowse:lHeaderClick:=.F.
oBrowse:SetLocate() // Habilita a Localização de registros
oBrowse:SetSeek(nil,aSeek)
oBrowse:SetFieldFilter(aFiltro)
oBrowse:SetEditCell( .T. )                // indica que o grid é editavel

//Habilita a coluna Quantidade
oBrowse:acolumns[05]:ledit     := lEditar //Habilita a coluna 10 como editável
oBrowse:acolumns[05]:cReadVar:= 'aDados[oBrowse:nat,05]' //Cria variavel de memoria

//Habilita a coluna Data Entrega
oBrowse:acolumns[09]:ledit     := lEditar //Habilita a coluna 10 como editável
oBrowse:acolumns[09]:cReadVar:= 'aDados[oBrowse:nat,09]' //Cria variavel de memoria

//Habilita a coluna Data IniCQ
oBrowse:acolumns[10]:ledit     := lEditar //Habilita a coluna 10 como editável
oBrowse:acolumns[10]:cReadVar:= 'aDados[oBrowse:nat,10]' //Cria variavel de memoria

//Habilita a coluna Elimina Residuo
oBrowse:acolumns[11]:ledit     := lEditar //Habilita a coluna 10 como editável
oBrowse:acolumns[11]:cReadVar:= 'aDados[oBrowse:nat,11]' //Cria variavel de memoria

oBrowse:bValidEdit  := {|| VldDados() } // valida e move o valor para o array

oBrowse:Activate()

//Faz o carregamento dos dados 
MsgRun("Aguarde ... ", "Pesquisando Pedidos de Compras ... ", {|| PsqDados()})

/*Parte inferior*/
oPanel     := tPanel():New(0, 0, "", oDlg,,,,,16777215,100,26)

nWidth       := (nMSDir/2)
btnConfirma  := TButton():New( 005, nWidth-060, "CONFIRMAR",oPanel,Nil, 060, 017,,,.F.,.T.,.F.,,.F.,,,.F. )
btnConfirma:bAction := bConfirma
btnConfirma:Enable()

btnClose  := TButton():New( 005, nWidth-125, "CANCELAR",oPanel,Nil, 060, 017,,,.F.,.T.,.F.,,.F.,,,.F. )
btnClose:bAction := bClose
btnClose:Enable()

oBrowse:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oPanel:Align:= CONTROL_ALIGN_BOTTOM

Activate MsDialog oDlg CENTERED

SetKey(VK_F5,{||})

Return


/*Validação do campo editável
colunas ativas:
09 - C7_DATPRF - ENTREGA
10 - C7_DINICQ - INICIO CQ
05 - C7_QUANT
11 - C7_RESIDUO - ELIMINA RESIDUO
*/
Static Function VldDados()

Local lRet        := .T.


     DBSelectArea("SC7")
     DBSetOrder(4) //C7_FILIAL+C7_PRODUTO+C7_NUM+C7_ITEM+C7_SEQUEN
     SC7->(DBGotop())

     _cProduto := aDados[oBrowse:nAt,03]
     _cNumero  := aDados[oBrowse:nAt,01]
     _cItem    := aDados[oBrowse:nAt,02]

     DBSeek(xFilial("SC7")+_cProduto+_cNumero+_cItem) //Apenas posiciona no registro correspondente


//Alteracao de Quantidades
IF "05" $ __READVAR

     IF aDados[oBrowse:nAt,05] <= 0
          Alert("Valores devem ser Positivos!")
          Return .f.
     ENDIF

     //Ajusto o Saldo
     aDados[oBrowse:nAt,07] := aDados[oBrowse:nAt,05] - aDados[oBrowse:nAt,06]

     //Valido o Saldo
     IF aDados[oBrowse:nAt,07] < 0
          Alert("Valores de saldo ser Positivos ou ZERO!")
          Return .f.
     ENDIF

ENDIF

//Altercao de Data Entrega
IF "09" $ __READVAR

     IF aDados[oBrowse:nAt,09] < Date() .and. SC7->C7_DATPRF <> aDados[oBrowse:nAt,09]
          MsgAlert("Não é possível alterar para datas anteriores a hoje.","A T E N Ç Ã O")
          Return .f.
     ENDIF

     aDados[oBrowse:nAt,10] := aDados[oBrowse:nAt,09] //Acerta o valor do Inicio CQ - mesma data da entrada
ENDIF

//Alteração do Elimina Residuo
IF "11" $ __READVAR //Pertence("S ")
     if "S" $ aDados[oBrowse:nAt,11]
          lRet := .t.
     elseif empty(aDados[oBrowse:nAt,11]) 
          lRet := .t.
     else
          Alert("Valor inválido. Permitido (vazio) ou S (Sim) !")
          Return .f.
     endif
ENDIF
 
oBrowse:setArray(aDados)    // Forço o Browse a ler os novos valores informados.
oBrowse:Refresh()            // Refresh do Grid

//Gravo o que foi atualizado na linha corrente
if lRet .and. aScan(aDadosAtu,oBrowse:nAt) == 0
     aAdd(aDadosAtu,oBrowse:nAt)
endif

Return ( lRet )

//função responsável em popular o browse
Static Function PsqDados()

    Local cQuery    := ""
    
    If Len(aCampos) == 0
        Aviso("Atenção","Não há campos configuradors para exibição de grade!"+CRLF+CRLF+;
            "Entre em contato com o Administrador.",{"Fechar"},1)
        Return
    Endif
    
    Begin Sequence
        
        cQuery := "SELECT C7_NUM, C7_ITEM, C7_PRODUTO, C7_DESCRI, C7_QUANT, C7_QUJE, C7_QUANT - C7_QUJE AS SALDO ,C7_EMISSAO, C7_DATPRF, C7_DINICQ,C7_RESIDUO,C7_NUMSC,C7_ITEMSC "
        cQuery += "FROM "+RetSqlName("SC7")+" "
        cQuery += "WHERE D_E_L_E_T_ <> '*' AND C7_TIPO = '1' AND C7_FILIAL = '"+xFilial("SC7")+"' "

        cQuery += " AND ("
        cQuery += "     (C7_QUJE = 0 AND C7_QTDACLA = 0 AND C7_CONAPRO <> 'B') " //VERDES
        cQuery += "   OR(C7_QUJE <> 0 AND C7_QUJE < C7_QUANT) " //AMARELOS
        cQuery += "   OR(C7_CONAPRO = 'B' AND C7_QUJE < C7_QUANT) " //AZUIS
        cQuery += "   OR(C7_CONTRA = ' ' ) " //BRANCOS
        cQuery += ")"

        cQuery += "  AND C7_QUJE < C7_QUANT AND C7_RESIDUO <> 'S' " //NAO PEGA OS JÁ ENTREGUES (VERMELHOS) NEM RESÍDUO 

        cQuery += "  AND C7_FORNECE >= '"+MV_PAR01+"' AND C7_FORNECE <= '"+MV_PAR02+"' "
        cQuery += "  AND C7_PRODUTO >= '"+MV_PAR03+"' AND C7_PRODUTO <= '"+MV_PAR04+"' "
        cQuery += "  AND C7_DATPRF >= '"+DTOS(MV_PAR05)+"' AND C7_DATPRF <= '"+DTOS(MV_PAR06)+"' " "
       
        
        If ( SELECT("TRB") ) > 0
            dbSelectArea("TRB")
            TRB->(dbCloseArea())
        EndIf
        
        TcQuery cQuery Alias "TRB" New
        
        TRB->(DBGoTop())
        aDados := {}

        While TRB->(!Eof())
            AAdd(aDados, { TRB->C7_NUM,;
                           TRB->C7_ITEM,;
                           TRB->C7_PRODUTO,;
                           TRB->C7_DESCRI,;
                           TRB->C7_QUANT,;
                           TRB->C7_QUJE,;
                           TRB->SALDO,;
                           STOD(TRB->C7_EMISSAO),;
                           STOD(TRB->C7_DATPRF),;
                           STOD(TRB->C7_DINICQ),;
                           TRB->C7_RESIDUO,;
                           TRB->C7_NUMSC,;
                           TRB->C7_ITEMSC})
            TRB->(DBSkip())
        EndDo
        
        //Popula o array do browse        
        oBrowse:SetArray(aDados)
        //btnConfirma:Enable()
        oBrowse:Refresh()
        oBrowse:SetFocus()
        
        TRB->(DBCloseArea())
        
    End Sequence
    
Return


//função criada para montar as colunas que serão apresentadas no browse
Static Function MontaColunas(cDados,aBrowse,lPadrao)

Local oCol

oCol := FWBrwColumn():New()                       //Cria objeto

if lPadrao
     oCol:SetTitle( AllTrim((cAliasX3)->X3_TITULO) )   //Define titulo
     oCol:SetData( &(cDados))                          //Define valor
     oCol:SetType( (cAliasX3)->X3_TIPO )               //Define tipo
     oCol:SetPicture( (cAliasX3)->X3_PICTURE )         //Define picture
     oCol:SetAlign( If((cAliasX3)->X3_TIPO == "N",CONTROL_ALIGN_RIGHT,CONTROL_ALIGN_LEFT) ) //Define alinhamento
     oCol:SetSize( (cAliasX3)->X3_TAMANHO + (cAliasX3)->X3_DECIMAL )                        //Define tamanho

     IF ALLTRIM((cAliasX3)->X3_CAMPO) $ cEditavel
          oCol:SetEdit(.T.)                               //Indica se é editavel
     ELSE
          oCol:SetEdit(.F.)
     ENDIF
else

     //Pega o campo atual da variável private
     if "SALDO" $ cCampoAtu

          oCol:SetTitle("Saldo")             //Define titulo
          oCol:SetData( &(cDados))           //Define valor
          oCol:SetType( 'N' )                //Define tipo
          oCol:SetPicture( "@E 999999999.99" ) //Define picture
          oCol:SetAlign( CONTROL_ALIGN_RIGHT ) //Define alinhamento
          oCol:SetSize( 12 + 2 )             //Define tamanho
          oCol:SetEdit(.F.)

     endif


endif
    
Return oCol


//Função que gravará os dados na SC7
Static Function GravaDados()

Local i
Local _cProduto
Local _cNumero
Local _cItem

Local _dDatPRF
Local _dIniCQ
Local _nQuant
Local _cElmRes

//"C7_DATPRF,C7_DINICQ,C7_QUANT,C7_RESIDUO"

For i:=1 to len(aDadosAtu)

     DBSelectArea("SC7")
     DBSetOrder(4) //C7_FILIAL+C7_PRODUTO+C7_NUM+C7_ITEM+C7_SEQUEN
     SC7->(DBGotop())

     _cProduto := aDados[aDadosAtu[i],3]
     _cNumero  := aDados[aDadosAtu[i],1]
     _cItem    := aDados[aDadosAtu[i],2]

     _cMsgMemo := ""

     IF DBSEEK(xFilial("SC7")+_cProduto+_cNumero+_cItem)

          _dDatPRF := aDados[aDadosAtu[i],09]
          _dIniCQ  := aDados[aDadosAtu[i],10]
          _nQuant  := aDados[aDadosAtu[i],05]
          _cElmRes := aDados[aDadosAtu[i],11]

          RecLock("SC7",.F.)
               IF SC7->C7_DATPRF <> _dDatPRF
                    _cMsgMemo += "Entrega alterada de " + dtoc(SC7->C7_DATPRF) + " para " + dtoc(_dDatPRF) + ENTER
                    SC7->C7_DATPRF := _dDatPRF
               ENDIF
               IF SC7->C7_DINICQ <> _dIniCQ
                    _cMsgMemo += "Inicio CQ alterado de " + dtoc(SC7->C7_DINICQ) + " para " + dtoc(_dIniCQ) + ENTER
                    SC7->C7_DINICQ := _dIniCQ
               ENDIF
               IF SC7->C7_QUANT  <> _nQuant

                    lAumenta := SC7->C7_QUANT < _nQuant
                    
                    if lAumenta 
                         _nDif := _nQuant - SC7->C7_QUANT
                    else
                         _nDif := SC7->C7_QUANT - _nQuant
                    endif

                    _cMsgMemo += "Quant. alterada de " + cvaltochar(SC7->C7_QUANT) + " para " + cvaltochar(_nQuant) + ENTER
                    SC7->C7_QUANT  := _nQuant

                    //Atualiza informacao na SB2
                    DBSelectArea("SB2")
                    DBSetOrder(1) //B2_FILIAL+B2_COD+B2_LOCAL
                    DBSeek(xFilial("SB2")+SC7->C7_PRODUTO+SC7->C7_LOCAL)

                    IF lAumenta
                         Reclock("SB2",.f.)
                              SB2->B2_SALPEDI := SB2->B2_SALPEDI + _nDif
                         MsUnlock()
                    ELSE
                         Reclock("SB2",.f.)
                              SB2->B2_SALPEDI := SB2->B2_SALPEDI - _nDif
                         MsUnlock()
                    ENDIF

               ENDIF
               IF SC7->C7_RESIDUO <> _cElmRes
                    _cMsgMemo += "Elim. Residuo alterado de  " + SC7->C7_RESIDUO + " para " + _cElmRes + ENTER
                    SC7->C7_RESIDUO := _cElmRes
               ENDIF

               IF !EMPTY(_cMsgMemo)
                    SC7->C7_X_OBS := SC7->C7_X_OBS + ENTER + dtoc(Date()) + ": " + _cMsgMemo + " - User: " + cUserName
               ENDIF
               
          MsUnlock()

     ELSE

          MsgAlert("Não foi possível atualizar os dados do Pedido " + _cNumero + " - Item " + _cItem,"A T E N Ç Ã O")

     ENDIF

Next


MsgInfo("Processo Finalizado!","F I M")

Return
