#Include 'Totvs.ch'
#Include 'rwmake.ch'
#Include 'FWMVCDEF.ch'
User Function XMLENV01()
Local aParam    := PARAMIXB
//Local aProd     :=PARAMIXB[1]
lOCAL aArea		:= SD2->(GetArea())
Local cDescri:=""

dbSelectArea("SD2")
dbSetOrder(3)
dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
WHILE D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA==xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA .AND. !EOF()
	cDescri+=Alltrim(Posicione("SC6",1,xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_COD,"C6_DESCRI"))+" R$ "+Transform(SD2->D2_TOTAL,"@e 999,999,999.99")+CHR(10)+CHR(13)
	dbskip()
End         

aParam[15]:=cDescri  
aParam[1,1,4]:=cDescri  
aParam[1,1,41]:=cDescri  
   
RestArea(aArea)

Return aParam