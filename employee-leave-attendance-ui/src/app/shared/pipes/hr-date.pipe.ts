import { Pipe, PipeTransform, inject } from '@angular/core';
import { UiPreferencesService } from '../../core/services/ui-preferences.service';
import { formatReadableDate } from '../../core/utils/date-export.util';

@Pipe({
  name: 'hrDate',
  standalone: true,
  pure: false,
})
export class HrDatePipe implements PipeTransform {
  private readonly uiPrefs = inject(UiPreferencesService);

  transform(value: string | null | undefined): string {
    return formatReadableDate(value, this.uiPrefs.preferences().dateFormat);
  }
}
