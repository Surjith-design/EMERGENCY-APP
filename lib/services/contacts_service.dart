import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/models.dart';

/// Contacts Service
/// Handles saving and loading emergency contacts from local storage
class ContactsService {
  // Key for storing contacts in SharedPreferences
  static const String _contactsKey = 'emergency_contacts';

  /// Save a new emergency contact
  /// [contact]: The EmergencyContact object to save
  Future<void> saveContact(EmergencyContact contact) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Get existing contacts
      final contacts = await getAllContacts();
      
      // Add new contact
      contacts.add(contact);
      
      // Convert to JSON and save
      final jsonList = contacts.map((c) => jsonEncode(c.toJson())).toList();
      await prefs.setStringList(_contactsKey, jsonList);
    } catch (e) {
      throw Exception('Error saving contact: $e');
    }
  }

  /// Get all saved emergency contacts
  /// Returns: List of EmergencyContact objects
  Future<List<EmergencyContact>> getAllContacts() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = prefs.getStringList(_contactsKey) ?? [];
      
      return jsonList
          .map((json) => EmergencyContact.fromJson(jsonDecode(json)))
          .toList();
    } catch (e) {
      throw Exception('Error loading contacts: $e');
    }
  }

  /// Delete a contact by ID
  /// [contactId]: The ID of the contact to delete
  Future<void> deleteContact(String contactId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Get existing contacts
      final contacts = await getAllContacts();
      
      // Remove contact with matching ID
      contacts.removeWhere((c) => c.id == contactId);
      
      // Save updated list
      final jsonList = contacts.map((c) => jsonEncode(c.toJson())).toList();
      await prefs.setStringList(_contactsKey, jsonList);
    } catch (e) {
      throw Exception('Error deleting contact: $e');
    }
  }

  /// Update an existing contact
  /// [contact]: The updated EmergencyContact object
  Future<void> updateContact(EmergencyContact contact) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Get existing contacts
      final contacts = await getAllContacts();
      
      // Find and update the contact
      final index = contacts.indexWhere((c) => c.id == contact.id);
      if (index != -1) {
        contacts[index] = contact;
      }
      
      // Save updated list
      final jsonList = contacts.map((c) => jsonEncode(c.toJson())).toList();
      await prefs.setStringList(_contactsKey, jsonList);
    } catch (e) {
      throw Exception('Error updating contact: $e');
    }
  }

  /// Get first emergency contact (primary contact)
  /// Returns: First EmergencyContact or null if no contacts exist
  Future<EmergencyContact?> getPrimaryContact() async {
    try {
      final contacts = await getAllContacts();
      return contacts.isNotEmpty ? contacts.first : null;
    } catch (e) {
      throw Exception('Error getting primary contact: $e');
    }
  }
}
