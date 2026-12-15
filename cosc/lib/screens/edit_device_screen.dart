/// Edit screen for a paired device's local display metadata.
/// The serial is the device's identity and stays read-only; only the name
/// shown in the device list and the device type (icon) can be changed.
/// Saving writes back to local storage under the same id, so the pairing
/// itself (pairedAt, connection state) is untouched.
import 'package:flutter/material.dart';
import '../utils/local_storage_service.dart';

class EditDeviceScreen extends StatefulWidget {
  final PairedDevice device;

  const EditDeviceScreen({Key? key, required this.device}) : super(key: key);

  @override
  State<EditDeviceScreen> createState() => _EditDeviceScreenState();
}

class _EditDeviceScreenState extends State<EditDeviceScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _deviceNameController;
  late String _selectedDeviceType;
  bool _isSaving = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _deviceNameController =
        TextEditingController(text: widget.device.deviceName);
    _selectedDeviceType = widget.device.deviceType;
  }

  @override
  void dispose() {
    _deviceNameController.dispose();
    super.dispose();
  }

  // Persists the edited metadata and pops with `true` so the device list
  // knows to refresh. A failed write keeps the screen open with an error
  // instead of silently pretending the change was saved.
  Future<void> _saveDevice() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    final updated = widget.device.copyWith(
      deviceName: _deviceNameController.text.trim(),
      deviceType: _selectedDeviceType,
    );
    final saved = await LocalStorageService.updatePairedDevice(updated);

    if (!mounted) return;

    if (saved) {
      Navigator.of(context).pop(true);
    } else {
      setState(() {
        _isSaving = false;
        _errorMessage = 'Failed to save changes. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Keep an unknown stored type selectable instead of crashing the
    // dropdown, whose value must always be one of its items.
    final deviceTypes = <String>{'android', 'ios', _selectedDeviceType};

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Device'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                _selectedDeviceType == 'ios'
                    ? Icons.phone_iphone
                    : Icons.phone_android,
                size: 64,
                color: Colors.blue,
              ),
              const SizedBox(height: 32),
              TextFormField(
                controller: _deviceNameController,
                decoration: InputDecoration(
                  labelText: 'Device Name',
                  hintText: 'e.g., My Phone',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefixIcon: const Icon(Icons.edit),
                ),
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _saveDevice(),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a device name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedDeviceType,
                decoration: InputDecoration(
                  labelText: 'Device Type',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefixIcon: const Icon(Icons.category),
                ),
                items: deviceTypes
                    .map(
                      (type) => DropdownMenuItem(
                        value: type,
                        child: Text(
                          type == 'ios'
                              ? 'iOS'
                              : type == 'android'
                                  ? 'Android'
                                  : type,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedDeviceType = value);
                  }
                },
              ),
              const SizedBox(height: 24),
              // Identity fields are shown for reference only: editing the
              // serial would silently re-point the pairing at another
              // device, so it is not part of this form.
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.numbers),
                title: const Text('Serial'),
                subtitle: Text(widget.device.deviceSerial),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.link),
                title: const Text('Paired'),
                subtitle: Text(
                  widget.device.pairedAt.toLocal().toString().split('.').first,
                ),
              ),
              const SizedBox(height: 16),
              if (_errorMessage != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _errorMessage!,
                    style: TextStyle(color: Colors.red.shade900),
                  ),
                ),
              const SizedBox(height: 16),
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: _isSaving ? null : _saveDevice,
                  child: _isSaving
                      ? const CircularProgressIndicator()
                      : const Text('Save'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
