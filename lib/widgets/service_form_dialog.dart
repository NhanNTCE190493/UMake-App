import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../theme/app_theme.dart';

class ServiceFormDialog extends StatefulWidget {
  final ServiceModel? existingService;
  final String salonId;
  final Function(ServiceModel) onSave;

  const ServiceFormDialog({
    super.key,
    this.existingService,
    required this.salonId,
    required this.onSave,
  });

  static Future<void> show(
    BuildContext context, {
    ServiceModel? existingService,
    required String salonId,
    required Function(ServiceModel) onSave,
  }) {
    return showDialog(
      context: context,
      builder: (ctx) => ServiceFormDialog(
        existingService: existingService,
        salonId: salonId,
        onSave: onSave,
      ),
    );
  }

  @override
  State<ServiceFormDialog> createState() => _ServiceFormDialogState();
}

class _ServiceFormDialogState extends State<ServiceFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  late TextEditingController _descController;
  late int _duration;
  late String _category;

  final List<int> _durationOptions = [30, 45, 60, 75, 90, 120];
  final List<String> _categories = ['Nail', 'Makeup', 'Chăm sóc'];

  @override
  void initState() {
    super.initState();
    final s = widget.existingService;
    _nameController = TextEditingController(text: s?.name ?? '');
    _priceController =
        TextEditingController(text: s != null ? s.price.toInt().toString() : '');
    _descController = TextEditingController(text: s?.description ?? '');
    _duration = s?.durationMinutes ?? 60;
    _category = s?.category ?? 'Nail';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final price = double.tryParse(_priceController.text.trim()) ?? 100000;
      final service = ServiceModel(
        id: widget.existingService?.id ??
            'srv_${DateTime.now().millisecondsSinceEpoch}',
        salonId: widget.salonId,
        name: _nameController.text.trim(),
        price: price,
        durationMinutes: _duration,
        category: _category,
        description: _descController.text.trim(),
      );

      widget.onSave(service);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingService != null;

    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      titlePadding: const EdgeInsets.fromLTRB(24, 22, 24, 12),
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      actionsPadding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
      title: Text(
        isEditing ? 'Chỉnh sửa dịch vụ' : 'Thêm dịch vụ mới',
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Service Name
              const Text(
                'Tên dịch vụ',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  hintText: 'VD: Đắp gel hoa văn 3D',
                ),
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Vui lòng nhập tên dịch vụ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),

              // Price
              const Text(
                'Giá dịch vụ (VNĐ)',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: 'VD: 250000',
                  suffixText: 'VNĐ',
                ),
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Vui lòng nhập giá';
                  }
                  if (double.tryParse(val) == null) {
                    return 'Giá phải là số hợp lệ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),

              // Category
              const Text(
                'Danh mục',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                children: _categories.map((cat) {
                  final isSelected = _category == cat;
                  return ChoiceChip(
                    label: Text(cat),
                    selected: isSelected,
                    selectedColor: AppColors.primaryLight,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? AppColors.primaryDark
                          : AppColors.textPrimary,
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w500,
                    ),
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          _category = cat;
                        });
                      }
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),

              // Duration
              const Text(
                'Thời gian thực hiện',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _durationOptions.map((d) {
                  final isSelected = _duration == d;
                  return ChoiceChip(
                    label: Text('$d phút'),
                    selected: isSelected,
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppColors.textPrimary,
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w500,
                    ),
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          _duration = d;
                        });
                      }
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),

              // Description
              const Text(
                'Mô tả chi tiết',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _descController,
                maxLines: 2,
                decoration: const InputDecoration(
                  hintText: 'Quy trình, kỹ thuật hoặc ưu đãi đi kèm...',
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(
            'Huỷ bỏ',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: Text(isEditing ? 'Cập nhật' : 'Thêm mới'),
        ),
      ],
    );
  }
}
