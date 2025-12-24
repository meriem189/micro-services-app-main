import { Routes } from '@angular/router';

export const routes: Routes = [
    { path: '', redirectTo: '/customers', pathMatch: 'full' },
    {
        path: 'customers',
        loadComponent: () => import('./components/customers/customers.component').then(m => m.CustomersComponent)
    },
    {
        path: 'products',
        loadComponent: () => import('./components/products/products.component').then(m => m.ProductsComponent)
    }
];
