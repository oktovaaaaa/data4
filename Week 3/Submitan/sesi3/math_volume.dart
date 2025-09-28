class  Volume{
  double hitungVolumme(){
    return 0.0;
  }
}

class VolumeKubus extends Volume{
  double sisi;

  VolumeKubus(this.sisi);

  @override
  double hitungVolume(){
    return sisi * sisi * sisi;
  }
}


class VolumeBalok extends Volume{
  double panjang;
  double lebar;
  double tinggi;

  VolumeBalok(this.panjang, this.lebar, this.tinggi);

  @override 
  double hitungVolume(){
    return panjang * lebar * tinggi;
  }
}


// child class volume silinder 
class VolumeSilinder extends Volume{
  double jariJari;
  double tinggi;

  VolumeSilinder(this.jariJari, this.tinggi);

  @override
  double hitungVolume(){
    return 3.14159 * jariJari * jariJari * tinggi;
  }
}


void main(){
  var kubus = VolumeKubus(4);
  print('Volume kubus: ${kubus.hitungVolume()}');

  // menghitung volume balok
  var balok = VolumeBalok(3,4,5);
  print('Volume balok: ${balok.hitungVolume()}');

  // menghitung volume silinder 
  var silinder = VolumeSilinder(3,7);
  print('Volume silinder: ${silinder.hitungVolume()}');
}