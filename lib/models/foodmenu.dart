// เก็บข้อมูลชนิดอาหาร
enum FoodType {
  main(label: "ต้ม"),
  fried(label: "ทอด"),
  grill(label: "ปิ้งย่าง"),
  dessert(label: "ของหวาน"),
  drink(label: "เครื่องดื่ม");

  final String label;
  const FoodType({required this.label});
}

// เก็บข้อมูลรูปภาพเมนูอาหาร
enum Foodpic {
  menu1(namefood: "สุกี้", image: "assets/images/1.png"),
  menu2(namefood: "สลัดผัก", image: "assets/images/2.png"),
  menu3(namefood: "สเต็กหมู", image: "assets/images/3.png"),
  menu4(namefood: "สเต๊กเนื้อ", image: "assets/images/4.png"),
  menu5(namefood: "แฮมเบอร์เกอร์", image: "assets/images/5.png"),
  menu6(namefood: "พิซซ่า", image: "assets/images/6.png"),
  menu7(namefood: "ราเมนญี่ปุ่น", image: "assets/images/7.png"),
  menu8(namefood: "ต้มยำกุ้ง", image: "assets/images/8.png"),
  menu9(namefood: "ผัดไทยกุ้งสด", image: "assets/images/9.png"),
  menu10(namefood: "แกงเขียวหวานไก่", image: "assets/images/10.png"),
  menu11(namefood: "ข้าวมันไก่", image: "assets/images/11.png"),
  menu12(namefood: "ก๋วยเตี๋ยวเรือ", image: "assets/images/12.png");

  final String namefood;
  final String image;
  const Foodpic({required this.namefood, required this.image});
}

// คลาสเมนูอาหาร
class FoodMenu {
  final String name;
  final String component;
  final int price;
  final FoodType type;
  final Foodpic foodpic;

  FoodMenu({
    required this.name,
    required this.component,
    required this.price,
    required this.type,
    required this.foodpic,
  });
}

// เก็บข้อมูลทั้งหมด (เริ่มต้นมี 5 เมนู)
List<FoodMenu> emp = [
  FoodMenu(
    name: "สุกี้",
    component: "ผัก, หมู, วุ้นเส้น",
    price: 50,
    type: FoodType.main,
    foodpic: Foodpic.menu1,
  ),
  FoodMenu(
    name: "สลัดผัก",
    component: "ผักกาด, มะเขือเทศ, น้ำสลัด",
    price: 45,
    type: FoodType.dessert,
    foodpic: Foodpic.menu2,
  ),
  FoodMenu(
    name: "สเต็กหมู",
    component: "หมู, มันฝรั่งทอด, ซอสพริกไทยดำ",
    price: 120,
    type: FoodType.grill,
    foodpic: Foodpic.menu3,
  ),
  FoodMenu(
    name: "สเต๊กเนื้อ",
    component: "เนื้อ, มันบด, ผักลวก",
    price: 200,
    type: FoodType.grill,
    foodpic: Foodpic.menu4,
  ),
  FoodMenu(
    name: "แฮมเบอร์เกอร์",
    component: "ขนมปัง, หมู/เนื้อ, ชีส",
    price: 80,
    type: FoodType.fried,
    foodpic: Foodpic.menu5,
  ),
];
