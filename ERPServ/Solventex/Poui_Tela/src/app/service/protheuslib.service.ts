import { Injectable } from '@angular/core';
import { ProJsToAdvplService } from '@totvs/protheus-lib-core';
import { Observable } from 'rxjs';
import { Etiqueta } from '../model/etiqueta';

@Injectable({
  providedIn: 'root'
})
export class ProtheuslibService {

  constructor(private proJsToAdvplService: ProJsToAdvplService) { }

  jsAdvplObs(): Observable<string> {
    let sendIfo = {
      autoDestruct: false, // Informa se o Observable será destruído assim que tiver um retorno
      receiveId: "getProduto", // ID que será recebido pela aplicação Angular no retorno do Protheus
      sendInfo: { // Objeto com os dados que serão enviados ao Protheus
        type: "sendCodigo",   // ID que será enviado ao protheus (Recebido na static function JsToAdvpl)
        content: "teste" // Conteúdo enviado ao Protheus
      }
    };

    // Callback que será executado após o retorno do AdplToJs
    const observableCallback = ({protheusResponse, subscriber}: {protheusResponse: any, subscriber: any}) => {
      console.log(protheusResponse);
 
      let isOk = (protheusResponse.length > 0);
 
      if (!isOk) {
        subscriber.error({
          status: 400,
          description: `Error`
        });
      } else {
        subscriber.next( protheusResponse ); // Dispara e evento do observable
      }
      subscriber.complete();
    };
    return this.proJsToAdvplService.buildObservable<string>(observableCallback, sendIfo);


    
  }

  printEtiqueta(etiqueta: Etiqueta): Observable<string> {
    return this.proJsToAdvplService.buildObservable<string>(
      ({protheusResponse, subscriber}: any) => {
        subscriber.next(protheusResponse);
        subscriber.complete();
      },
      {
        autoDestruct: true,
        receiveId: 'printEtiqueta',
        sendInfo: {
          type: 'printEtiqueta',
          content: JSON.stringify(etiqueta)
        }
      }
    );
  }

  pesoBalanca(): Observable<string> {
    return this.proJsToAdvplService.buildObservable<string>(
      ({protheusResponse, subscriber}: any) => {
        subscriber.next(protheusResponse);
        subscriber.complete();
      },
      {
        autoDestruct: true,
        receiveId: 'getPesoBalanca',
        sendInfo: {
          type: 'balanca',
          content: ""
        }
      }
    );
  }



  sendCodigo(codigo: string): Observable<string> {
    return this.proJsToAdvplService.buildObservable<string>(
      ({protheusResponse, subscriber}: any) => {
        subscriber.next(protheusResponse);
        subscriber.complete();
      },
      {
        autoDestruct: true,
        receiveId: 'getProduto',
        sendInfo: {
          type: 'sendCodigo',
          content: codigo
        }
      }
    );
  }

  sendLote(codigo: string): Observable<string> {
    return this.proJsToAdvplService.buildObservable<string>(
      ({protheusResponse, subscriber}: any) => {
        subscriber.next(protheusResponse);
        subscriber.complete();
      },
      {
        autoDestruct: true,
        receiveId: 'getLote',
        sendInfo: {
          type: 'sendLote',
          content: codigo
        }
      }
    );
  }

  sendImp(): Observable<string> {
    return this.proJsToAdvplService.buildObservable<string>(
      ({protheusResponse, subscriber}: any) => {
        subscriber.next(protheusResponse);
        subscriber.complete();
      },
      {
        autoDestruct: true,
        receiveId: 'gePrint',
        sendInfo: {
          type: 'sendPrint',
          content: ""
        }
      }
    );
  }
   
  



}
