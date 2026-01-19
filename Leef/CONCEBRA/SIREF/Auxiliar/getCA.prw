/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦ getCA	  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/11/17	      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@godados.com								                    ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Funcoes para converter certificado do tipo PFX para o tipo  ¦¦¦
¦¦¦PEM                                                                    ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function getCert()

  Local cPFX := "\certificado\Cert_PEM\certificado.pfx"
  Local cCert := "\certificado\Cert_PEM\cert.pem"
  Local cError := ""
  Local lRet
  lRet := PFXCert2PEM( cPFX, cCert, @cError, "concebra2021" ) // sENHA
  If( lRet == .F. )
    conout( "Error: " + cError )
  Else
    cContent := MemoRead( cCert )
    varinfo( "Cert", cContent )
  Endif
Return


user function getPrivKey()
  Local cPFX := "\certificado\Cert_PEM\certificado.pfx"
  Local cKey := "\certificado\Cert_PEM\key.pem"
  Local cError := ""
  Local cContent := ""
  Local lRet
  lRet := PFXKey2PEM( cPFX, cKey, @cError, "concebra2021" )
  If( lRet == .F. )
    conout( "Error: " + cError )
  Else
    cContent := MemoRead( cKey )
    varinfo( "Key", cContent )
  Endif
Return
