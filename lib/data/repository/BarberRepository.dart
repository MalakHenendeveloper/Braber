import 'package:braber/data/model/Barber.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

@singleton
class BarberRepository {
  final CollectionReference _barbersCollection =
      FirebaseFirestore.instance.collection('barbers');

  Stream<List<BarberModel>> getBarbers() {
    return _barbersCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        var data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id; 
        return BarberModel.fromJson(data);
      }).toList();
    });
  }

  Future<void> addBarber(BarberModel barber) async {
    await _barbersCollection.add(barber.toJson());
  }

  Future<void> updateBarber(BarberModel barber) async {
    if (barber.id == null) return;
    await _barbersCollection.doc(barber.id).update(barber.toJson());
  }

  Future<void> deleteBarber(String barberId) async {
    await _barbersCollection.doc(barberId).delete();
  }
}
