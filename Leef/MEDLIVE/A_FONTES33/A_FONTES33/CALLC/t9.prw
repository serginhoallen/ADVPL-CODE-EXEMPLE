//{IX} ================================================================================
//{IX} 000010 = User Function T9  // Tela 9 - Informações do Produto
//{IX} 000069 = static function crgt9   //   carrega dados do produto
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#DEFINE ENTER CHR(13)+CHR(10)
User Function T9  // Tela 9 - Informações do Produto
   // Leef Tecnologia - Paulo Machado - Dezembro/2018
   // -----------------------------------------------
   local t9area:=getarea()
   Private c9Anvisa  := Space(30)
   Private c9Bula
   Private c9Classif := Space(30)
   Private c9Codigo  := Space(15)
   Private c9Descri  := Space(100)
   Private c9Ean   := Space(30)
   Private c9Fabric  := Space(30)
   Private c9Import  := Space(30)
   Private c9InfAdic
   Private c9Marca := Space(30)
   Private c9Observa
   Private c9ProdRels
   Private c9RegMins := Space(30)
   Private filSB1:=xFilial("SB1")
   Private filSB5:=xFilial("SB5")
   Private filZ05:=xFilial("Z05")
   //
   SetPrvt("o9Font1","o9Dlg1","o9Bmp1","o9Fld1","o9MGet2","o9MGet3","o9MGet4","o9Say1","o9Say2","o9Say4","o9Say5","o9Say6")
   SetPrvt("o9Say8","o9Say9","o9Say10","o9Get1","o9Get2","o9Get3","o9Get4","o9Get5","o9Get6","o9Get7","o9Get8","o9Get9")
   SetPrvt("o9MGet1","o9Btn1","o9Btn2")
   crgt9()
   o9Font1 := TFont():New( "MS Sans Serif",0,-11,,.T.,0,,700,.F.,.F.,,,,,, )
   o9Dlg1  := MSDialog():New( 092,232,576,1111,"TELA T9 - Informacoes do Produto-02/02/23",,,.F.,,,,,,.T.,,,.T. )
   o9Fld1  := TFolder():New( 008,164,{"Geral","Bula","Prods. Relac.","Inf. Adicionais"},{},o9Dlg1,,,,.T.,.F.,264,136,)
   o9Bmp1 := TBmpRep():New(000,000,120,152,,.f.,o9Dlg1,,,.F.,.F.,,,,)
   o9Bmp1:lStretch :=.t.
   Showbitmap(o9Bmp1,SB1->B1_BITMAP,"")
   o9Say1  := TSay():New( 008,004,{||"Código"}        ,o9Fld1:aDialogs[1],,o9Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o9Say2  := TSay():New( 008,056,{||"Descrição"}     ,o9Fld1:aDialogs[1],,o9Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o9Say4  := TSay():New( 032,004,{||"Marca"}         ,o9Fld1:aDialogs[1],,o9Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o9Say5  := TSay():New( 032,068,{||"Importado Por"} ,o9Fld1:aDialogs[1],,o9Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
   o9Say6  := TSay():New( 032,132,{||"Fabricado Por"} ,o9Fld1:aDialogs[1],,o9Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   o9Say7  := TSay():New( 032,196,{||"Classificação"} ,o9Fld1:aDialogs[1],,o9Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   o9Say8  := TSay():New( 056,004,{||"Categoria"}   ,o9Fld1:aDialogs[1],,o9Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,056,008)
   o9Say9  := TSay():New( 056,068,{||"Reg. Anvisa"},o9Fld1:aDialogs[1],,o9Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o9Say10 := TSay():New( 056,132,{||"EAN"}           ,o9Fld1:aDialogs[1],,o9Font1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o9Get1  := TGet():New( 016,004,{|u| If(PCount()>0,c9Codigo:=u,c9Codigo)},  o9Fld1:aDialogs[1],048,008,''  ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c9Codigo",,)
   o9Get2  := TGet():New( 016,056,{|u| If(PCount()>0,c9Descri:=u,c9Descri)}  ,o9Fld1:aDialogs[1],148,008,''  ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c9Descri",,)
   o9Get3  := TGet():New( 040,004,{|u| If(PCount()>0,c9Marca:=u,c9Marca)}    ,o9Fld1:aDialogs[1],060,008,''    ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c9Marca",,)
   o9Get4  := TGet():New( 040,068,{|u| If(PCount()>0,c9Import:=u,c9Import)}  ,o9Fld1:aDialogs[1],060,008,''  ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c9Import",,)
   o9Get5  := TGet():New( 040,132,{|u| If(PCount()>0,c9Fabric:=u,c9Fabric)}  ,o9Fld1:aDialogs[1],060,008,''  ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c9Fabric",,)
   o9Get6  := TGet():New( 040,196,{|u| If(PCount()>0,c9Classif:=u,c9Classif)},o9Fld1:aDialogs[1],060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c9Classif",,)
   o9Get7  := TGet():New( 064,004,{|u| If(PCount()>0,c9Anvisa:=u,c9Anvisa)}  ,o9Fld1:aDialogs[1],060,008,''  ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c9Anvisa",,)
   o9Get8  := TGet():New( 064,068,{|u| If(PCount()>0,c9RegMins:=u,c9RegMins)},o9Fld1:aDialogs[1],060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c9RegMins",,)
   o9Get9  := TGet():New( 064,132,{|u| If(PCount()>0,c9Ean:=u,c9Ean)},o9Fld1:aDialogs[1],060,008,''        ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c9Ean",,)
   o9Grp1  := TGroup():New( 148,164,212,428,"Observação:",o9Dlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   o9MGet1 := TMultiGet():New( 156,168,{|u| If(PCount()>0,c9Observa:=u,c9Observa)}  ,o9Grp1            ,256,052,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.T.,,,.F.,,  )
   o9MGet2 := TMultiGet():New( 004,004,{|u| If(PCount()>0,c9Bula:=u,c9Bula)}        ,o9Fld1:aDialogs[2],252,088,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.T.,,,.F.,,  )
   o9MGet3 := TMultiGet():New( 004,004,{|u| If(PCount()>0,c9ProdRels:=u,c9ProdRels)},o9Fld1:aDialogs[3],252,088,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.T.,,,.F.,,  )
   o9MGet4 := TMultiGet():New( 004,004,{|u| If(PCount()>0,c9InfAdic:=u,c9InfAdic)}  ,o9Fld1:aDialogs[4],252,088,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.T.,,,.F.,,  )
   o9Btn2  := TButton():New( 216,296,"Fechar",o9Dlg1,{||o9Dlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   o9Dlg1:Activate(,,,.T.)
   restarea(t9area)
Return
//*************************************
static function crgt9   //   carrega dados do produto
   dbselectarea("SB1")
   dbsetorder(1)   // filial+cod
   dbseek(filSB1+SUB5->UBPRODUTO)
   dbselectarea("SB5")
   dbsetorder(1)  // filial+cod
   dbseek(filSB5+sb1->b1_cod)
   c9Anvisa  := sb1->b1_mreganv
   c9Classif := sb1->b1_mclasse
   c9Codigo  := sb1->b1_cod
   c9Descri  := sb1->b1_desc
   c9Ean     := sb1->b1_codbar   // = b1_codgtin  renata 26/07/19
   c9Fabric  := sb1->b1_fabric
   c9Observa := MSMM(SB1->B1_CODOBS,60)
   c9RegMins := sb1->b1_regms    // = f2q_codanv  renata 26/07/19
   c9Marca   := sb5->b5_marca
   c9Import  := sb5->b5_import
   c9InfAdic := sb5->b5_infcc
   c9Bula    := sb5->b5_bula
   dbselectarea("Z05")
   dbsetorder(1)  // filial+codpri+codrel
   dbseek(filZ05+SUB5->UBPRODUTO)
   c9ProdRels:=""
   do while !eof() .and. filZ05+SUB5->UBPRODUTO==Z05->Z05_FILIAL+Z05->Z05_CODPRI
      c9ProdRels:=c9ProdRels+SB1->B1_COD+" "+SB1->B1_DESC+ENTER
      DBSKIP()
   ENDDO
   dbsetorder(2)  // filial+codrel+codpri
   dbseek(filZ05+SUB5->UBPRODUTO)
   do while !eof() .and. filZ05+SUB5->UBPRODUTO==Z05->Z05_FILIAL+Z05->Z05_CODREL
      c9ProdRels:=c9ProdRels+SB1->B1_COD+" "+SB1->B1_DESC+ENTER
      DBSKIP()
   ENDDO
return .t.
//*************************************
