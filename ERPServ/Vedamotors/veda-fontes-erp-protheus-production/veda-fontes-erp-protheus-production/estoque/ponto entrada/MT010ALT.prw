
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  MT010ALT  º Autor ³ Willian Wamser      º Data ³  20/04/22   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao: Ponto de Entrada para complementar a alteração no cadastro  º±±
±±ºDescricao: do Produto.                                                 º±±
±±ºEm que ponto: Após alterar o Produto,este Ponto de Entrada nem confirmaº±±
±±ºEm que ponto: nem cancela a operação, deve ser utilizado para gravar   º±±
±±ºEm que ponto: arquivos/campos do usuário, complementando a alteração.  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºLocalização: A010Altera                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MT010ALT()
    
    Local aArea := GetArea()
  
    If(SuperGetMV("MT010PC2UN",.F.,"/C/D/"))
        
        If(SB5->B5_EAN14MT<>"S") //Se não for EAN14 Multiplo

            If(SB5->B5_EAN141B=='2')
                    
                RecLock('SB1', .F.)
                    SB1->B1_CONV:=SB5->B5_EAN141
                    SB1->B1_TIPCONV:='D'
                    SB1->B1_SEGUM:='CX'
                SB1->(MsUnlock())

                ElseIf (SB5->B5_EAN142B=='2')
                    
                    RecLock('SB1', .F.)
                        SB1->B1_CONV:=SB5->B5_EAN142
                        SB1->B1_TIPCONV:='D'
                        SB1->B1_SEGUM:='CX'
                    SB1->(MsUnlock())

                ElseIf (SB5->B5_EAN143B=='2')
                    
                    RecLock('SB1', .F.)
                        SB1->B1_CONV:=SB5->B5_EAN143
                        SB1->B1_TIPCONV:='D'
                        SB1->B1_SEGUM:='CX'
                    SB1->(MsUnlock())

                ElseIf (SB5->B5_EAN144B=='2')
                
                    RecLock('SB1', .F.)
                        SB1->B1_CONV:=SB5->B5_EAN144
                        SB1->B1_TIPCONV:='D'
                        SB1->B1_SEGUM:='CX'
                    SB1->(MsUnlock())
                    
                ElseIf (SB5->B5_EAN145B=='2')
                    
                    RecLock('SB1', .F.)
                        SB1->B1_CONV:=SB5->B5_EAN145
                        SB1->B1_TIPCONV:='D'
                        SB1->B1_SEGUM:='CX'
                    SB1->(MsUnlock())

                ElseIf (SB5->B5_EAN146B=='2')

                    RecLock('SB1', .F.)
                        SB1->B1_CONV:=SB5->B5_EAN146
                        SB1->B1_TIPCONV:='D'
                        SB1->B1_SEGUM:='CX'
                    SB1->(MsUnlock())

                ElseIf (SB5->B5_EAN147B=='2')
                    
                    RecLock('SB1', .F.)
                        SB1->B1_CONV:=SB5->B5_EAN147
                        SB1->B1_TIPCONV:='D'
                        SB1->B1_SEGUM:='CX'
                    SB1->(MsUnlock())

                ElseIf (SB5->B5_EAN148B=='2')
                    
                    RecLock('SB1', .F.)
                        SB1->B1_CONV:=SB5->B5_EAN148
                        SB1->B1_TIPCONV:='D'
                        SB1->B1_SEGUM:='CX'
                    SB1->(MsUnlock())

            EndIf
        ElseIf(SB5->B5_EAN14MT=="S") //Se for EAN14 Multiplo
            RecLock('SB1', .F.)
                SB1->B1_CONV:=1
                SB1->B1_TIPCONV:='D'
                SB1->B1_SEGUM:='UN'
            SB1->(MsUnlock())
        EndIf
        
        RestArea(aArea)

    EndIf

    If(SB5->B5_CODCAT<>'' .and. !Empty(SB5->B5_CODCAT))
        U_inAltACV(SB1->B1_COD,SB5->B5_CODCAT)
    EndIf

Return
