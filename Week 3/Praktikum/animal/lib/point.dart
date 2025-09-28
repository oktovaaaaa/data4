class Point{
  final int x;
  final int y;

  const Point(this.x, this.y);
}

void main(){
  final p1 = const Point(2,4);
  print('The p1 has code is: ${p1.x}, ${p1.y}');
}

