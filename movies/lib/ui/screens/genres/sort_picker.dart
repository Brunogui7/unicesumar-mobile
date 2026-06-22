import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:movies/utils/utils.dart';

typedef OnSortSelected = void Function(Sorting);

class SortPicker extends ConsumerStatefulWidget {
  final bool useSliver;
  final OnSortSelected onSortSelected;
  final Sorting selectedSort;

  const SortPicker({
    required this.useSliver,
    required this.onSortSelected,
    this.selectedSort = Sorting.aToz,
    super.key,
  });

  @override
  ConsumerState<SortPicker> createState() => _SortPickerState();
}

class _SortPickerState extends ConsumerState<SortPicker> {
  late Sorting selectedSort;

  @override
  void initState() {
    super.initState();
    selectedSort = widget.selectedSort;
  }

  @override
  void didUpdateWidget(covariant SortPicker oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.selectedSort != widget.selectedSort) {
      selectedSort = widget.selectedSort;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.useSliver) {
      return SliverToBoxAdapter(child: buildRow());
    } else {
      return buildRow();
    }
  }

  Widget buildRow() {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final iconColor = isDarkMode ? Colors.white : Colors.black;

    return Row(
      children: [
        const Spacer(),
        Text(
          selectedSort.name,
          style: Theme.of(context).textTheme.labelLarge,
        ),
        addHorizontalSpace(16),
        PopupMenuButton<Sorting>(
          icon: Icon(
            Icons.arrow_drop_down,
            color: iconColor,
          ),
          onSelected: (Sorting value) {
            setState(() {
              selectedSort = value;
            });

            widget.onSortSelected(value);
          },
          itemBuilder: (BuildContext context) {
            return Sorting.values
                .mapIndexed<PopupMenuItem<Sorting>>((int index, Sorting sort) {
              return CheckedPopupMenuItem<Sorting>(
                checked: selectedSort == sort,
                value: sort,
                child: Text(sort.name),
              );
            }).toList();
          },
        ),
      ],
    );
  }
}