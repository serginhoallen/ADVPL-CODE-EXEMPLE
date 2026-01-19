#Include 'TOTVS.CH'
#Include 'PROTHEUS.CH'
#Include 'rwmake.ch'
#Include 'FWMVCDEF.ch'
User Function XMLENV01()
	Local aParam    := PARAMIXB
	Local aProd     := aParam[1]   // aProd
	lOCAL aArea		:= SD2->(GetArea())
	Local aAreaC6 	:= SC6->(GetArea())
	Local cDescri:=""
	Local cMsnNF := ''
	Private ltemObs := (SC5->(FIELDPOS("C5_DESPM")) > 0)
	dbSelectArea("SD2")
	SD2->(dbSetOrder(3))
	SD2->(dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
	if ltemObs
		cMsnNF:=Posicione("SC5",1,xFilial('SC5')+SD2->D2_PEDIDO,'C5_DESPM')
	endif
	nPos:=1
	conout("NFS -> " +SF2->F2_DOC+" "+SF2->F2_SERIE+" " +SF2->F2_CLIENTE+"/"+SF2->F2_LOJA )
	WHILE SD2->(D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA)==xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA .AND. !EOF()
		cDescri+=Alltrim(Posicione("SC6",1,xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_COD,"C6_DESCRI"))+" R$ "+Transform(SD2->D2_TOTAL,"@e 999,999,999.99")+CHR(10)+CHR(13)
		SD2->(dbskip())
	Enddo
	if !(Empty(cMsnNF))
	 	cDescri += CHR(10)+CHR(13) + cMsnNF
	endif
	aProd[1,4]:=cDescri
	aProd[1,41]:=cDescri
	aParam[1] := aProd
	restarea(aAreaC6)
	RestArea(aArea)

Return aParam



//cMsnNF:=Posicione("SC5",1,xFilial('SC5')+SD2->D2_PEDIDO,'C5_DESPM')
