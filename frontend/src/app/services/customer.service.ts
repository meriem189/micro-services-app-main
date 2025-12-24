import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { Customer } from '../models/customer.model';

@Injectable({
    providedIn: 'root'
})
export class CustomerService {
    private apiUrl = 'http://localhost:8088/customer-service';

    constructor(private http: HttpClient) { }

    getCustomers(): Observable<any> {
        return this.http.get<any>(`${this.apiUrl}/api/customers`);
    }

    getCustomer(id: number): Observable<Customer> {
        return this.http.get<Customer>(`${this.apiUrl}/api/customers/${id}`);
    }
}
