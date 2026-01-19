import 'dart:io';
import 'package:flaword_admin/api/occasion_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../controllers/providers/product_provider.dart';
import '../../helper/app_colors.dart';
import 'package:lucide_icons/lucide_icons.dart';

class AddProductScreen extends ConsumerStatefulWidget {
  const AddProductScreen({super.key});

  @override
  ConsumerState<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends ConsumerState<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _priorityController = TextEditingController(text: '1');

  File? _image;
  int? _selectedOccasionId;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء اختيار صورة للمنتج')),
      );
      return;
    }
    if (_selectedOccasionId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('الرجاء اختيار مناسبة')));
      return;
    }

    await ref
        .read(addProductProvider.notifier)
        .addProductWithOccasion(
          name: _nameController.text,
          description: _descriptionController.text,
          price: _priceController.text,
          imagePath: _image!.path,
          occasionId: _selectedOccasionId!,
          priority: int.tryParse(_priorityController.text) ?? 1,
        );

    final state = ref.read(addProductProvider);
    if (state is AsyncData) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('تم إضافة المنتج بنجاح')));
        Navigator.pop(context);
      }
    } else if (state is AsyncError) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('خطأ: ${state.error}')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final occasionsState = ref.watch(occasionsProvider);
    final addState = ref.watch(addProductProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('إضافة منتج جديد')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImagePicker(),
              const SizedBox(height: 24),
              _buildTextField(
                'اسم المنتج',
                _nameController,
                LucideIcons.package,
              ),
              _buildTextField(
                'الوصف',
                _descriptionController,
                LucideIcons.fileText,
                maxLines: 3,
              ),
              _buildTextField(
                'السعر',
                _priceController,
                LucideIcons.dollarSign,
                keyboardType: TextInputType.number,
              ),
              _buildTextField(
                'الأولوية',
                _priorityController,
                LucideIcons.listOrdered,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              const Text(
                'المناسبة',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              _buildOccasionDropdown(occasionsState),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: addState is AsyncLoading ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: addState is AsyncLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          'إضافة المنتج',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImagePicker() {
    return GestureDetector(
      onTap: _pickImage,
      child: Center(
        child: Container(
          height: 180,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: _image != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.file(_image!, fit: BoxFit.cover),
                )
              : const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      LucideIcons.imagePlus,
                      size: 40,
                      color: AppColors.primary,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'اضغط لاختيار صورة للمنتج',
                      style: TextStyle(color: AppColors.secondaryText),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    IconData icon, {
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, size: 20),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: AppColors.surface,
        ),
        validator: (value) =>
            value == null || value.isEmpty ? 'هذا الحقل مطلوب' : null,
      ),
    );
  }

  Widget _buildOccasionDropdown(AsyncValue<List<OccasionModel>> state) {
    return state.when(
      data: (occasions) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
          color: AppColors.surface,
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            isExpanded: true,
            value: _selectedOccasionId,
            hint: const Text('اختر المناسبة'),
            items: occasions.map((occ) {
              return DropdownMenuItem<int>(
                value: occ.id,
                child: Text(occ.name),
              );
            }).toList(),
            onChanged: (val) => setState(() => _selectedOccasionId = val),
          ),
        ),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) =>
          Text('Error: $err', style: const TextStyle(color: Colors.red)),
    );
  }
}
