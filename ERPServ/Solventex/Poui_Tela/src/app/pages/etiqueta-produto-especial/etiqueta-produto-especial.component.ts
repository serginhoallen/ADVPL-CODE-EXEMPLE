import { Component, OnInit, signal } from '@angular/core';
import { PoBreadcrumbModule, PoButtonModule, PoComboOption, PoComboOptionGroup, PoFieldModule, PoLoadingModule, PoNotificationService, PoWidgetModule } from '@po-ui/ng-components';
import { CommonModule } from '@angular/common';
import { FormsModule, ReactiveFormsModule } from '@angular/forms';
import { Etiqueta } from '../../model/etiqueta';
import { validateEtiqueta } from '../../share/validate-etiqueta';
import { ProtheuslibService } from '../../service/protheuslib.service';
import { EtiquetaTintaEspecial } from '../../model/etiquetaTintaEspecial';

@Component({
  selector: 'app-etiqueta-produto-especial',
  standalone: true,
  imports: [CommonModule,FormsModule,ReactiveFormsModule,PoWidgetModule,PoFieldModule,PoButtonModule,PoBreadcrumbModule,PoLoadingModule],
  providers:[PoNotificationService],
  templateUrl: './etiqueta-produto-especial.component.html',
  styleUrl: './etiqueta-produto-especial.component.css'
})
export class EtiquetaProdutoEspecialComponent implements OnInit {
  isLoading: boolean = false
    options: Array<PoComboOption | PoComboOptionGroup> | any[] = [];
    jsonLote: any = {};
    json: any = {};
  result: string = '';
  etiqueta  = signal<EtiquetaTintaEspecial>({});
  constructor(private poNotification: PoNotificationService,
              private protheuslibService: ProtheuslibService
  ){

  }
  ngOnInit(): void {
    this.etiqueta.set({
      codigo: '',
      descricao: '',
      peso: '',
      volume: '',
      tipoEtiqueta: 'PRODUTOESPECIAL',
      lote: '',
    });
  }
  onClick() {

    if (this.validateEtiqueta()) {
      this.etiqueta().tipoEtiqueta = 'PRODUTOESPECIAL';
      this.sendPrint(this.etiqueta())
   }
  }

  sendPrint(etiqueta: EtiquetaTintaEspecial): void {
    this.isLoading = false;
    this.protheuslibService.printEtiqueta(etiqueta).subscribe({
      next: (result: string) => {  this.isLoading = false; },
      error: () => { this.isLoading = false }
    });
  }

  validateEtiqueta(): boolean {
    if (this.etiqueta().codigo == null || this.etiqueta().codigo == ""){
      this.poNotification.error("Código é obrigatório");
      return false;
    }
    if (this.etiqueta().descricao == null || this.etiqueta().descricao == ""){
      this.poNotification.error("Descrição é obrigatória");
      return false;
    }
    if (this.etiqueta().peso == null || this.etiqueta().peso == ""){
      this.poNotification.error("Peso é obrigatório");
      return false;
    }
    if (this.etiqueta().volume == null || this.etiqueta().volume == ""){
      this.poNotification.error("Volume é obrigatório");
      return false;
    }
    if (this.etiqueta().lote == null || this.etiqueta().lote == ""){
      this.poNotification.error("Lote é obrigatório");
      return false;
    }

    return true;
  }

  onInputChange() {
    this.isLoading = true;
      

    this.protheuslibService.sendCodigo(this.etiqueta().codigo ?? '').subscribe({
      next: (result: string) => {  
        this.json = JSON.parse(result);
        if (Object.keys(this.json).length === 0) {
          this.poNotification.error("Produto não encontrado");
          this.isLoading = false;
          return;
        }
        this.etiqueta().descricao = this.json.B1_DESC
        this.etiqueta().codigo = this.json.B1_COD
        this.isLoading = false;
        
      },
      error: () => { this.isLoading = false }
    });

    this.isLoading = true;
    this.protheuslibService.sendLote(this.etiqueta().codigo ?? '').subscribe({
      next: (result: string) => {
        this.jsonLote = JSON.parse(result);
        this.options = this.jsonLote.map((item: any) => ({
          label: item.label,
          value: item.value })
        );
        this.isLoading = false;
      },
      error: () => { this.isLoading = false }
    });

  }
}
