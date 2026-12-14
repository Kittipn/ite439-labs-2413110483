class Product {
  // fields
  final String id;
  final String name;
  final double price;
  final int stock;

  // Constructor
  Product({
    required this.id,
    required this.name,
    required this.price,
    this.stock = 0,
  });

  String shippingLabel() {
    return price >= 1000 ? 'ส่งฟรี' : 'ค่าส่ง 50 บาท';
  } 

  @override
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';

  // getter method
  bool get isInstock => stock > 0;
  String get priceWithVat => (price * 1.07).toStringAsFixed(2);

} // end of class Product




class Book extends Product {
  final String author;

  Book({
    required super.id,
    required super.name,
    required super.price,
    required this.author,
    super.stock 
  });

  @override
  String shippingLabel() => 'ส่งฟรีทุกกรณี';

} // end of class Book



void main() {
  // กำหนด object เพื่อเรียกใช้ fields จาก class product
  final mouse = Product(id: 'p1', name: 'Mouse', price: 590);
  final laptop = Product(id: 'p2', name: 'Laptop', price: 32000, stock: 5);

  // แสดงผล
  print(mouse.name);
  print(laptop.price);

  // เรียกใช้ method toString()
  print(mouse);
  print(laptop.shippingLabel());

  // เรียกใช้ getter method
  print(mouse.isInstock);
  print(laptop.priceWithVat);



  // กำหนด Object ของ class Book
  final book = Book(
    id: 'b1', 
    name: 'เรียน flutter ง่ายนิดเดียว ที่เหลือยาก', 
    price: 450, 
    stock: 3, 
    author: 'Kitti_R'
  );

  print(book.isInstock);

  print("-----Print Cart Items------");
  final cart = <Product>[mouse, laptop, book];

  for(final item in cart){
    print('${item.name} -> ${item.shippingLabel()}');
  }
  print("---------------------------");


} // end of main() method