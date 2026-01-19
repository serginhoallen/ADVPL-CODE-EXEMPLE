#Include "RWMAKE.CH"
#Include "COLORS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ SZP_ORIG บAutor  ณ Cesar Chena        บ Data ณ  02/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cadastro de Novos Projetos                                 บฑฑ
ฑฑบ          ณ Mostra campo virtual com novo do projeto origem            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Rust                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function SZP_ORIG()
 
cNome    := ""
aArea    := GetArea() 
oAlias   := Alias()
nOrder   := Indexord()
nRecno   := Recno()

cAlias   := "SZP"

cAliasTop1 := GetNextAlias() //"cqry" 
cQuery1 := "SELECT ZP_NUM,ZP_NOME "
cQuery1 += "FROM "+retsqlname("SZP")+" "
cQuery1 += "WHERE "+retsqlname("SZP")+".D_E_L_E_T_ <> '*' "
cQuery1 += "AND ZP_NUM = '"+(SZP->ZP_ORIGEM)+"' "
                           
memowrite("SZP_ORIG.sql",cQuery1)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasTop1,.T.,.T.)

//dbSelectArea(cAliasTop1)
DBGOTOP()
cNome := (cAliasTop1)->ZP_NOME                                                    

RestArea(aArea)
Dbselectarea(oAlias)
Dbsetorder(nOrder)
Dbgoto(nRecno)

Return(cNome)
