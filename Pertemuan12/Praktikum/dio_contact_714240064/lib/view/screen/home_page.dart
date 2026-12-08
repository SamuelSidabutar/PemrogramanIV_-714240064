import 'package:dio_contact_714240064/model/contact_model.dart';
import 'package:flutter/material.dart';
Widget _buildListContact(ContactsModel contactMdl) {
  return ListTile(
    title: Text(contactMdl.name ?? '-'),
    subtitle: Text(contactMdl.phoneNumber ?? '-'),
    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.edit),
          onPressed: () => _startEdit(contactMdl),
        ),
      ],
    ),
  );
}

Widget _buildListContact(dynamic _contactMdl) {
  return ListView.separated(
    itemBuilder: (context, index) {
      var _contactMdl;
      final ctList = _contactMdl[index];
      return Card(
        child: ListTile(
          // leading: Text(user.id),
          title: Text(ctList.namaKontak),
          subtitle: Text(ctList.nomorHp),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(onPressed: () async {}, icon: const Icon(Icons.edit)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.delete)),
            ],
          ),
        ),
      );
    },
    separatorBuilder: (context, index) => const SizedBox(height: 10.0),
    itemCount: _contactMdl.length,
  );
}
