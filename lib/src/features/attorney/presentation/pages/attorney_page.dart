import 'package:aligned_dialog/aligned_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/common_widgets/widgets.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/attorney/domain/domain.dart';
import 'package:legal_referral_admin/src/features/attorney/presentation/presentation.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:toastification/toastification.dart';

class AttorneyPage extends StatefulWidget {
  const AttorneyPage({super.key});

  static const String name = 'AttorneyPage';

  @override
  State<AttorneyPage> createState() => _AttorneyPageState();
}

class _AttorneyPageState extends State<AttorneyPage> {
  final _attorneyBloc = getIt<AttorneyBloc>();

  @override
  void initState() {
    _attorneyBloc.add(AttorneysFetched());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AttorneyBloc, AttorneyState>(
      bloc: _attorneyBloc,
      listener: (context, state) {
        if (state.status == AttorneyStatus.failure) {
          ToastUtil.showToast(
            context,
            title: 'Error',
            description: state.failure?.message ?? 'something went wrong',
            type: ToastificationType.error,
          );
        }
      },
      builder: (context, state) {
        if (state.status == AttorneyStatus.loading) {
          return const CustomLoadingIndicator();
        }
        final attorneys = state.attorneys;
        if (attorneys.isEmpty) {
          return const EmptyListWidget(
            message: 'No attorneys found',
          );
        }
        return Container(
          color: Colors.white,
          padding: const EdgeInsets.all(15),
          child: PlutoGrid(
            mode: PlutoGridMode.select,
            onSelected: (PlutoGridOnSelectedEvent event) {
              _showProfileDialog(
                context,
                attorneys[event.row!.sortIdx],
              );
            },
            configuration: PlutoGridConfiguration(
              style: PlutoGridStyleConfig(
                enableCellBorderVertical: false,
                enableColumnBorderVertical: false,
                enableCellBorderHorizontal: false,
                enableColumnBorderHorizontal: false,
                activatedColor: LegalReferralColors.lightBlueShade40,
                borderColor: Colors.transparent,
                activatedBorderColor: Colors.transparent,
                columnHeight: 38.h,
                rowHeight: 46.h,
                gridBorderColor: Colors.transparent,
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
            rows: [
              for (int index = 0; index < attorneys.length; index++)
                _plutoRowFromAttorney(
                  attorney: attorneys[index],
                  index: index,
                ),
            ],
            onChanged: (PlutoGridOnChangedEvent event) {},
            onLoaded: (PlutoGridOnLoadedEvent event) {},
          ),
        );
      },
    );
  }
}

Future<void> _showProfileDialog(
  BuildContext context,
  Attorney? attorney,
) async {
  return showGlobalDrawer(
    duration: const Duration(seconds: 1),
    direction: AxisDirection.right,
    context: context,
    builder: (ctx) => Scaffold(
      backgroundColor: Colors.transparent,
      body: Align(
        alignment: Alignment.centerRight,
        child: Container(
          width: 400,
          color: Colors.white,
          child: attorney != null
              ? AttorneyProfileWidget(userId: attorney.userId)
              : const SizedBox.shrink(),
        ),
      ),
    ),
  );
}

PlutoRow _plutoRowFromAttorney({
  required Attorney? attorney,
  required int index,
}) {
  final name = '${attorney?.firstName} ${attorney?.lastName}';
  return PlutoRow(
    cells: {
      'sr_no': PlutoCell(value: index + 1),
      'name': PlutoCell(value: name),
      'practice_area': PlutoCell(value: attorney?.practiceArea ?? 'N/A'),
      'practice_location':
          PlutoCell(value: attorney?.practiceLocation ?? 'N/A'),
      'rating': PlutoCell(value: '4.5'),
      'connections': PlutoCell(value: attorney?.totalConnections),
      'pricing': PlutoCell(value: r'$ 45'),
      'icon': PlutoCell(value: '>'),
    },
  );
}

List<PlutoColumn> _buildColumns() {
  return [
    _createTextColumn(
      title: 'Sr. No.',
      field: 'sr_no',
      width: 60,
    ),
    _createTextColumn(
      title: 'Name',
      field: 'name',
      width: 220,
    ),
    _createTextColumn(
      title: 'Practice area',
      field: 'practice_area',
      width: 220,
    ),
    _createTextColumn(
      title: 'Practice location',
      field: 'practice_location',
      width: 220,
    ),
    _createRatingColumn(
      title: 'Rating',
      field: 'rating',
    ),
    _createTextColumn(
      title: 'Connections',
      field: 'connections',
      color: LegalReferralColors.blue100,
      width: 220,
    ),
    _createTextColumn(
      title: 'Pricing',
      field: 'pricing',
      width: 100,
    ),
    PlutoColumn(
      width: 64,
      title: '',
      field: 'icon',
      type: PlutoColumnType.text(),
      renderer: (rendererContext) {
        return InkWell(
          child: Icon(
            Icons.arrow_forward_ios_rounded,
            size: 14,
            color: Colors.grey.shade400,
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
    ),
  ];
}

PlutoColumn _createTextColumn({
  required String title,
  required String field,
  required double width,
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
    width: width,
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
    width: 20,
  );
}
