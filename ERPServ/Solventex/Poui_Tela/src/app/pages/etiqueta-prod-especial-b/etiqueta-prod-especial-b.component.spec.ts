import { ComponentFixture, TestBed } from '@angular/core/testing';

import { EtiquetaProdutoEspecialBComponent } from './etiqueta-prod-especial-b.component';

describe('EtiquetaProdutoEspecialComponent', () => {
  let component: EtiquetaProdutoEspecialBComponent;
  let fixture: ComponentFixture<EtiquetaProdutoEspecialBComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [EtiquetaProdutoEspecialBComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(EtiquetaProdutoEspecialBComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
