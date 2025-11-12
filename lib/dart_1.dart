void main() {
  print("โครงสร้างข้อมูล (Collections) ในภาษา Dart");
  //ข้อ1
  // สร้าง List ชื่อ animals
  List<String> animals = ["Tiger", "Lion", "Cat"];

  // พิมพ์สมาชิกตัวที่ 2 (index 1)
  print("ข้อ1:");
  print(animals[1]);

  //ข้อ2
  // เพิ่มสมาชิก "Dog" เข้าไปใน List
  animals.add("Dog");

  // พิมพ์สมาชิกทั้งหมดใน List
  print("ข้อ2:");
  print(animals);

  //ข้อ3
  // พิมพ์จำนวนสมาชิกใน List
  print("ข้อ3:");
  print("จำนวนสมาชิกใน List คือ ${animals.length}");

  //ข้อ4
  // สร้าง Map ชื่อ studentScore
  Map<String, int> studentScore = {"math": 90, "english": 85};

  // พิมพ์คะแนนวิชา math ออกมา
  print("ข้อ4:");
  print("คะแนนวิชา math คือ ${studentScore["math"]}");

  //ข้อ5
  // สร้าง Set ชื่อ uniqueNumbers
  Set<int> uniqueNumbers = {10, 20, 10, 30, 20};

  // พิมพ์ Set ที่ได้ออกมา
  print("ข้อ5:");
  print("Set ที่ได้คือ: $uniqueNumbers");

  //ข้อ6
  // สร้าง List ชื่อ colors
  List<String> colors = ["Red", "Green", "Blue"];

  // ลบสมาชิกที่ตำแหน่ง index 1 (Green)
  colors.removeAt(1);

  // พิมพ์ List ที่เหลือ
  print("ข้อ6:");
  print("List ที่เหลือ: $colors");

  //ข้อ7
  // สร้าง List ชื่อ numbers
  List<int> numbers = [5, 10, 15, 10];

  // ใช้ .indexOf() เพื่อหาตำแหน่งของเลข 10
  int index = numbers.indexOf(10);

  // พิมพ์ตำแหน่งของเลข 10
  print("ข้อ7:");
  print("เลข 10 อยู่ที่ตำแหน่ง index: $index");

  //ข้อ8
  // ประกาศ List ชื่อ names โดยใช้ Generics เพื่อเก็บเฉพาะ String
  List<String> names = [];

  // เพิ่ม "John" (String)
  names.add("John");

  // ทดลองเพิ่ม 123 (int)
  // names.add(123);  // จะเกิดข้อผิดพลาดเพราะ 123 เป็น int ไม่ใช่ String

  // พิมพ์ List names
  print("ข้อ8:");
  print(names);

  //ข้อ9
  print("ข้อ9:");
  // ใช้ for...in loop เพื่อวนลูปผ่าน List
  for (var animal in animals) {
    // พิมพ์ "Animal: [ชื่อสัตว์]" ในแต่ละรอบ
    print("Animal: $animal");
  }

  //ข้อ10
  // ตรวจสอบว่า studentScore มี Key "science" หรือไม่
  bool hasScience = studentScore.containsKey("science");

  // พิมพ์ผลลัพธ์ที่ได้
  print("ข้อ10:");
  print("มี Key 'science' หรือไม่? $hasScience");

  //ข้อ11
  // สร้าง List listA และ listB
  List<int> listA = [1, 2];
  List<int> listB = [3, 4];

  // ใช้ Spread Operator (...) เพื่อสร้าง List ใหม่ชื่อ combined
  List<int> combined = [0, ...listA, ...listB, 5];

  // พิมพ์ List combined
  print("ข้อ11:");
  print(combined);

  //ข้อ12
  // กำหนดตัวแปร isPremiumUser
  bool isPremiumUser = false;

  // สร้าง List ชื่อ features ด้วย Collection if
  List<String> features = [
    "Basic Feature", // ค่านี้จะมีเสมอ
    if (isPremiumUser)
      "Premium Feature", // จะมีเฉพาะเมื่อ isPremiumUser เป็น true
  ];

  // พิมพ์ List features
  print("ข้อ12:");
  print(features);

  //ข้อ13
  // สร้าง List original
  List<int> original = [1, 2, 3];

  // ใช้ Collection for เพื่อสร้าง List ใหม่ชื่อ squares
  List<int> squares = [
    for (var number in original)
      number * number, // ยกกำลังสองของแต่ละสมาชิกใน original
  ];

  // พิมพ์ List squares
  print("ข้อ13:");
  print(squares);

  //ข้อ14
  // ใช้ .forEach() เพื่อวนลูปและพิมพ์ข้อมูล
  print("ข้อ14:");
  studentScore.forEach((key, value) {
    print("Subject: $key, Score: $value");
  });

  //ข้อ15
  // อธิบายสาเหตุ
  print("ข้อ15:");
  print(
    "สาเหตุที่ Set มีสมาชิกเพียง 3 ตัว (10, 20, 30) ทั้งๆ ที่เราพยายามใส่ข้อมูล 5 ตัว (10, 20, 10, 30, 20) คือ:",
  );
  print("- Set เป็นโครงสร้างข้อมูลที่ไม่อนุญาตให้เก็บค่าซ้ำกัน (ไม่มีค่าซ้ำ)");
  print(
    "- เมื่อเราพยายามเพิ่มค่าที่ซ้ำกัน เช่น 10 และ 20 ที่มีอยู่แล้วใน Set, ค่าเหล่านั้นจะถูกข้ามไปและไม่ถูกเพิ่มเข้าไปใน Set ใหม่",
  );
  print(
    "- ดังนั้น Set จะเก็บเฉพาะค่าที่ไม่ซ้ำกัน ซึ่งในกรณีนี้คือ 10, 20, และ 30",
  );
  print(
    "\nสรุป: Set จะเก็บเฉพาะค่าที่ไม่ซ้ำกัน ดังนั้นผลลัพธ์จะเป็น {10, 20, 30} เท่านั้น 😊",
  );
}
