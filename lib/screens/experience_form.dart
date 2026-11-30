import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:provider/provider.dart';

class ExperienceFormPage extends StatefulWidget {
  const ExperienceFormPage({super.key});

  @override
  State<ExperienceFormPage> createState() => _ExperienceFormPageState();
}

class _ExperienceFormPageState extends State<ExperienceFormPage> {
  final _formKey = GlobalKey<FormState>();
  String _title = '';
  String _description = '';
  String _category = 'full-time';
  String _thumbnail = '';
  DateTime? _startedAt;
  DateTime? _endedAt;
  bool _isAuthorizing = true;
  bool _isSubmitting = false;

  static const _categories = <String, String>{
    'internship': 'Internship',
    'research': 'Research',
    'volunteer': 'Volunteer',
    'part-time': 'Part-Time',
    'full-time': 'Full-Time',
    'freelance': 'Freelance',
  };

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _authorizeForm());
  }

  Future<void> _authorizeForm() async {
    if (!mounted) return;
    final authorized = await ensureLoggedIn(context);
    if (!mounted) return;
    if (!authorized) {
      Navigator.of(context).pop();
      return;
    }
    setState(() => _isAuthorizing = false);
  }

  Future<void> _selectDate({required bool isStartDate}) async {
    final selected = await showDatePicker(
      context: context,
      initialDate: (isStartDate ? _startedAt : _endedAt) ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2200),
    );
    if (selected == null || !mounted) return;
    setState(() {
      if (isStartDate) {
        _startedAt = selected;
      } else {
        _endedAt = selected;
      }
    });
  }

  Future<void> _submit() async {
    if (_isSubmitting || !_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);
    try {
      var token = context.read<AuthState>().token;
      if (token == null) {
        if (!await ensureLoggedIn(context) || !mounted) {
          if (mounted) Navigator.pop(context);
          return;
        }
        token = context.read<AuthState>().token;
      }
      if (token == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please log in to save experience.')),
          );
        }
        return;
      }

      final experience = Experience(
        title: _title.trim(),
        description: _description.trim(),
        category: _category,
        thumbnail: _thumbnail.trim().isEmpty ? null : _thumbnail.trim(),
        startedAt: _startedAt?.toIso8601String(),
        endedAt: _endedAt?.toIso8601String(),
      );
      await context.read<ApiClient>().createExperience(
        experience,
        token: token,
      );
      if (!mounted) return;
      Navigator.pop(context, true);
    } on ApiException catch (error) {
      if (!mounted) return;
      if (error.statusCode == 401) {
        await context.read<AuthState>().logout();
        if (!mounted) return;
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(content: Text('Session expired. Please log in.')),
          );
        final authorized = await ensureLoggedIn(context);
        if (!mounted) return;
        if (!authorized) Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Failed to save experience '
              '(${error.statusCode}): ${error.message}',
            ),
          ),
        );
      }
    } on Exception catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unexpected error saving experience: $error')),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  String _dateLabel(DateTime? date) {
    if (date == null) return 'Not set';
    return '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Experience')),
      drawer: _isAuthorizing ? null : const LeftDrawer(),
      body: _isAuthorizing
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  TextFormField(
                    maxLength: 255,
                    decoration: const InputDecoration(labelText: 'Title'),
                    onChanged: (value) => _title = value,
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Title is required.'
                        : null,
                  ),
                  TextFormField(
                    maxLines: 5,
                    decoration: const InputDecoration(labelText: 'Description'),
                    onChanged: (value) => _description = value,
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Description is required.'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    initialValue: _category,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: _categories.entries
                        .map(
                          (entry) => DropdownMenuItem(
                            value: entry.key,
                            child: Text(entry.value),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => _category = value);
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    keyboardType: TextInputType.url,
                    decoration: const InputDecoration(
                      labelText: 'Thumbnail URL',
                    ),
                    onChanged: (value) => _thumbnail = value,
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: () => _selectDate(isStartDate: true),
                    child: Text('Started: ${_dateLabel(_startedAt)}'),
                  ),
                  OutlinedButton(
                    onPressed: () => _selectDate(isStartDate: false),
                    child: Text('Ended: ${_dateLabel(_endedAt)}'),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _isSubmitting ? null : _submit,
                    child: _isSubmitting
                        ? const CircularProgressIndicator()
                        : const Text('Save'),
                  ),
                ],
              ),
            ),
    );
  }
}
