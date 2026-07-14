import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../../../core/widgets/pawlex_widgets.dart';
import '../../../core/widgets/pawlex_feedback.dart';
import '../bloc/parent_bloc.dart';
import '../bloc/parent_event.dart';
import '../bloc/parent_state.dart';
import '../models/parent_models.dart';

class ParentPets extends StatefulWidget {
  const ParentPets({super.key});

  @override
  State<ParentPets> createState() => _ParentPetsState();
}

class _ParentPetsState extends State<ParentPets> with SingleTickerProviderStateMixin {
  Pet? _selectedPet;

  void _showAddPetBottomSheet(BuildContext context) {
    final nameController = TextEditingController();
    final breedController = TextEditingController();
    final vaccineController = TextEditingController(text: 'Core vaccines current');
    final dietController = TextEditingController(text: 'Standard feeding routine');
    final behaviorController = TextEditingController(text: 'No special handling notes');
    final vetController = TextEditingController(text: 'Preferred family vet');
    final vetPhoneController = TextEditingController(text: '(555) 010-0000');
    String petType = 'Dog';
    String selectedImageUrl = 'https://images.unsplash.com/photo-1543466835-00a7907e9de1?auto=format&fit=crop&q=80&w=200';

    final List<String> dogImages = [
      'https://images.unsplash.com/photo-1543466835-00a7907e9de1?auto=format&fit=crop&q=80&w=200', // Beagle
      'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&q=80&w=200', // Golden
      'https://images.unsplash.com/photo-1537151608828-ea2b117b62e4?auto=format&fit=crop&q=80&w=200', // Small
    ];

    final List<String> catImages = [
      'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&q=80&w=200', // Tabby
      'https://images.unsplash.com/photo-1533738363-b7f9aef128ce?auto=format&fit=crop&q=80&w=200', // Cat glasses
      'https://images.unsplash.com/photo-1573865526739-10659fec78a5?auto=format&fit=crop&q=80&w=200', // Ginger
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (bCtx) {
        return StatefulBuilder(
          builder: (context, setStateSheet) {
            final imagesList = petType == 'Dog' ? dogImages : catImages;
            return Container(
              decoration: const BoxDecoration(
                color: PawlexColors.bgApp,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 24,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'REGISTER A NEW PET',
                        style: PawlexTheme.eyebrowLabel.copyWith(color: PawlexColors.brandText),
                      ),
                      IconButton(
                        icon: const Icon(LucideIcons.x, size: 20, color: PawlexColors.textMuted),
                        onPressed: () => Navigator.pop(bCtx),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Pet Type Selector
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setStateSheet(() {
                              petType = 'Dog';
                              selectedImageUrl = dogImages[0];
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: petType == 'Dog' ? PawlexColors.brandSubtle : PawlexColors.bgSurface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: petType == 'Dog' ? PawlexColors.brand : PawlexColors.border,
                                width: petType == 'Dog' ? 2 : 1,
                              ),
                            ),
                            child: Column(
                              children: [
                                Icon(LucideIcons.dog, color: petType == 'Dog' ? PawlexColors.brandText : PawlexColors.textMuted),
                                const SizedBox(height: 6),
                                Text(
                                  'Dog',
                                  style: PawlexTheme.sansFont.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: petType == 'Dog' ? PawlexColors.brandText : PawlexColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setStateSheet(() {
                              petType = 'Cat';
                              selectedImageUrl = catImages[0];
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: petType == 'Cat' ? PawlexColors.brandSubtle : PawlexColors.bgSurface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: petType == 'Cat' ? PawlexColors.brand : PawlexColors.border,
                                width: petType == 'Cat' ? 2 : 1,
                              ),
                            ),
                            child: Column(
                              children: [
                                Icon(LucideIcons.cat, color: petType == 'Cat' ? PawlexColors.brandText : PawlexColors.textMuted),
                                const SizedBox(height: 6),
                                Text(
                                  'Cat',
                                  style: PawlexTheme.sansFont.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: petType == 'Cat' ? PawlexColors.brandText : PawlexColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Name TextField
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: 'Pet Name',
                      hintText: 'e.g. Bella',
                      prefixIcon: const Icon(LucideIcons.heart),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Breed TextField
                  TextField(
                    controller: breedController,
                    decoration: InputDecoration(
                      labelText: 'Breed or Description',
                      hintText: 'e.g. Golden Retriever',
                      prefixIcon: const Icon(LucideIcons.bookmark),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: vaccineController,
                    decoration: InputDecoration(
                      labelText: 'Vaccine Status',
                      hintText: 'Rabies and DAPP current',
                      prefixIcon: const Icon(LucideIcons.shieldCheck),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: dietController,
                    decoration: InputDecoration(
                      labelText: 'Diet / Feeding',
                      hintText: 'Portions, allergies, restricted treats',
                      prefixIcon: const Icon(LucideIcons.utensils),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: behaviorController,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: 'Behavior Notes',
                      hintText: 'Triggers, handling, temperament',
                      prefixIcon: const Icon(LucideIcons.brain),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: vetController,
                          decoration: InputDecoration(
                            labelText: 'Vet Clinic',
                            prefixIcon: const Icon(LucideIcons.cross),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: vetPhoneController,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            labelText: 'Vet Phone',
                            prefixIcon: const Icon(LucideIcons.phone),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Avatar Picker
                  Text('CHOOSE AVATAR', style: PawlexTheme.eyebrowLabel),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: imagesList.map((url) {
                      final bool isSelected = selectedImageUrl == url;
                      return GestureDetector(
                        onTap: () {
                          setStateSheet(() {
                            selectedImageUrl = url;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected ? PawlexColors.brand : Colors.transparent,
                              width: 2.5,
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 28,
                            backgroundImage: NetworkImage(url),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  // Save Button
                  ElevatedButton(
                    onPressed: () {
                      if (nameController.text.trim().isEmpty) {
                        PawlexFeedback.showToast(context, 'Name is required.', type: 'error');
                        return;
                      }
                      final newPet = Pet(
                        name: nameController.text.trim(),
                        breed: breedController.text.trim().isNotEmpty ? breedController.text.trim() : 'Mixed Breed',
                        type: petType,
                        imageUrl: selectedImageUrl,
                        vaccineStatus: vaccineController.text.trim(),
                        diet: dietController.text.trim(),
                        behaviorNotes: behaviorController.text.trim(),
                        vetName: vetController.text.trim(),
                        vetPhone: vetPhoneController.text.trim(),
                      );
                      context.read<ParentBloc>().add(AddParentPet(newPet));
                      Navigator.pop(bCtx);
                      PawlexFeedback.showToast(context, '${newPet.name} is now registered!', type: 'success');
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Save Pet Profile'),
                  ),
                ],
              ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: PawlexColors.bgApp,
      child: SafeArea(
        child: Column(
          children: [
            // Custom App Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Family Members', style: PawlexTheme.eyebrowLabel),
                      Text(
                        'My pets',
                        style: PawlexTheme.sansFont.copyWith(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: PawlexColors.textStrong,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: PawlexColors.bgSurface,
                      borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                      border: Border.all(color: PawlexColors.border, width: 1.0),
                    ),
                    child: IconButton(
                      icon: const Icon(LucideIcons.plus, size: 22, color: PawlexColors.text),
                      onPressed: () => _showAddPetBottomSheet(context),
                    ),
                  ),
                ],
              ),
            ),

            // Scrollable Content
            Expanded(
              child: BlocBuilder<ParentBloc, ParentState>(
                builder: (context, state) {
                  if (state is ParentLoading) {
                    return const Center(child: CircularProgressIndicator(color: PawlexColors.brand));
                  }
                  if (state is ParentError) {
                    return Center(child: Text(state.message, style: const TextStyle(color: PawlexColors.danger500)));
                  }
                  if (state is! ParentLoaded) {
                    return const Center(child: Text('No pets registered yet.'));
                  }

                  final petsList = state.pets;
                  if (petsList.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(LucideIcons.footprints, size: 64, color: PawlexColors.textMuted),
                          const SizedBox(height: 12),
                          Text(
                            'No Pets Registered',
                            style: PawlexTheme.displayFont.copyWith(fontSize: 18, color: PawlexColors.textStrong),
                          ),
                          const SizedBox(height: 6),
                          ElevatedButton(
                            onPressed: () => _showAddPetBottomSheet(context),
                            child: const Text('Add your first pet'),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    itemCount: petsList.length,
                    itemBuilder: (context, index) {
                      final pet = petsList[index];
                      final isSelected = _selectedPet?.name == pet.name;
                      final isDog = pet.type.toLowerCase() == 'dog';

                      return AnimatedSize(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedPet = isSelected ? null : pet;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: PawlexColors.bgSurface,
                              borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
                              border: Border.all(
                                color: isSelected ? PawlexColors.brand : PawlexColors.border,
                                width: isSelected ? 2.0 : 1.0,
                              ),
                              boxShadow: PawlexTheme.shadowSM,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    PetPhoto(size: 56, radius: 14, url: pet.imageUrl),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            pet.name,
                                            style: PawlexTheme.displayFont.copyWith(
                                              fontSize: 17,
                                              fontWeight: FontWeight.w900,
                                              color: PawlexColors.textStrong,
                                            ),
                                          ),
                                          Text(
                                            pet.breed,
                                            style: PawlexTheme.sansFont.copyWith(
                                              fontSize: 13,
                                              color: PawlexColors.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: isDog ? PawlexColors.teal50 : PawlexColors.accentSubtle,
                                        borderRadius: BorderRadius.circular(PawlexTheme.radiusXS),
                                      ),
                                      child: Text(
                                        pet.type,
                                        style: PawlexTheme.sansFont.copyWith(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                          color: isDog ? PawlexColors.teal700 : PawlexColors.accentText,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                if (isSelected) ...[
                                  const Divider(height: 24, color: PawlexColors.divider),
                                  Text('MEDICAL & DIET OVERVIEW', style: PawlexTheme.eyebrowLabel.copyWith(fontSize: 10)),
                                  const SizedBox(height: 8),
                                  _buildDetailRow(LucideIcons.shieldCheck, 'Vaccine', pet.vaccineStatus),
                                  _buildDetailRow(LucideIcons.badgeCheck, 'Microchip', pet.microchipId),
                                  _buildDetailRow(LucideIcons.utensils, 'Diet', pet.diet),
                                  const SizedBox(height: 12),
                                  Text('TEMPERAMENT NOTES', style: PawlexTheme.eyebrowLabel.copyWith(fontSize: 10)),
                                  const SizedBox(height: 4),
                                  Text(
                                    pet.behaviorNotes,
                                    style: PawlexTheme.sansFont.copyWith(
                                      fontSize: 12.5,
                                      height: 1.4,
                                      color: PawlexColors.textSecondary,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text('VET & EMERGENCY', style: PawlexTheme.eyebrowLabel.copyWith(fontSize: 10)),
                                  const SizedBox(height: 8),
                                  _buildDetailRow(LucideIcons.cross, pet.vetName, pet.vetPhone),
                                  _buildDetailRow(LucideIcons.alertTriangle, 'Emergency', pet.emergencyNotes),
                                  const SizedBox(height: 12),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      OutlinedButton(
                                        onPressed: () {
                                          PawlexFeedback.showToast(context, 'Edit profile is coming soon.', type: 'info');
                                        },
                                        style: OutlinedButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                        ),
                                        child: const Text('Edit Profile'),
                                      )
                                    ],
                                  )
                                ],
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: PawlexColors.brandSubtle,
              borderRadius: BorderRadius.circular(PawlexTheme.radiusXS),
            ),
            child: Icon(icon, size: 14, color: PawlexColors.brandText),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: PawlexTheme.sansFont.copyWith(
                  fontSize: 12.5,
                  height: 1.35,
                  color: PawlexColors.textSecondary,
                ),
                children: [
                  TextSpan(
                    text: '$label: ',
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      color: PawlexColors.textStrong,
                    ),
                  ),
                  TextSpan(text: value),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
