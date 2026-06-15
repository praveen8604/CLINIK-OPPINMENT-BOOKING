// ignore_for_file: deprecated_member_use

import 'dart:convert';
import 'dart:html' as html;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/user.dart';
import '../data/repositories/auth_repository.dart';

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) => AuthNotifier());

class AuthState {
  final bool isLoading;
  final User? user;
  final String? token;
  final String? error;

  AuthState({this.isLoading = false, this.user, this.token, this.error});

  AuthState copyWith({bool? isLoading, User? user, String? token, String? error}) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
      token: token ?? this.token,
      error: error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState()) {
    _loadSession();
  }

  void _loadSession() {
    final data = html.window.localStorage['clinic_auth'];
    if (data != null) {
      final json = jsonDecode(data) as Map<String, dynamic>;
      state = state.copyWith(
        user: User.fromJson(json['user'] as Map<String, dynamic>),
        token: json['token'] as String,
      );
    }
  }

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await AuthRepository(token: null).login(email, password);
      final user = User.fromJson(response['user'] as Map<String, dynamic>);
      final token = response['token'] as String;
      state = state.copyWith(isLoading: false, user: user, token: token);
      html.window.localStorage['clinic_auth'] = jsonEncode({'user': response['user'], 'token': token});
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> register(String name, String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await AuthRepository(token: null).register(name, email, password);
      final user = User.fromJson(response['user'] as Map<String, dynamic>);
      final token = response['token'] as String;
      state = state.copyWith(isLoading: false, user: user, token: token);
      html.window.localStorage['clinic_auth'] = jsonEncode({'user': response['user'], 'token': token});
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void logout() {
    html.window.localStorage.remove('clinic_auth');
    state = AuthState();
  }
}
