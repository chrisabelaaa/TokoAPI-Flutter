import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:tokokita/model/produk.dart';
import 'package:tokokita/ui/produk_form.dart';
import 'package:tokokita/ui/produk_page.dart';

import '../bloc/produk_bloc.dart';
import '../widget/warning_dialog.dart';

class ProdukDetail extends StatefulWidget {
  Produk? produk;

  ProdukDetail({Key? key, this.produk}) : super(key: key);

  @override
  _ProdukDetailState createState() => _ProdukDetailState();
}

class _ProdukDetailState extends State<ProdukDetail> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
      ),
      body: Center(
        child: Column(
          children: [
            Text(
              "Kode : ${widget.produk!.kodeProduk}",
              style: const TextStyle(fontSize: 20.0),
            ),
            Text(
              "Nama : ${widget.produk!.namaProduk}",
              style: const TextStyle(fontSize: 18.0),
            ),
            Text(
              "Harga : Rp. ${widget.produk!.hargaProduk.toString()}",
              style: const TextStyle(fontSize: 18.0),
            ),
            _tombolHapusEdit()
          ],
        ),
      ),
    );
  }

  Widget _tombolHapusEdit() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        //Tombol Edit
        OutlinedButton(
            child: const Text("EDIT"),
            onPressed: () {
              // Navigasi ke ProdukForm untuk edit, meneruskan data produk yang ada
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => ProdukForm(
                        produk: widget.produk!,
                      )));
            }),
        //Tombol Hapus
        OutlinedButton(
            child: const Text("DELETE"), onPressed: () => confirmHapus()),
      ],
    );
  }

  void confirmHapus() {
    AlertDialog alertDialog = AlertDialog(
      content: const Text("Yakin ingin menghapus data ini?"),
      actions: [
        //tombol hapus
        OutlinedButton(
          child: const Text("Ya"),
          onPressed: () {
            delete();
            // NOTE: Di sini, Anda mungkin ingin memanggil ProdukBloc.deleteProduk()
            // Sebelum menavigasi ke halaman utama

            // Saat ini, kode ini salah navigasi kembali ke ProdukForm.
            // Seharusnya memanggil fungsi delete dan menavigasi ke ProdukPage.

            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ProdukPage()));
          },
        ),
        //tombol batal
        OutlinedButton(
          child: const Text("Batal"),
          onPressed: () => Navigator.pop(context),
        )
      ],
    );

    showDialog(builder: (context) => alertDialog, context: context);
  }

  delete() {
    setState(() {
      _isLoading = true;
    });

    ProdukBloc.deleteProduk(id: widget.produk!.id).then((_) {

      setState(() {
        _isLoading = false;
      });

      Navigator.of(context).pushReplacement(
          MaterialPageRoute(
              builder: (BuildContext context) => const ProdukPage()));

    }, onError: (error) {
      print("Error hapus produk: $error");

      setState(() {
        _isLoading = false;
      });

      showDialog(
          context: context,
          builder: (BuildContext context) => const WarningDialog(
            description: "Hapus gagal",
          ));
    });
  }
}