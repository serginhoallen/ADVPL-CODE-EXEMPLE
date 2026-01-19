//{IX} ================================================================================
//{IX} 000009 = User Function t10(cALIAS)     // Tela 10 (A) - Followup produto
//{IX} 000053 = static function gravaDados()
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#Include "TopConn.ch"
User Function t10(cALIAS)     // Tela 10 (A) - Followup produto
   // Leef Tecnologia - Paulo Machado - Dezembro/2018
   // -----------------------------------------------
   Local _aReaZ06 := getarea()
   Private cACodigo    := Space(50)
   Private cAConcorr   := Space(6)
   Private cADscConc   := Space(50)
   Private cADescri    := Space(100)
   Private cAMarca     := Space(50)
   Private cAMotivo    := Space(2)
   Private cADscMot    := Space(50)
   Private cAObserv 
   Private nAPrUnit    := 0
   Private nAValor     := 0
   Private filZ06   :=xFilial("Z06")
   Private lExstZ6 := .F.
   Private NRecnoZ6 := 0
   Default cALIAS := 'SUB5'
   
   cACodigo    := (cALIAS)->UBPRODUTO
   cADescri    := (cALIAS)->UBDESCR
   nAPrUnit    := (cALIAS)->UBVRUNIT
   SetPrvt("oAFont1","oADlg1","oASay1","oASay2","oASay3","oASay4","oASay5","oASay6","oASay7","oASay8","oAGet1","oAGet2","oAGet3")
   SetPrvt("oASay1A","oASay2A","oASay3A","oAGet5","oAGet6","oAGet7","oAMGet1","oABtn1","oABtn2")
   
   // INCLUSAO ASSIS EM 260819 - 13:40
   cQuery:= " SELECT Z06_COD,Z06_COTAC, Z06_PRODUT, Z06_CODCCR, Z06_MARCA, Z06_PRECOU, Z06_VALOR, ISNULL(CONVERT(VARCHAR(1024),CONVERT(VARBINARY(1024),Z06_OBS)),'') AS Z06_OBS, Z06_MOTIVO,Z06.R_E_C_N_O_ AS RECNOZ6 "
	cQuery+= " FROM " + RETSQLNAME("Z06")+" Z06 "
	cQuery+= " WHERE Z06.D_E_L_E_T_ =' ' AND Z06_PRODUT = '" + cACodigo + "' AND Z06_COTAC = '" + c5Codigo + "' "
	MemoWrite("C:\temp\t10_sql.txt", cQuery)
	TCQUERY cQuery NEW ALIAS "SQLZ06"
	dbSelectArea("SQLZ06")
	SQLZ06->(dbGoTop())
	If !(SQLZ06->( EOF()))
	    While  ("SQLZ06")->(!Eof())
            nAPrUnit:=SQLZ06->Z06_PRECOU 
            cAConcorr:=SQLZ06->Z06_CODCCR 
            cAMarca:=SQLZ06->Z06_MARCA
            nAValor:=SQLZ06->Z06_VALOR
			   cAObserv:=alltrim(SQLZ06->Z06_OBS)
			   cAMotivo := SQLZ06->Z06_MOTIVO
            cADscConc   := alltrim(posicione('SZK',1,xFilial('SZK')+cAConcorr,"ZK_DESC"))
            cADscMot    := iif(cAMotivo="01","PRECO","PRAZO")
            lExstZ6 := .T.
            NRecnoZ6 := SQLZ06->RECNOZ6 
    	    ("SQLZ06")->(DbSkip())
        EndDo
    ENDIF
    SQLZ06->(DbClosearea())
   // FIM INCLUSAO ASSIS
   oAFont1     := TFont():New( "MS Sans Serif",0,-11,,.T.,0,,700,.F.,.F.,,,,,, )
   oADlg1      := MSDialog():New( 092,232,407,857,"TELA T10 - Follow Up",,,.F.,,,,,,.T.,,,.T. )
   oASay1      := TSay():New( 008,008,{||"Código"},oADlg1,,oAFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oASay1A     := TSay():New( 016,008,{|u| If(PCount()>0,cACodigo:=u,cACodigo)},oADlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oASay2      := TSay():New( 008,064,{||"Descrição"},oADlg1,,oAFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oASay2A     := TSay():New( 016,064,{|u| If(PCount()>0,cADescri:=u,cADescri)},oADlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,120,008)
   oASay3      := TSay():New( 008,240,{||"Preço Unitário"},oADlg1,,oAFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,052,008)
   oASay3A     := TSay():New( 016,240,{|u| If(PCount()>0,nAPrUnit:=u,nAPrUnit)},oADlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,052,008)
   oASay4      := TSay():New( 024,008,{||"Concorrente"},oADlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oASay5      := TSay():New( 024,176,{||"Marca"},oADlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oASay6      := TSay():New( 024,240,{||"Valor"},oADlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oASay7      := TSay():New( 044,008,{||"Motivo Perda"},oADlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oASay8      := TSay():New( 068,008,{||"Observação"},oADlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oAGet4      := TGet():New( 032,008,{|u| If(PCount()>0,cAConcorr:=u,cAConcorr)},oADlg1,032,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SZK1","cAConcorr",,)
   oAGet4      := TGet():New( 032,064,{|u| If(PCount()>0,cADscConc:=u,cADscConc)},oADlg1,100,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cADscConc",,)
   oAGet5      := TGet():New( 032,176,{|u| If(PCount()>0,cAMarca:=u,cAMarca)},oADlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cAMarca",,)
   oAGet6      := TGet():New( 032,240,{|u| If(PCount()>0,nAValor:=u,nAValor)},oADlg1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nAValor",,)
   oAGet7      := TGet():New( 052,008,{|u| If(PCount()>0,cAMotivo:=u,cAMotivo)},oADlg1,032,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SX5Z3","cAMotivo",,)
   oAGet4      := TGet():New( 052,064,{|u| If(PCount()>0,cADscMot:=u,cADscMot)},oADlg1,100,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cADscMot",,)
   oAMGet1     := TMultiGet():New( 076,008,{|u| If(PCount()>0,cAObserv:=u,cAObserv)},oADlg1,292,044,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
   oABtn1      := TButton():New( 132,168,"OK",oADlg1,{||gravaDados()},037,012,,,,.T.,,"",,,,.F. )
   oABtn2      := TButton():New( 132,220,"Fechar",oADlg1,{||oADlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   oADlg1:Activate(,,,.T.)
   restarea(_aReaZ06)
Return
//****************************************************
static function gravaDados()
   Local cCod := ""
   dbselectarea("Z06")
   if !lExstZ6
      cCod := GETSX8NUM("Z06","Z06_COD")
   else
      Z06->(DbGoto(NRecnoZ6))
   endif	
   if reclock("Z06",iif(lExstZ6,.F.,.T.))
      if !lExstZ6
         Z06->Z06_FILIAL := XFILIAL('Z06')
         Z06->Z06_COD    := cCod
	  endif
      Z06->Z06_PRODUT := cACodigo
      Z06->Z06_PRECOU := nAPrUnit
      Z06->Z06_CODCCR := cAConcorr
      Z06->Z06_MARCA  := cAMarca
      Z06->Z06_VALOR  := nAValor
      Z06->Z06_OBS    := cAObserv
      Z06->Z06_MOTIVO := cAMotivo
      Z06->Z06_COTAC  := c5Codigo
      if !lExstZ6
         ConfirmSx8()
	  endif
      msunlock()
      MsgInfo("Dados inseridos com sucesso.", "Follow UP")
      oADlg1:End()
   Else
      if !lExstZ6
         RollbackSx8()
	  endif
      MsgAlert('Não foi possivel gravar as informações.', "Follow UP")
   EndIf
return
//****************************************************
