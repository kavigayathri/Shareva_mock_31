import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firestore;

  FirestoreService({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  CollectionReference<Map<String, dynamic>> get _tools =>
      _firestore.collection('tools');

  CollectionReference<Map<String, dynamic>> get _requests =>
      _firestore.collection('borrow_requests');

  Future<void> saveUserProfile({
    required String uid,
    required Map<String, dynamic> data,
  }) {
    return _users.doc(uid).set(data, SetOptions(merge: true));
  }

  Future<DocumentReference<Map<String, dynamic>>> addTool(
    Map<String, dynamic> toolData,
  ) {
    return _tools.add({
      ...toolData,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> watchTools() {
    return _tools.orderBy('createdAt', descending: true).snapshots();
  }

  Future<DocumentReference<Map<String, dynamic>>> createBorrowRequest(
    Map<String, dynamic> requestData,
  ) {
    return _requests.add({
      ...requestData,
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateRequestStatus({
    required String requestId,
    required String status,
  }) {
    return _requests.doc(requestId).update({'status': status});
  }

  Future<void> updateToolAvailability({
    required String toolId,
    required bool isAvailable,
  }) {
    return _tools.doc(toolId).update({'isAvailable': isAvailable});
  }
}
