#include 'rwmake.ch'

User function sd1sg2()

	Local cFiltro := ''
	Local nPosOP := aScan(aHeadd1,{|x| AllTrim(x[2]) == 'D1_OP'})
    
	cFiltro += "@G2_PRODUTO = '"+POSICIONE('SC2',1,XFILIAL('SC2')+aColSD1[n][nPosOP],'C2_PRODUTO')+"' and D_E_L_E_T_='' AND G2_CODIGO = '" + POSICIONE('SC2',1,XFILIAL('SC2')+aColSD1[n][nPosOP],'C2_ROTEIRO') + "'"
		
return cFiltro              

                                                                                                                                    