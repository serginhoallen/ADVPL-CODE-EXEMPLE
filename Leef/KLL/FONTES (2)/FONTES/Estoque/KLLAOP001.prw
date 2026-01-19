#INCLUDE "PROTHEUS.CH"

User Function KLLAOP001() 
    Local aVetor    := {} 
    Local aRet      := {}
    Local aParamBox := {}
    Local nOpc      := 7 //-7) Encerramento
    Local ni        := 0
    Local ValidaData:= 0

    aAdd(aParamBox,{1,"Data Inicial"  ,Ctod(Space(8)),"","","","",50,.F.}) // Data Inicial

    aAdd(aParamBox,{1,"Data Final"  ,Ctod(Space(8)),"","","","",50,.F.}) // Data Final

    aAdd(aParamBox,{1,"OP Inicial"  ,Space(11),"","","","",50,.F.}) // Op Inicial

    aAdd(aParamBox,{1,"OP Final"  ,"99999999999","","","","",50,.F.}) // Op Final

    If ParamBox(aParamBox,"Seleção",@aRet)
        if Len(aRet) > 0
            For ni:=1 To 2
                if DTOC(aRet[ni]) == NIL
                    Alert("Data informada é inválida")
                    Validadata := 1
                Endif
            Next
    
            if ValidaData == 0
                lMsErroAuto := .F.  
                BEGINSQL ALIAS "TRBSC2"
                SELECT SC2.C2_NUM || SC2.C2_ITEM || SC2.C2_SEQUEN OP, SC2.C2_FILIAL, SC2.C2_LOCAL,
                    SC2.C2_PRODUTO, SC2.R_E_C_N_O_ RECSC2, SD3.R_E_C_N_O_ RECSD3
                    FROM %Table:SC2% SC2 INNER JOIN  %Table:SD3% SD3 
                                        ON ( C2_FILIAL = D3_FILIAL AND 
                                        SC2.C2_NUM || SC2.C2_ITEM || SC2.C2_SEQUEN = D3_OP AND 
                                        SD3.%notDel%)
                WHERE SC2.C2_FILIAL = %xFilial:SC2% AND         
                    SC2.C2_EMISSAO BETWEEN %Exp:aRet[1]% AND %Exp:aRet[2]% AND
                    SC2.C2_NUM || SC2.C2_ITEM || SC2.C2_SEQUEN BETWEEN %Exp:aRet[3]% AND %Exp:aRet[4]% AND
                    SC2.%notDel%      AND
                    SC2.C2_DATRF = '        '      
                ENDSQL

                DbSelectArea("TRBSC2")
	            DbGotop()
        
                while !Eof()

                    aVetor := {;
                        {"D3_FILIAL",TRBSC2->C2_FILIAL ,NIL},;
                        {"D3_OP"    ,TRBSC2->OP        ,NIL},;
                        {"D3_COD"   ,TRBSC2->C2_PRODUTO,NIL},;
                        {"D3_LOCAL" ,TRBSC2->C2_LOCAL  ,NIL},;
                        {"INDEX"    ,1                 ,NIL}}

                    DBSelectArea("SC2")
                    DBGoto( TRBSC2->RECSC2 )

                    DBSelectArea("SD3")
                    DBGoto( TRBSC2->RECSD3 )
                    MSExecAuto({|x, y| mata250(x, y)},aVetor, nOpc )     
            
                    DbSelectArea("TRBSC2")
                    DbSkip()
                EndDo
            
                MsgInfo( "OK", "Procedimento concluído!" )
                TRBSC2->(dbCloseArea())
            EndIf
        EndIf
    EndIf      
Return
