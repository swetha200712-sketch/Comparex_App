import 'package:material_ui/material_ui.dart';

import '../models/user_profile.dart';

class ProfileForm extends StatefulWidget {
  const ProfileForm({
    super.key,
    required this.initialProfile,
    required this.onSave,
    this.requireMandatory = false,
    this.showExtendedFields = false,
  });

  final UserProfile initialProfile;
  final ValueChanged<UserProfile> onSave;
  final bool requireMandatory;
  final bool showExtendedFields;

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _age;
  late final TextEditingController _income;
  late final TextEditingController _district;
  late final TextEditingController _familySize;
  late final TextEditingController _landAcres;
  String? _gender;
  String? _occupation;
  String? _state;
  String? _category;
  String? _educationLevel;

  @override
  void initState() {
    super.initState();
    final p = widget.initialProfile;
    _name = TextEditingController(text: p.name);
    _age = TextEditingController(text: p.age?.toString() ?? '');
    _income = TextEditingController(text: p.annualIncome?.toStringAsFixed(0) ?? '');
    _district = TextEditingController(text: p.district);
    _familySize = TextEditingController(text: p.familySize?.toString() ?? '');
    _landAcres = TextEditingController(text: p.landAcres?.toString() ?? '');
    _gender = p.gender;
    _occupation = p.occupation;
    _state = p.state;
    _category = p.category;
    _educationLevel = p.educationLevel;
  }

  @override
  void dispose() {
    _name.dispose();
    _age.dispose();
    _income.dispose();
    _district.dispose();
    _familySize.dispose();
    _landAcres.dispose();
    super.dispose();
  }

  void _submit() {
    final isValid = widget.requireMandatory
        ? (_formKey.currentState?.validate() ?? false)
        : true;
    if (!isValid) return;

    final profile = UserProfile(
      name: _name.text.trim(),
      age: int.tryParse(_age.text.trim()),
      gender: _gender,
      occupation: _occupation,
      annualIncome: double.tryParse(_income.text.trim()),
      state: _state,
      district: _district.text.trim(),
      category: widget.showExtendedFields ? _category : null,
      familySize: widget.showExtendedFields ? int.tryParse(_familySize.text.trim()) : null,
      landAcres: widget.showExtendedFields ? double.tryParse(_landAcres.text.trim()) : null,
      educationLevel: widget.showExtendedFields ? _educationLevel : null,
    );
    widget.onSave(profile);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Details saved on this device')),
    );
  }

  String? _validateRequired(String? value, String label) =>
      (value == null || value.trim().isEmpty) ? '$label is required' : null;

  String? _validateNumber(String? value, String label, {double? min, double? max}) {
    if (value == null || value.trim().isEmpty) return '$label is required';
    final number = double.tryParse(value.trim());
    if (number == null) return 'Enter a valid $label';
    if (min != null && number < min) return '$label must be at least ${min.toInt()}';
    if (max != null && number > max) return '$label must be ${max.toInt()} or less';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'Full name', hintText: 'e.g. Riya Sharma'),
            validator: widget.requireMandatory ? (v) => _validateRequired(v, 'Name') : null,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _age,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Age', hintText: 'e.g. 28'),
                  validator: widget.requireMandatory
                      ? (v) => _validateNumber(v, 'Age', min: 1, max: 120)
                      : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _gender,
                  decoration: const InputDecoration(labelText: 'Gender'),
                  items: [
                    for (final value in UserProfile.genders)
                      DropdownMenuItem(value: value, child: Text(value)),
                  ],
                  onChanged: (v) => setState(() => _gender = v),
                  validator: widget.requireMandatory ? (v) => _validateRequired(v, 'Gender') : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            initialValue: _occupation,
            decoration: const InputDecoration(labelText: 'Occupation'),
            items: [
              for (final value in UserProfile.occupations)
                DropdownMenuItem(value: value, child: Text(value)),
            ],
            onChanged: (v) => setState(() => _occupation = v),
            validator: widget.requireMandatory ? (v) => _validateRequired(v, 'Occupation') : null,
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _income,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Annual household income (INR)',
              hintText: 'e.g. 180000',
              prefixText: 'Rs ',
            ),
            validator: widget.requireMandatory
                ? (v) => _validateNumber(v, 'Annual income', min: 0)
                : null,
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            initialValue: _state,
            decoration: const InputDecoration(labelText: 'State'),
            items: [
              for (final value in UserProfile.states)
                DropdownMenuItem(value: value, child: Text(value)),
            ],
            onChanged: (v) => setState(() => _state = v),
            validator: widget.requireMandatory ? (v) => _validateRequired(v, 'State') : null,
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _district,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'District', hintText: 'e.g. Patna'),
          ),
          if (widget.showExtendedFields) ...[
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(labelText: 'Social category (optional)'),
              items: [
                for (final value in UserProfile.categories)
                  DropdownMenuItem(value: value, child: Text(value)),
              ],
              onChanged: (v) => setState(() => _category = v),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _familySize,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Family size', hintText: 'e.g. 4'),
                    validator: widget.requireMandatory
                        ? (v) => (v == null || v.trim().isEmpty)
                            ? null
                            : _validateNumber(v, 'Family size', min: 1, max: 30)
                        : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _landAcres,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(labelText: 'Land (acres)', hintText: 'e.g. 1.5'),
                    validator: widget.requireMandatory
                        ? (v) => (v == null || v.trim().isEmpty)
                            ? null
                            : _validateNumber(v, 'Land', min: 0)
                        : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _educationLevel,
              decoration: const InputDecoration(labelText: 'Education level (optional)'),
              items: [
                for (final value in UserProfile.educationLevels)
                  DropdownMenuItem(value: value, child: Text(value)),
              ],
              onChanged: (v) => setState(() => _educationLevel = v),
            ),
          ],
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _submit,
            icon: const Icon(Icons.save_outlined),
            label: const Text('Save Details'),
          ),
        ],
      ),
    );
  }
}
