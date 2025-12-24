import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { Product } from '../models/product.model';

@Injectable({
    providedIn: 'root'
})
export class ProductService {
    private apiUrl = 'http://localhost:8088/inventory-service';

    constructor(private http: HttpClient) { }

    getProducts(): Observable<any> {
        return this.http.get<any>(`${this.apiUrl}/api/products`);
    }

    getProduct(id: string): Observable<Product> {
        return this.http.get<Product>(`${this.apiUrl}/api/products/${id}`);
    }
}
