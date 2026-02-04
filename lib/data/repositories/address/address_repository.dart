import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:yt_ecommerce_admin_panel/features/shop/models/address_model.dart';

import '../authentication/authentication_repository.dart';

class AddressRepository extends GetxController {
  static AddressRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  // Fetch user addresses from Firestore based on userId
  Future<List<AddressModel>> fetchUserAddresses(String userId) async {
    try {
      final result = await _db
          .collection('Users')
          .doc(userId)
          .collection('Addresses')
          .get();

      // Convert Firestore document snapshots to AddressModel objects
      return result.docs
          .map((documentSnapshot) =>
              AddressModel.fromDocumentSnapshot(documentSnapshot))
          .toList();
    } catch (e) {
      throw 'Something went wrong while fetching address info. Try again later';
    }
  }

  // Update the "SelectedAddress" field for a specific address
  Future<void> updateSelectedField(String addressId, bool selected) async {
    try {
      // Get the current user's ID
      final userId = AuthenticationRepository.instance.authUser!.uid;
      await _db
          .collection('Users')
          .doc(userId)
          .collection('Addresses')
          .doc(addressId)
          .update({'SelectedAddress': selected});
    } catch (e) {
      throw 'Unable to update your address selection. Try again later';
    }
  }

  // Add a new address to Firestore
  Future<String> addAddress(AddressModel address) async {
    try {
      // Get the current user's ID
      final userId = AuthenticationRepository.instance.authUser!.uid;

      // Add the address to the user's collection in Firestore
      final currentAddress = await _db
          .collection('Users')
          .doc(userId)
          .collection('Addresses')
          .add(address.toJson());

      // Return the ID of the newly added address
      return currentAddress.id;
    } catch (e) {
      throw 'Something went wrong while saving Address Info. Try again later';
    }
  }
}
