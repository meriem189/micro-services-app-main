import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ProductService } from '../../services/product.service';
import { Product } from '../../models/product.model';

@Component({
    selector: 'app-products',
    standalone: true,
    imports: [CommonModule],
    templateUrl: './products.component.html',
    styleUrls: ['./products.component.css']
})
export class ProductsComponent implements OnInit {
    products: Product[] = [];
    loading = true;
    error: string | null = null;

    constructor(private productService: ProductService) { }

    ngOnInit(): void {
        this.loadProducts();
    }

    loadProducts(): void {
        this.loading = true;
        this.productService.getProducts().subscribe({
            next: (data) => {
                this.products = data?._embedded?.products || [];
                this.loading = false;
            },
            error: (err) => {
                this.error = 'Erreur lors du chargement des produits';
                this.loading = false;
                console.error('Error loading products:', err);
            }
        });
    }
}
