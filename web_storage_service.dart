import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'models.dart';

class WebStorageService {
  // User operations
  static Future<bool> saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    final usersString = prefs.getString('users') ?? '[]';
    final usersList = jsonDecode(usersString) as List;
    final users = usersList.map((u) => User.fromMap(u)).toList();
    
    // Check if email exists
    if (users.any((u) => u.email == user.email)) return false;
    
    user.id = users.length + 1;
    users.add(user);
    
    await prefs.setString('users', jsonEncode(users.map((u) => u.toMap()).toList()));
    return true;
  }

  static Future<User?> loginUser(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final usersString = prefs.getString('users') ?? '[]';
    final usersList = jsonDecode(usersString) as List;
    final users = usersList.map((u) => User.fromMap(u)).toList();
    
    try {
      final user = users.firstWhere((u) => u.email == email && u.password == password);
      await prefs.setString('current_user', jsonEncode(user.toMap()));
      return user;
    } catch (e) {
      return null;
    }
  }

  static Future<User?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userString = prefs.getString('current_user');
    if (userString != null) {
      return User.fromMap(jsonDecode(userString));
    }
    return null;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('current_user');
  }

  static Future<bool> isEmailExists(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final usersString = prefs.getString('users') ?? '[]';
    final usersList = jsonDecode(usersString) as List;
    final users = usersList.map((u) => User.fromMap(u)).toList();
    return users.any((u) => u.email == email);
  }

  // Ticket operations
  static Future<void> saveTicket(Ticket ticket) async {
    final prefs = await SharedPreferences.getInstance();
    final ticketsString = prefs.getString('tickets') ?? '[]';
    final ticketsList = jsonDecode(ticketsString) as List;
    final tickets = ticketsList.map((t) => Ticket.fromMap(t)).toList();
    
    ticket.id = tickets.length + 1;
    tickets.add(ticket);
    
    await prefs.setString('tickets', jsonEncode(tickets.map((t) => t.toMap()).toList()));
  }

  static Future<List<Ticket>> getUserTickets(int userId) async {
    final prefs = await SharedPreferences.getInstance();
    final ticketsString = prefs.getString('tickets') ?? '[]';
    final ticketsList = jsonDecode(ticketsString) as List;
    final tickets = ticketsList.map((t) => Ticket.fromMap(t)).toList();
    
    return tickets.where((t) => t.userId == userId).toList();
  }

  // Tourist places
  static List<TouristPlace> getAllPlaces() {
    return TouristPlace.getDefaultPlaces();
  }
}
