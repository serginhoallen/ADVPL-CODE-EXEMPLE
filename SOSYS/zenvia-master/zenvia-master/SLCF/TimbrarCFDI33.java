/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package timbrarcfdi33;

/**
 *
 * @author cpomares
 */
public class TimbrarCFDI33 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        // TODO code application logic here
     String XMLEnviar ="<?xml version=\"1.0\" encoding=\"utf-8\" ?>\n" +
"<cfdi:Comprobante xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" xsi:schemaLocation=\"http://www.sat.gob.mx/cfd/3 http://www.sat.gob.mx/sitio_internet/cfd/3/cfdv33.xsd\" Version=\"3.3\" Serie=\"A\" Folio=\"00000019\" Fecha=\"2017-07-07T10:00:00\" Sello=\"PpU3ZpFhrjiOC6QQq3an2j7pxiu9DPGYC52EUHhkQ3bgK7zsO0L4jPkuCbRxohCSEPZMCtY+j5pXa3lD9DOYA6K/C93qkmL6WZvaLiTX+ANwg+AQngVLg0TwOftLIQB2rT/xHE2NajYJa54eeUgR+lpQfggSDxA4x61SXNGv7BsS6RAexTvIMVg5g8iwb/v0Qg9hsfGYPpwRPKunwWxSsyvZEbG72DVBlHROFMu9Kebi7o/N8+KWhzEKXR7oAiPvGR635z8PwVfldJt39ib7leqV0B6N9YoTgq697p2S0vLvKwVy8mOkRxx9HPKbzqukut0p5fQ7RA4hX8PoLBJ1TQ==\" FormaPago=\"03\" NoCertificado=\"20001000000300022824\" Certificado=\"MIIDiTCCAnGgAwIBAgIUMjAwMDEwMDAwMDAzMDAwMjI4MjQwDQYJKoZIhvcNAQEFBQAwSzEVMBMGA1UEAwwMQS5DLiBQcnVlYmFzMRAwDgYDVQQKDAdQcnVlYmFzMQswCQYDVQQGEwJNWDETMBEGA1UEBwwKQ3VhdWh0ZW1vYzAeFw0xNzA0MjgxODM0NDdaFw0yMjEwMTkxODM0NDdaMIGVMRowGAYDVQQDDBFDb21wdWhpcGVybWVnYXJlZDEaMBgGA1UEKQwRQ29tcHVoaXBlcm1lZ2FyZWQxGjAYBgNVBAoMEUNvbXB1aGlwZXJtZWdhcmVkMSMwIQYDVQQtDBpURVMwMzAyMDEwMDEgLyBURVMxMDMxN0E0NjEaMBgGA1UECwwRQ29tcHVoaXBlcm1lZ2FyZWQwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQCrF7Z1mytCR6XrnVnseTPdELc8IhR6SF2iYPvsW1QjGjkGZ8CVgBu24ParI95NoDEq6AuGqhJlK+uYAzRDIq8OckZmXeuT47kfS5mHKlw1GfLgPMN1fPgYmm0l7sh96eNvipTRMv2rsQ8+myTVkmiQVev0P+NHPlY+cL8QIq7Sd+ZuPIKPHwcdKlUIJEeosM/nSnS+JBXKdcue23gC/UWXJr4wFNa54Gkt8lBR4xzDthrDrqmILLwBHS/kVhY01SxaPheIFixlDCSKiGseFpMYa1h7jfymL++ljMz6J9ELN4mmMH3hofW5zwBtJRLkkjpQTNfxiRD819yoPO4GzbRXAgMBAAGjGjAYMAkGA1UdEwQCMAAwCwYDVR0PBAQDAgbAMA0GCSqGSIb3DQEBBQUAA4IBAQAj9NJAcBxKaP+QQu4wSev8ia+bYgpMVJr5iblNELiZxKk7W16x01i2goPqvEB0pmcjQb6desfWj24OP3tCbsNiin3+49MK+Qb2is1toyYUdwp0V3PPy04IaYXYjrqCABOBvFrubfaC9cGhMG+aILZfvuTCJ3oZpevj8JH70OEM1bW+2DVHM1lumweMWEucVdzfdmihRUfMk1MjctxUDakYSE+WgvnB5Q1GzW2eOtEdOxsC/ni5OerxSxed7tcJNhxCiJg77HdiyBLL2O+TZJI52anwS6ej6s9PsGbTeXJ5GldZVnPaiIsTzqfosqzYWszrYCinCKNPhnEWjewTD6hc\" CondicionesDePago=\"CONTADO\" SubTotal=\"1671.43\" Descuento=\"100.00\" Moneda=\"MXN\" Total=\"1838.86\" TipoDeComprobante=\"I\" MetodoPago=\"PUE\" LugarExpedicion=\"91700\" xmlns:cfdi=\"http://www.sat.gob.mx/cfd/3\">\n" +
"    <cfdi:Emisor Rfc=\"TES030201001\" Nombre=\"GRUPO JBSISTEMAS, SA DE CV\" RegimenFiscal=\"601\" />\n" +
"    <cfdi:Receptor Rfc=\"TES030201001\" Nombre=\"ASESORIA Y TRAMITACION ADUANAL, SC\" UsoCFDI=\"I04\" />\n" +
"    <cfdi:Conceptos>\n" +
"        <cfdi:Concepto ClaveUnidad=\"EA\" ClaveProdServ=\"44101719\" NoIdentificacion=\"ASCA2400\" Cantidad=\"1\" Unidad=\"PZA\" Descripcion=\"SCANJET 2400 1200X1200 DPI RESOLUCION OPTICA 48 BITS OCR INTERFASE USB\" ValorUnitario=\"855.75\" Importe=\"855.75\" Descuento=\"100.00\">\n" +
"            <cfdi:Impuestos>\n" +
"                <cfdi:Traslados>\n" +
"                    <cfdi:Traslado Base=\"855.75\" Impuesto=\"002\" TipoFactor=\"Tasa\" TasaOCuota=\"0.160000\" Importe=\"136.92\" />\n" +
"                </cfdi:Traslados>\n" +
"            </cfdi:Impuestos>\n" +
"        </cfdi:Concepto>\n" +
"        <cfdi:Concepto ClaveUnidad=\"EA\" ClaveProdServ=\"32101603\" NoIdentificacion=\"MEMDAT035\" Cantidad=\"1\" Unidad=\"PZA\" Descripcion=\"MEMORIA SDRAM PC-133 DE 512MB VDATA\" ValorUnitario=\"815.68\" Importe=\"815.68\">\n" +
"            <cfdi:Impuestos>\n" +
"                <cfdi:Traslados>\n" +
"                    <cfdi:Traslado Base=\"815.68\" Impuesto=\"002\" TipoFactor=\"Tasa\" TasaOCuota=\"0.160000\" Importe=\"130.51\" />\n" +
"                </cfdi:Traslados>\n" +
"            </cfdi:Impuestos>\n" +
"        </cfdi:Concepto>\n" +
"    </cfdi:Conceptos>\n" +
"    <cfdi:Impuestos TotalImpuestosTrasladados=\"267.43\">\n" +
"        <cfdi:Traslados>\n" +
"            <cfdi:Traslado Impuesto=\"002\" TipoFactor=\"Tasa\" TasaOCuota=\"0.160000\" Importe=\"267.43\" />\n" +
"        </cfdi:Traslados>\n" +
"    </cfdi:Impuestos>\n" +
"    </cfdi:Comprobante>\n" +
"";
                
          RespuestaTFD33 Respuesta;
          
          Respuesta = timbrarCFDI("DEMO010233001","Pruebas1a$",XMLEnviar,"TIMBRADO33");
             
          
          if (Respuesta.isOperacionExitosa())
          {
              System.out.println("Operación exitosa");
              System.out.println(Respuesta.getXMLResultado().getValue());
              System.out.println(Respuesta.getTimbre().getValue().getEstado().getValue()   );
              System.out.println(Respuesta.getTimbre().getValue().getNumeroCertificadoSAT().getValue());
              System.out.println(Respuesta.getTimbre().getValue().getSelloCFD().getValue());
              System.out.println(Respuesta.getTimbre().getValue().getSelloSAT().getValue());
              System.out.println(Respuesta.getTimbre().getValue().getUUID().getValue());


          }
          else
          {
              System.out.println("Hubo un error en la operación");
              System.out.println(Respuesta.getCodigoRespuesta().getValue());
              System.out.println(Respuesta.getMensajeErrorDetallado().getValue());
          }
          
          if (Respuesta.getCodigoConfirmacion().getValue()!= null)
          {
              System.out.println("Codigo de Confirmacion: " + Respuesta.getCodigoConfirmacion().getValue());
          }
    }
    
      

    private static RespuestaTFD33 timbrarCFDI(java.lang.String usuario, java.lang.String password, java.lang.String cadenaXML, java.lang.String referencia) {
        timbrarcfdi33.WSCFDI33 service = new timbrarcfdi33.WSCFDI33();
        timbrarcfdi33.IWSCFDI33 port = service.getSoapHttpEndpoint();
        return port.timbrarCFDI(usuario, password, cadenaXML, referencia);
    }
    
    
}
