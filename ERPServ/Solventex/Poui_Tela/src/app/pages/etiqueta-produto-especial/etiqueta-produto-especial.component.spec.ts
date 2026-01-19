import { ComponentFixture, TestBed } from '@angular/core/testing';

import { EtiquetaProdutoEspecialComponent } from './etiqueta-produto-especial.component';

describe('EtiquetaProdutoEspecialComponent', () => {
  let component: EtiquetaProdutoEspecialComponent;
  let fixture: ComponentFixture<EtiquetaProdutoEspecialComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [EtiquetaProdutoEspecialComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(EtiquetaProdutoEspecialComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
