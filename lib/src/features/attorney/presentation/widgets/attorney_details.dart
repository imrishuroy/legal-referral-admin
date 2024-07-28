import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:pluto_grid/pluto_grid.dart';

class AttorneyDetails extends StatelessWidget {
  const AttorneyDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return PlutoGrid(
      configuration: PlutoGridConfiguration(
        style: PlutoGridStyleConfig(
          enableCellBorderVertical: false,
          enableColumnBorderVertical: false,
          activatedColor: LegalReferralColors.lightBlueShade40,
          borderColor: LegalReferralColors.lightGreyShade10,
          activatedBorderColor: LegalReferralColors.transparent,
          columnHeight: 38.h,
          rowHeight: 46.h,
          columnTextStyle: Theme.of(context)
              .textTheme
              .titleSmall!
              .copyWith(color: LegalReferralColors.lightGrey300),
          cellTextStyle: Theme.of(context)
              .textTheme
              .titleMedium!
              .copyWith(color: LegalReferralColors.darkGrey400),
        ),
      ),
      columns: _buildColumns(),
      rows: _buildRows(),
      onChanged: (PlutoGridOnChangedEvent event) {
        print(event);
      },
      onLoaded: (PlutoGridOnLoadedEvent event) {
        print(event);
      },
    );
  }
}

/// [_buildRows] Generates a list of dynamically created attorney details
/// to be displayed in table rows.

List<PlutoRow> _buildRows() {
  return List.generate(
    17,
    (index) {
      return PlutoRow(
        cells: {
          'sr_no': PlutoCell(value: index + 1),
          'name': PlutoCell(value: 'Satyam Chourasia'),
          'practice_area': PlutoCell(value: 'Criminal Law'),
          'practice_location': PlutoCell(value: 'Sagar'),
          'rating': PlutoCell(value: '4.5'),
          'connections': PlutoCell(value: '345 connections'),
          'pricing': PlutoCell(value: r'$ 45'),
        },
      );
    },
  );
}

List<PlutoColumn> _buildColumns() {
  return [
    _createTextColumn(
      title: 'Sr. No.',
      field: 'sr_no',
    ),
    _createTextColumn(
      title: 'Name',
      field: 'name',
    ),
    _createTextColumn(
      title: 'Practice area',
      field: 'practice_area',
    ),
    _createTextColumn(
      title: 'Practice location',
      field: 'practice_location',
    ),
    _createRatingColumn(
      title: 'Rating',
      field: 'rating',
    ),
    _createTextColumn(
      title: 'Connections',
      field: 'connections',
      color: LegalReferralColors.blue100,
    ),
    _createTextColumn(
      title: 'Pricing',
      field: 'pricing',
    ),
  ];
}

PlutoColumn _createTextColumn({
  required String title,
  required String field,
  Color color = LegalReferralColors.darkGrey400,
}) {
  return PlutoColumn(
    title: title,
    field: field,
    type: PlutoColumnType.text(),
    renderer: (rendererContext) {
      return Text(
        rendererContext.cell.value.toString(),
        style: TextStyle(
          color: color,
          fontSize: 16.h,
          fontWeight: FontWeight.w400,
        ),
      );
    },
    readOnly: true,
    enableColumnDrag: false,
    enableSorting: false,
    enableContextMenu: false,
    enableDropToResize: false,
    enableFilterMenuItem: false,
    enableHideColumnMenuItem: false,
    enableSetColumnsMenuItem: false,
    enableEditingMode: false,
  );
}

PlutoColumn _createRatingColumn({
  required String title,
  required String field,
}) {
  return PlutoColumn(
    renderer: (rendererContext) {
      return Row(
        children: [
          const Icon(
            Icons.star_rounded,
            color: LegalReferralColors.yellow255,
            size: 16,
          ),
          const SizedBox(
            width: 4,
          ),
          Text(
            rendererContext.cell.value.toString(),
            style: TextStyle(
              fontSize: 16.h,
              fontWeight: FontWeight.w400,
              color: LegalReferralColors.darkGrey400,
            ),
          ),
        ],
      );
    },
    title: title,
    field: field,
    type: PlutoColumnType.text(),
    readOnly: true,
    enableColumnDrag: false,
    enableSorting: false,
    enableContextMenu: false,
    enableDropToResize: false,
    enableFilterMenuItem: false,
    enableHideColumnMenuItem: false,
    enableSetColumnsMenuItem: false,
    enableEditingMode: false,
  );
}
