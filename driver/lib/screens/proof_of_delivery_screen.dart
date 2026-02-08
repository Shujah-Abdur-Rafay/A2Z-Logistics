import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../utils/app_theme.dart';

class ProofOfDeliveryScreen extends StatefulWidget {
  final String jobId;

  const ProofOfDeliveryScreen({super.key, required this.jobId});

  @override
  State<ProofOfDeliveryScreen> createState() => _ProofOfDeliveryScreenState();
}

class _ProofOfDeliveryScreenState extends State<ProofOfDeliveryScreen> {
  final ImagePicker _picker = ImagePicker();
  bool _loadingPhotoTaken = false;
  bool _unloadingPhotoTaken = false;
  bool _paperworkPhotoTaken = false;
  bool _parcelCollected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primaryBlue,
        foregroundColor: AppTheme.white,
        title: Text('Proof of Delivery - ${widget.jobId}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Upload Required Photos',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 16),
                    _buildPhotoUploadTile(
                      'Loading Photo',
                      'Take photo during loading',
                      Icons.camera_alt,
                      _loadingPhotoTaken,
                      () => _takePhoto('loading'),
                    ),
                    const SizedBox(height: 12),
                    _buildPhotoUploadTile(
                      'Unloading Photo',
                      'Take photo during unloading',
                      Icons.camera_alt,
                      _unloadingPhotoTaken,
                      () => _takePhoto('unloading'),
                    ),
                    const SizedBox(height: 12),
                    _buildPhotoUploadTile(
                      'Paperwork Photo',
                      'Upload delivery paperwork',
                      Icons.description,
                      _paperworkPhotoTaken,
                      () => _takePhoto('paperwork'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Delivery Confirmation',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 16),
                    CheckboxListTile(
                      title: const Text('Parcel Collected by Recipient'),
                      subtitle: const Text('Confirm that the parcel was successfully delivered'),
                      value: _parcelCollected,
                      onChanged: (value) => setState(() => _parcelCollected = value ?? false),
                      activeColor: AppTheme.primaryBlue,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _canSubmit() ? _submitProofOfDelivery : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryBlue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'Submit Proof of Delivery',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primaryYellow.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.primaryYellow),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info, color: AppTheme.primaryBlue),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Please ensure all photos are clear and all required items are completed before submitting.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoUploadTile(
    String title,
    String subtitle,
    IconData icon,
    bool isCompleted,
    VoidCallback onTap,
  ) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: isCompleted ? Colors.green : Colors.grey.shade300,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isCompleted ? Colors.green.withOpacity(0.2) : AppTheme.lightGray,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            isCompleted ? Icons.check_circle : icon,
            color: isCompleted ? Colors.green : AppTheme.darkGray,
          ),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: isCompleted ? Colors.green : AppTheme.primaryBlue,
          ),
          child: Text(isCompleted ? 'Retake' : 'Take Photo'),
        ),
      ),
    );
  }

  Future<void> _takePhoto(String type) async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );
      
      if (photo != null) {
        setState(() {
          switch (type) {
            case 'loading':
              _loadingPhotoTaken = true;
              break;
            case 'unloading':
              _unloadingPhotoTaken = true;
              break;
            case 'paperwork':
              _paperworkPhotoTaken = true;
              break;
          }
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$type photo captured successfully')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to capture photo')),
      );
    }
  }

  bool _canSubmit() {
    return _loadingPhotoTaken && 
           _unloadingPhotoTaken && 
           _paperworkPhotoTaken && 
           _parcelCollected;
  }

  void _submitProofOfDelivery() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Success!'),
        content: const Text('Proof of delivery submitted successfully.'),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}