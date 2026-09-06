import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:taskmanager/controllers/project_controller.dart';
import 'package:taskmanager/data/Authentications/google_signin.dart';
import 'package:taskmanager/notification/notification_services.dart';

class Database {
  final projectController = Get.put(ProjectController());
  NotificationServices noti = NotificationServices();
  Database() {
    print('sda');
  }
  static FirebaseFirestore firestore = FirebaseFirestore.instance;
  int _projectId = 0;
  int generateProjectNo() {
    _projectId = Random().nextInt(560000);
    return _projectId;
  }

  Future<bool> addWorkspace(
      {required String projectName,
      required String projectDescription,
      required List<String> email,
      required String creationDate}) async {
    try {
      if (Auth.auth.currentUser == null) {
        print('addWorkspace error: no authenticated user');
        return false;
      }

      int projectId = generateProjectNo();

      await firestore.collection('Project').doc(projectId.toString()).set(
        {
          "projectId": projectId,
          "projectName": projectName,
          "projectDescription": projectDescription,
          "email": email,
          "projectCreatedBy": Auth.auth.currentUser!.email,
          "createdOn": creationDate
        },
        SetOptions(merge: true),
      );

      print('addWorkspace success: projectId=$projectId');
      return true;
    } catch (e) {
      print('addWorkspace Firestore error: $e');
      return false;
    }
  }

  Stream<QuerySnapshot> getCreatedProjects() {
    if (Auth.auth.currentUser == null) {
      return const Stream.empty();
    }
    return firestore
        .collection('Project')
        .where('projectCreatedBy', isEqualTo: Auth.auth.currentUser!.email)
        .snapshots();
  }

  Future<bool> addTaskToProject({
    required String task,
    required String description,
    required String date,
    required String time,
    required List<String> members,
  }) async {
    try {
      if (projectController.projectId.string.isEmpty) {
        print('addTaskToProject error: projectId is empty');
        return false;
      }
      User? user = Auth.auth.currentUser;

      // Ensure the current user is always included in the task members list
      final List<String> taskMembers = [...members];
      if (user?.email != null &&
          !taskMembers.contains(user!.email!.toString())) {
        taskMembers.add(user.email!.toString());
      }

      await firestore
          .collection('Tasks')
          .doc(projectController.projectId.string)
          .set({
        'projectId': projectController.projectId.string,
      });

      await firestore
          .collection('Tasks')
          .doc(projectController.projectId.string)
          .collection('projectTasks')
          .doc()
          .set(
        {
          'taskName': task,
          'description': description,
          'deadlineDate': date,
          'deadlineTime': time,
          'Members': taskMembers,
          'projectName': projectController.projectName.string,
          'status': 'none',
        },
        SetOptions(merge: true),
      );

      // Save a simple "new task" notification for the current user
      await saveNotifications(
        title: 'New task added',
        body: 'Task "$task" has been created in ${projectController.projectName.string}.',
      );

      print('addTaskToProject success for projectId=${projectController.projectId.string}');
      return true;
    } catch (e) {
      print('addTaskToProject Firestore error: $e');
      return false;
    }
  }

  Stream<QuerySnapshot> getAllProjects() {
    User? user = Auth.auth.currentUser;
    if (user == null) {
      return const Stream.empty();
    }
    return firestore
        .collection('Project')
        .where(Filter.or(
            Filter("email", arrayContains: user.email),
            Filter('projectCreatedBy',
                isEqualTo: user.email)))
        .snapshots();
  }

  Stream<QuerySnapshot> getTasksAsPerStatus({required String taskStatus}) {
    // taskStatus is used on the UI side for client-side filtering.
    User? user = Auth.auth.currentUser;
    if (user == null) {
      return const Stream.empty();
    }
    String currentUserEmail = user.email.toString();

    return firestore
        .collectionGroup('projectTasks')
        .where(
          'Members',
          arrayContains: currentUserEmail,
        )
        .snapshots();
  }

  Future<bool> updateTaskStatus(
      {required String taskName, required String changeStatusTo}) async {
    User? user = Auth.auth.currentUser;
    if (user == null) {
      return false;
    }
    QuerySnapshot snap = await firestore
        .collectionGroup('projectTasks')
        .where('taskName', isEqualTo: taskName)
        .where('Members', arrayContains: user.email)
        .get();

    if (snap.docs.isNotEmpty) {
      snap.docs[0].reference.update({'status': changeStatusTo});
    }

    print(snap.docs.length);

    return true;
  }

  Future<double?> getProgress({required String id}) async {
    AggregateQuerySnapshot allDocs = await firestore
        .collection('Tasks')
        .doc(id.toString())
        .collection('projectTasks')
        // .where('status', isEqualTo: 'Completed')
        .count()
        .get();
    AggregateQuerySnapshot completed = await firestore
        .collection('Tasks')
        .doc(id)
        .collection('projectTasks')
        .where('status', isEqualTo: 'Completed')
        .count()
        .get();
    print(allDocs.count);
    print(completed.count);
    double percentage = completed.count! / allDocs.count!.toInt();
    return percentage;
  }

  Future<bool> removeMemberToProject({required String email}) async {
    await firestore
        .collection('Project')
        .doc(projectController.projectId.string)
        .update({
      'email': FieldValue.arrayRemove([email])
    });

    return true;
  }

  Future<bool> addMemberToProject({required String email}) async {
    await firestore
        .collection('Project')
        .doc(projectController.projectId.string)
        .update({
      'email': FieldValue.arrayUnion([email])
    });

    return true;
  }

  Stream<DocumentSnapshot> getMembersOfProject() {
    return firestore
        .collection('Project')
        .doc(projectController.projectId.string)
        .snapshots();
  }

  Stream<QuerySnapshot> getUserDetail() {
    return firestore
        .collection('User')
        .where('email', isEqualTo: projectController.projectCreatedBy.value)
        .snapshots();
  }

  Future<void> sendDeadlineReminder() async {
    User? user = Auth.auth.currentUser;
    if (user == null) return;
    DateTime today = DateTime.now();

    QuerySnapshot snap = await firestore
        .collectionGroup('projectTasks')
        .where('Members', arrayContains: user.email)
        .where('status', isNotEqualTo: 'Completed')
        .where('deadlineDate',
            isEqualTo: "${today.day}/${today.month}/${today.year}")
        .get();
    if (snap.docs.isNotEmpty) {
      print("length:${snap.docs.length}");
      for (int i = 0; i < snap.docs.length; i++) {
        DocumentSnapshot doc = snap.docs[i];
        print(doc['projectName']);
        noti.sendFCM(projectName: doc['projectName']);
      }
    }
  }

  Future<void> saveNotifications({
    required String title,
    required String body,
  }) async {
    DateTime today = DateTime.now();
    await firestore.collection('Notifications').doc().set({
      'title': title,
      'body': body,
      'receiveDate': "${today.day}/${today.month}/${today.year}",
      'receiveTo': Auth.auth.currentUser!.uid
    });
  }

  Future<bool> addComments(
      {required String id, required String comment}) async {
    FirebaseFirestore.instance.collection('Comments').doc(id).set({
      'taskId': id,
    });
    FirebaseFirestore.instance
        .collection('Comments')
        .doc(id)
        .collection('taskComments')
        .doc()
        .set({
      'comment': comment,
      'author': Auth.auth.currentUser!.displayName,
      'time': DateTime.now(),
    });

    return true;
  }

  Stream<QuerySnapshot> getComments({required String id}) {
    return FirebaseFirestore.instance
        .collection('Comments')
        .doc(id)
        .collection('taskComments')
        .orderBy('time', descending: true)
        .snapshots();
  }
}
