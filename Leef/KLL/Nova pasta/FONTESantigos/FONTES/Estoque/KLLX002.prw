#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLX002
Rotina de Cadastro de Usuário x Armazéns permitidos para 
transferências

@type function
@author Rafael Scheibler
@since 28/01/2021
@version P12.1.25

@return null
/*/
User Function KLLX002

Local cUserPerm	:= ALLTRIM(GETMV("ES_USRCTRA"))
Local cUserAtu  := RetCodUsr()

Local aRotAdic :={}
Local bPre 		:= {||/*MsgAlert('Chamada antes da função')*/}
Local bOK  		:= {||/*MsgAlert('Chamada ao clicar em OK')*/, .T.}
Local bTTS 		:= {||/*MsgAlert('Chamada durante transacao')*/}
Local bNoTTS	:= {||/*MsgAlert('Chamada após transacao')*/}

Private cAlias := "ZZF"

Private cCadastro := "Cadastro Usuários x Armazéns"
Private aRotina := {}
Private aCampos :={}

//Verifica se o usuário pode abrir a rotina
if !cUserAtu $ cUserPerm
    MsgAlert("Usuário não permitido para a rotina","F I M")
    Return
endif

AADD(aRotina,{"Pesquisar" ,"AxPesqui"  ,0,1})
AADD(aRotina,{"Visualizar","AxVisual"  ,0,2})
AADD(aRotina,{"Incluir"   ,"AxInclui"  ,0,3})
AADD(aRotina,{"Alterar"   ,"AxAltera"  ,0,4})
AADD(aRotina,{"Excluir"   ,"AxDeleta"  ,0,5})

AxCadastro(cAlias,cCadastro,"U_ZZFDelOk()","U_ZZFAddOK()",aRotAdic,bPre,bOK,bTTS,bNoTTS,,,,,)

Return(.T.)

//Rotina para Exclusão do Registro
User Function ZZFDelOk()

	If MsgYesNo("Você tem certeza que deseja excluir o usuário "+alltrim(ZZF->ZZF_USER)+" - "+alltrim(FwGetUserName(ZZF->ZZF_USER))+"?")
		RecLock("ZZF",.F.)
			ZZF->( dbDelete() )
		MsUnLock()
	endif

Return

//Validacao Adição/Alteração Registro
User Function ZZFAddOK()
Local lret := .f.

IF INCLUI
	IF DBSEEK(XFILIAL("ZZF")+M->ZZF_USER)//ZZF_FILIAL+ZZF_COD
		MsgAlert("Este usuário já está cadastrado! Verifique!","A T E N Ç Ã O")
	ELSE
		lret := .t.
	ENDIF
ELSE
    lRet := .t.
ENDIF

Return lret


//Valida Campos com Armazém
User Function VldArmZZF()

Local lRet      := .t.
Local cCampo    := __ReadVar
Local aLocais   := {}
Local i
Local cVerifica := AllTrim(&cCampo)

//Verifica caracteres diferentes de Numeros e ;
For i:=1 to Len(cVerifica)
    cCaractere := SubStr( cVerifica, i, 1 )
    if cCaractere <> "0" .and. ;
       cCaractere <> "1" .and. ;
       cCaractere <> "2" .and. ;
       cCaractere <> "3" .and. ;
       cCaractere <> "4" .and. ;
       cCaractere <> "5" .and. ;
       cCaractere <> "6" .and. ;
       cCaractere <> "7" .and. ;
       cCaractere <> "8" .and. ;
       cCaractere <> "9" .and. ;
       cCaractere <> ";"

        Alert("Caractere digitado inválido >>> " + cCaractere + "<<<")
        Return .f.

    endif

    if i == Len(cVerifica) .and. cCaractere == ";"

        Alert("Último caractere não pode ser  'ponto e vírgula' - Verifique")
        Return .f.

    endif
Next i

if Len(alltrim(&cCampo)) > 2 //Tem mais que 2 caracteres digitados
    
    //verifica sem tem separações por ;
    if !AT( ";", &cCampo ) > 0 
        Alert("Separe os armazéns por ponto e vírgula.")
        Return .f.
    endif
    
    //ADICIONA OS ARMAZENS NO ARRAY
    aLocais := StrTokArr( alltrim(M->ZZF_ORPERM), ";" )

else
    //ADICIONA O ARMAZEM NO ARRAY
    aadd(aLocais,alltrim(M->ZZF_ORPERM))
endif

For i:=1 to len(aLocais)
    DBSelectArea("NNR")
    DBSetOrder(1) //NNR_FILIAL+NNR_CODIGO
    IF !DBSeek(xFilial("NNR")+aLocais[i])
        Alert("Armazém inválido - " + ALLTRIM(aLocais[i]) + ". Verifique!")
        Return .f.
    ENDIF
Next

Return lRet
