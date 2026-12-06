import { Routes } from '@angular/router';
import { MainLayoutComponent } from './layout/main-layout/main-layout.component';

export const routes: Routes = [
  {
    path: '',
    component: MainLayoutComponent,
    children: [
      { path: '', pathMatch: 'full', redirectTo: 'dashboard' },
      {
        path: 'dashboard',
        data: { title: 'Dashboard' },
        loadComponent: () =>
          import('./features/dashboard/dashboard.component').then((m) => m.DashboardComponent),
      },
      {
        path: 'departments',
        data: { title: 'Departments' },
        loadComponent: () =>
          import('./features/departments/departments.component').then((m) => m.DepartmentsComponent),
      },
      {
        path: 'employees',
        data: { title: 'Employees' },
        loadComponent: () =>
          import('./features/employees/employees.component').then((m) => m.EmployeesComponent),
      },
      {
        path: 'employees/:id',
        data: { title: 'Employee Details', group: 'Employees' },
        loadComponent: () =>
          import('./features/employees/employee-details.component').then((m) => m.EmployeeDetailsComponent),
      },
      {
        path: 'leave-types',
        data: { title: 'Leave Types' },
        loadComponent: () =>
          import('./features/leave-types/leave-types.component').then((m) => m.LeaveTypesComponent),
      },
      {
        path: 'leave-management',
        children: [
          { path: '', pathMatch: 'full', redirectTo: 'requests' },
          {
            path: 'apply',
            data: { title: 'Apply Leave', group: 'Leave Management' },
            loadComponent: () =>
              import('./features/leave-management/apply-leave/apply-leave.component').then(
                (m) => m.ApplyLeaveComponent,
              ),
          },
          {
            path: 'requests',
            data: { title: 'Leave Requests', group: 'Leave Management' },
            loadComponent: () =>
              import('./features/leave-management/leave-requests/leave-requests.component').then(
                (m) => m.LeaveRequestsComponent,
              ),
          },
          {
            path: 'history',
            data: { title: 'Leave History', group: 'Leave Management' },
            loadComponent: () =>
              import('./features/leave-management/leave-history/leave-history.component').then(
                (m) => m.LeaveHistoryComponent,
              ),
          },
          {
            path: 'details/:id',
            data: { title: 'Leave Request Details', group: 'Leave Management' },
            loadComponent: () =>
              import('./features/leave-management/leave-details/leave-details.component').then(
                (m) => m.LeaveDetailsComponent,
              ),
          },
        ],
      },
      {
        path: 'attendance',
        children: [
          { path: '', pathMatch: 'full', redirectTo: 'daily' },
          {
            path: 'daily',
            data: { title: 'Daily Attendance', group: 'Attendance Management' },
            loadComponent: () =>
              import('./features/attendance/daily-attendance/daily-attendance.component').then(
                (m) => m.DailyAttendanceComponent,
              ),
          },
          {
            path: 'monthly',
            data: { title: 'Monthly Attendance', group: 'Attendance Management' },
            loadComponent: () =>
              import('./features/attendance/monthly-attendance/monthly-attendance.component').then(
                (m) => m.MonthlyAttendanceComponent,
              ),
          },
        ],
      },
      {
        path: 'reports',
        data: { title: 'Reports' },
        loadComponent: () =>
          import('./features/reports/reports.component').then((m) => m.ReportsComponent),
      },
      {
        path: 'settings',
        data: { title: 'Settings' },
        loadComponent: () =>
          import('./features/settings/settings.component').then((m) => m.SettingsComponent),
      },
    ],
  },
  { path: '**', redirectTo: 'dashboard' },
];
