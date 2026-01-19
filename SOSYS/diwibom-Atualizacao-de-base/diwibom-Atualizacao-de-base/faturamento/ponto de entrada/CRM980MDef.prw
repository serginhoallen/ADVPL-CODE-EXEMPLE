#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

User Function CRM980MDef()
    Local aRotina := {}
    Local cUser := upper(alltrim(substr(cUsername,1,15)))                             
    //----------------------------------------------------------------------------------------------------------
    // [n][1] - Nome da Funcionalidade
    // [n][2] - Função de Usuário
    // [n][3] - Operação (1-Pesquisa; 2-Visualização; 3-Inclusão; 4-Alteração; 5-Exclusão)
    // [n][4] - Acesso relacionado a rotina, se esta posição não for informada nenhum acesso será validado
    //----------------------------------------------------------------------------------------------------------
    aAdd(aRotina, {"Transf Litros" ,"U_ML_TRALIT" ,0,3, 0} )  
    aAdd(aRotina, {"Imp.Lista Tab.Preco","U_DW_LITABPRE" ,0,3, 0} )   
    aAdd(aRotina, {"Troca Rota" ,"U_DW_VENMUNI" ,0,3, 0} )
    if alltrim(cUser) $ GETMV("ML_ALTCOND")
        aAdd(aRotina, {"Alt. Cond Pag","U_DW_ALTCOND" ,0,3, 0} )
    endif
    if alltrim(cUser) $ GETMV("DW_ALTLATI")
        aAdd(aRotina, { OemToAnsi("Alt. Coordenadas" )     ,"U_DW_ALTLATI" ,0,3, 0} )
    endif
    if alltrim(FWCodEmp()) == "01"
        if alltrim(cUser) $ UPPER(GETMV("DW_B2BFIN"))
            aAdd(aRotina, {"Envia Status ao B2B","U_DW_B2BFIN" ,0,3, 0} )
        endif
    endif
Return( aRotina )
