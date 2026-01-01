# TODO: Update Profile and Home Screens

## Tasks
- [x] Edit `lib/screens/profile_screen.dart`:
  - Remove imports for image_picker, firebase_storage, dart:io
  - Remove state variables: _profileImageUrl, _isUploading, _picker
  - Remove methods: _loadProfileImage, _showImageSourceDialog, _pickImage, _uploadImage
  - Remove the Stack with CircleAvatar and camera button from the UI
  - Add a name display card in the "Account Information" section
- [ ] Edit `lib/screens/home_screen.dart`:
  - Remove the CircleAvatar from the header Row, keeping only the welcome text
- [ ] Verify changes and ensure design consistency
