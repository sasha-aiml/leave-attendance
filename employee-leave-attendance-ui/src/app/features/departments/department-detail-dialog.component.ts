import { Component, inject } from '@angular/core';
import { MAT_DIALOG_DATA, MatDialogModule, MatDialogRef } from '@angular/material/dialog';
import { RouterLink } from '@angular/router';
import { Department } from '../../core/models/department.model';
import { Employee } from '../../core/models/employee.model';
import { StatusBadgeComponent } from '../../shared/components/status-badge/status-badge.component';

export interface DepartmentDetailDialogData {
  department: Department;
  employees: Employee[];
}

@Component({
  selector: 'app-department-detail-dialog',
  standalone: true,
  imports: [MatDialogModule, RouterLink, StatusBadgeComponent],
  templateUrl: './department-detail-dialog.component.html',
})
export class DepartmentDetailDialogComponent {
  readonly dialogRef = inject(MatDialogRef<DepartmentDetailDialogComponent>);
  readonly data = inject<DepartmentDetailDialogData>(MAT_DIALOG_DATA);
}
