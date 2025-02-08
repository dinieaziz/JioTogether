import 'package:grpc/grpc.dart';
import 'package:jio_together/components/text_input.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/organisation/rewards/manage_rewards.dart';
import 'package:jio_together/services-old/grpc/reward/reward.pb.dart'
    as grpc_rewards;
import 'package:jio_together/services-old/reward_service.dart';
import 'package:jio_together/utils/helper.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class EditRewardsPage extends StatefulWidget {
  final String id;
  final String name;
  final String description;
  final String points;
  final int availableQty;
  final int qty;

  const EditRewardsPage({
    super.key,
    required this.id,
    required this.name,
    required this.description,
    required this.points,
    required this.availableQty,
    required this.qty,
  });

  @override
  State<EditRewardsPage> createState() {
    return _EditRewardsPageState();
  }
}

class _EditRewardsPageState extends State<EditRewardsPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _quantityController;
  late TextEditingController _pointsController;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
    _nameController = TextEditingController(text: widget.name);
    _descriptionController = TextEditingController(text: widget.description);
    _quantityController =
        TextEditingController(text: widget.availableQty.toString());
    _pointsController = TextEditingController(text: widget.points);
  }

  Future<void> _handleUpdateRewards() async {
    if (_formKey.currentState!.validate()) {
      // Create the reward
      ClientChannel channel = await createRewardChannel();
      ;
      try {
        final rewardService = RewardService(channel);
        await rewardService.updateReward(grpc_rewards.UpdateOneReward(
          id: widget.id,
          availableQuantity: int.parse(_quantityController.text),
        ));
      } catch (e) {
        print('Error creating reward: $e');
      } finally {
        channel.shutdown();
      }

      // Redirect to the next page
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const ManageRewardsPage()),
          (Route<dynamic> route) => false);
    }
  }

  Future<void> _checkLoginStatus() async {
    String? userId = await getUserId();

    if (userId == null) {
      // Navigate to the LoginPage and clear the navigation stack
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (Route<dynamic> route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: const PreferredSize(
          preferredSize: Size.fromHeight(120),
          child: TopNav(action: "Cancel"),
        ),
        body: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFF6F5F8), Color(0xFFD6E7EB)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 0.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                textAlign: TextAlign.start,
                "Update Reward Quantity",
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 36),
              Expanded(
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.disabled,
                    child: Column(
                      children: [
                        TextInput(
                          enabled: false,
                          controller: _nameController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter the name of the reward';
                            }
                            return null;
                          },
                          hintText: '*Name',
                        ),
                        TextInput(
                          enabled: false,
                          controller: _descriptionController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a description';
                            }
                            return null;
                          },
                          hintText: '*Description',
                          maxLength: 120,
                          maxLines: 3,
                        ),
                        TextInput(
                          controller: _quantityController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a quantity';
                            }

                            if (int.parse(value) > widget.qty) {
                              return 'Quantity more than the total quantity!';
                            }
                            return null;
                          },
                          hintText: '*Quantity',
                          keyboardType: TextInputType.number,
                        ),
                        TextInput(
                          enabled: false,
                          controller: _pointsController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter the points required';
                            }
                            return null;
                          },
                          hintText: '*Points',
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 64),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 28.0),
                          child: SizedBox(
                            width: double.infinity,
                            height: 50.0,
                            child: ElevatedButton(
                              onPressed: _handleUpdateRewards,
                              style: ElevatedButton.styleFrom(
                                elevation: 5,
                                backgroundColor: Theme.of(context).primaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text("Update",
                                  style:
                                      Theme.of(context).textTheme.bodyMedium),
                            ),
                          ),
                        ),
                      ],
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
}
