import 'math_volume.dart';

class Volume {
  double panjang;
  double lebar;
  double tinggi;

  Volume(this.panjang, this.lebar, this.tinggi);

  double hitungVolume() {
    return 0.0;
  }
}

class VolumeKubus extends Volume {
  VolumeKubus(double sisi) : super(sisi, sisi, sisi);

  @override
  double hitungVolume() {
    return panjang * lebar * tinggi;
  }
}

class VolumeBalok extends Volume {
  VolumeBalok(double panjang, double lebar, double tinggi)
    : super(panjang, lebar, tinggi);

  @override
  double hitungVolume() {
    return panjang * lebar * tinggi;
  }
}

class VolumeSilinder extends Volume {
  double jariJari;

  VolumeSilinder(this.jariJari, double tinggi) : super(0, 0, tinggi);

  @override
  double hitungVolume() {
    return 3.14159 * jariJari * jariJari * tinggi;
  }
}

void cetakVolume(Volume bentukGeometri) {
  print('Volume: ${bentukGeometri.hitungVolume()}');
}

void main() {
  Volume kubus = VolumeKubus(4);
  Volume balok = VolumeBalok(3, 4, 5);
  Volume silinder = VolumeSilinder(3, 7);

  cetakVolume(kubus);
  cetakVolume(balok);
  cetakVolume(silinder);
}
