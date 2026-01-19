/*/{Protheus.doc} User Function F110CPOS
PE Alteração de exibição dos campos a serem exibidos na baixa a receber aut
@author Thabata Castilho
@since 28/07/2023
@version 1.0
/*/
User Function F110CPOS()
Local aCmp := ParamIxb
Local aRet := {}
Local nI := 0

//colocar os campos da tela conforme ordem
Local cExibe := "E1_OK|E1_FILIAL|E1_PREFIXO|E1_NUM|E1_PARCELA|E1_TIPO|E1_NOMCLI|E1_NFELETR"
      cExibe := cExibe + "|E1_NATUREZ|E1_PORTADOR|E1_CLIENTE|E1_LOJA|E1_EMISSAO|E1_VENCTO|E1_VENCREA|E1_VALOR|E1_BASEIRF"

Aadd(aRet,{"E1_OK","","",""})
Aadd(aRet,{"E1_FILIAL","","Filial",""})
Aadd(aRet,{"E1_NFELETR","","NF Eletr",""})
Aadd(aRet,{"E1_PREFIXO","","Prefixo",""})
Aadd(aRet,{"E1_NUM","","No. Titulo",""})
Aadd(aRet,{"E1_PARCELA","","Parcela",""})
Aadd(aRet,{"E1_TIPO","","Tipo",""})
Aadd(aRet,{"E1_NATUREZ","","Natureza",""})
Aadd(aRet,{"E1_PORTADOR","","Portador",""})
Aadd(aRet,{"E1_CLIENTE","","Cliente",""})
Aadd(aRet,{"E1_LOJA","","Loja",""})
Aadd(aRet,{"E1_NOMCLI","","Nome Cliente",""})
Aadd(aRet,{"E1_EMISSAO","","DT Emissao",""})
Aadd(aRet,{"E1_VENCTO","","Vencimento",""})
Aadd(aRet,{"E1_VENCREA","","Vencto Real",""})
Aadd(aRet,{"E1_VALOR","","Vlr. Titulo",""})
Aadd(aRet,{"E1_BASEIRF","","Base Imposto",""})

For ni := 1 to Len(aCmp)
    If !(Alltrim(aCmp[nI][1]) $ cExibe)
        Aadd(aRet, aCmp[nI])
    EndIf    
Next ni

Return aRet
