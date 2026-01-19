Static Function SLDINSUF()
oBrw1:oBrowse:lUseDefaultColors := .F.
oBrw1:oBrowse:SetBlkBackColor({|| GETDCLR(oBrw1:aCols,oBrw1:nAt,aHoBrw1)})

//aq a função para mudar a cor de acordo com a regra que criei
Static Function GETDCLR(aLinha,nLinha,aHeader) // controla as cores da linha
Local nCor1    := RGB(255,0,0)
Local nCor2    := 16776960 // Ciano - RGB(0,255,255)
Local nCor3    := RGB(255,255,255) // Branco - RGB(255,255,255)
Local nUsado   := Len(aHeader)+1
Local nRet     := nCor3
//99=CMZC;97=CDAJU;01=LOJA ;00=DEFINA CD;NN=SEM ESTOQUE       

IF !SETEMTK() // SALDO INSUFICIENTE
     nRet := nCor1
EndIf
Return nRet 

Static Function SETEMTK()
// Função chamada via Validação do Campo M-> C6_QTDVEN
// Parametros M->C6_PRODUTO,M->C6_QTDVEN
Local aArea := GetArea()
Local _QTDB := 0 
_Produto := aCols[n,GdFieldPos("C6_PRODUTO")]
_Qtdven  := aCols[n,GdFieldPos("C6_QTDVEN")]
DbSelectArea("SB2")      
DbSetOrder(1)            
DbGoTop()
If DbSeek(xFilial("SB2")  + _Produto)
 While !EOF() .and. (SB2->B2_COD=_Produto)
    if SB2->B2_LOCAL<>'EX'
       dbSkip()
       loop
    endif 
    _QTDB += (SB2->B2_QATU - (SB2->B2_RESERVA + SB2->B2_QEMP))
	dbSkip()
 enddo
 if _Qtdven > _QTDB
    RestArea( aArea )
    return(.F.)
 endif
endif
RestArea( aArea )
return(.t.)