import { NgModule, Injectable, Component, OnInit } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';

// Serviço
@Injectable({
  providedIn: 'root'
})
export class RandomDataService {
  private data: string[] = ['Item 1', 'Item 2', 'Item 3', 'Item 4', 'Item 5'];

  getData(): string[] {
    return this.data;
  }

  addItem(item: string): void {
    this.data.push(item);
  }
}

// Componente
@Component({
  selector: 'app-random-list',
  template: `
    <div class="container">
      <h2>Lista de Itens Aleatórios</h2>
      <ul>
        <li *ngFor="let item of items; let i = index" 
            [class.highlight]="i === highlightedIndex"
            (click)="highlightItem(i)">
          {{ item }}
        </li>
      </ul>
      <button (click)="addItem()">Adicionar Item</button>
      <button (click)="removeHighlighted()">Remover Destacado</button>
    </div>
  `,
  styles: [`
    .container {
      padding: 20px;
      font-family: Arial, sans-serif;
    }
    
    ul {
      list-style-type: none;
      padding: 0;
    }
    
    li {
      padding: 8px;
      margin: 4px 0;
      background-color: #f0f0f0;
      cursor: pointer;
      border-radius: 4px;
    }
    
    li.highlight {
      background-color: #007bff;
      color: white;
    }
    
    button {
      margin: 5px;
      padding: 8px 16px;
      background-color: #007bff;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }
    
    button:hover {
      background-color: #0056b3;
    }
  `]
})
export class RandomListComponent implements OnInit {
  items: string[] = [];
  highlightedIndex: number = -1;
  private counter: number = 6;

  constructor(private dataService: RandomDataService) {}

  ngOnInit(): void {
    this.items = this.dataService.getData();
  }

  highlightItem(index: number): void {
    this.highlightedIndex = index;
  }

  addItem(): void {
    const newItem = `Item ${this.counter}`;
    this.dataService.addItem(newItem);
    this.items = this.dataService.getData();
    this.counter++;
  }

  removeHighlighted(): void {
    if (this.highlightedIndex !== -1 && this.items.length > 0) {
      this.items.splice(this.highlightedIndex, 1);
      this.dataService = new RandomDataService(); // Em uma aplicação real, você criaria um método para atualizar os dados
      this.highlightedIndex = -1;
    }
  }
}

// Módulo
@NgModule({
  declarations: [
    RandomListComponent
  ],
  imports: [
    BrowserModule
  ],
  providers: [
    RandomDataService
  ],
  exports: [
    RandomListComponent
  ]
})
export class RandomModule { }