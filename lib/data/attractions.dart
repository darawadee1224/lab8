import '../models/attraction.dart';

const List<Attraction> sampleAttractions = [
  Attraction(
    id: 'a1',
    name: 'น้ำตกทีลอซู',
    province: 'ตาก',
    description:
        'น้ำตกขนาดใหญ่ บริเวณป่าอุดมสมบูรณ์ ช่วงฝนจะมีน้ำมากและยิ่งใหญ่ ต้องเดินป่าบางส่วนเพื่อเข้าชม',
    imageUrl:
        'https://images.unsplash.com/photo-1470770903676-69b98201ea1c?auto=format&fit=crop&w=1200&q=80',
    score: 4.95,
    tags: ['น้ำตก', 'ธรรมชาติ'],
  ),
  Attraction(
    id: 'a2',
    name: 'น้ำตกเอราวัณ',
    province: 'กาญจนบุรี',
    description:
        'น้ำตกหลายชั้น น้ำใส เหมาะเที่ยวหน้าฝน เมื่อน้ำเยอะจะสวยมาก และมีแอ่งให้ลงเล่นได้ในบางชั้น',
  imageUrl:
    'erawan-waterfall-3.jpg',
    score: 4.85,
    tags: ['น้ำตก', 'ธรรมชาติ'],
  ),
  Attraction(
    id: 'a3',
    name: 'ดอยอินทนนท์',
    province: 'เชียงใหม่',
    description:
        'ยอดดอยสูงสุดของไทย มีทะเลหมอกและพืชพรรณสวยงาม ช่วงฝนจะเห็นหมอกและดอกไม้เปลี่ยนแปลงสวยงาม',
    imageUrl:
        'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=1200&q=80',
    score: 4.8,
    tags: ['ดอย', 'ธรรมชาติ'],
  ),
  Attraction(
    id: 'a4',
    name: 'ปางอุ๋ง',
    province: 'แม่ฮ่องสอน',
    description:
        'เรียกว่า "สวิตเซอร์แลนด์เมืองไทย" บรรยากาศหมอกและทะเลสาบ สวยงามโดยเฉพาะหลังฝน',
    imageUrl:
        'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=1200&q=80',
    score: 4.75,
    tags: ['ทะเลหมอก', 'ธรรมชาติ'],
  ),
  Attraction(
    id: 'a5',
    name: 'ภูทับเบิก',
    province: 'เพชรบูรณ์',
    description:
        'ทุ่งนาและหมอกสวยงามในฤดูฝน เหมาะสำหรับชมวิวและถ่ายรูปทิวทัศน์',
    imageUrl:
        'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?auto=format&fit=crop&w=1200&q=80',
    score: 4.7,
    tags: ['ดอย', 'ทะเลหมอก'],
  ),
  Attraction(
    id: 'a6',
    name: 'เขาใหญ่',
    province: 'นครราชสีมา',
    description:
        'อุทยานแห่งชาติขนาดใหญ่ ใกล้กรุงเทพ ช่วงฝนมีความเขียวและน้ำตกเล็กๆ ให้เดินเที่ยว',
    imageUrl:
        'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=1200&q=80',
    score: 4.65,
    tags: ['อุทยาน', 'ธรรมชาติ'],
  ),
  Attraction(
    id: 'a7',
    name: 'เขาสก (เขื่อนเชี่ยวหลาน)',
    province: 'สุราษฎร์ธานี',
    description:
        'ทะเลสาบและเขาหินปูนที่สวยงาม เหมาะล่องเรือชมธรรมชาติในหน้าฝน',
    imageUrl:
        'https://images.unsplash.com/photo-1508921912186-1d1a45ebb3c1?auto=format&fit=crop&w=1200&q=80',
    score: 4.7,
    tags: ['ทะเลสาบ', 'ธรรมชาติ'],
  ),
  Attraction(
    id: 'a8',
    name: 'อุทยานแห่งชาติคลองพระยาบาล',
    province: 'ชุมพร',
    description: 'พื้นที่ป่าชายเลนและชายหาดสงบ เหมาะพักผ่อนหน้าฝน',
    imageUrl:
        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=1200&q=80',
    score: 4.4,
    tags: ['ชายหาด', 'ธรรมชาติ'],
  ),
  Attraction(
    id: 'a9',
    name: 'เกาะช้าง',
    province: 'ตราด',
    description:
        'เกาะใหญ่ทางฝั่งตะวันออกของไทย ช่วงฝนมีทะเลสวยและบรรยากาศสงบ เหมาะสำหรับคนชอบทะเลในหน้าฝน',
    imageUrl:
        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=1200&q=80',
    score: 4.55,
    tags: ['ทะเล', 'ชายหาด'],
  ),
  Attraction(
    id: 'a10',
    name: 'เขาค้อ',
    province: 'เพชรบูรณ์',
    description:
        'ภูเขาและไร่ทิวทัศน์สวยงาม ช่วงฝนต้นไม้เขียวขจีและมีหมอกบางๆ ในตอนเช้า',
    imageUrl:
        'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=80',
    score: 4.6,
    tags: ['ดอย', 'ธรรมชาติ'],
  ),
  Attraction(
    id: 'a11',
    name: 'อุทยานแห่งชาติหมู่เกาะสิมิลัน',
    province: 'พังงา',
    description:
        'น้ำทะเลใสและแนวปะการัง แม้ฤดูฝนอาจมีข้อจำกัดแต่ทัศนียภาพใต้ทะเลยังสวย',
    imageUrl:
        'https://images.unsplash.com/photo-1493558103817-58b2924bce98?auto=format&fit=crop&w=1200&q=80',
    score: 4.5,
    tags: ['ทะเล', 'ดำน้ำ'],
  ),
  Attraction(
    id: 'a12',
    name: 'ภูเรือ',
    province: 'เลย',
    description:
        'ยอดเขาที่มีทุ่งดอกไม้และทะเลหมอก ยอดนิยมในหน้าฝนสำหรับคนชอบบรรยากาศหนาวและหมอก',
    imageUrl:
        'https://images.unsplash.com/photo-1470770903676-69b98201ea1c?auto=format&fit=crop&w=1200&q=80',
    score: 4.45,
    tags: ['ดอย', 'ทะเลหมอก'],
  ),
  Attraction(
    id: 'a13',
    name: 'ปาย',
    province: 'แม่ฮ่องสอน',
    description:
        'เมืองเล็กบรรยากาศสโลว์ไลฟ์ มีถนนและวิวเขียวขจีในฤดูฝน เหมาะท่องเที่ยวเชิงธรรมชาติ',
    imageUrl:
        'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?auto=format&fit=crop&w=1200&q=80',
    score: 4.35,
    tags: ['ชุมชน', 'ธรรมชาติ'],
  ),
  Attraction(
    id: 'a14',
    name: 'หมู่บ้านแม่กำปอง',
    province: 'เชียงใหม่',
    description:
        'หมู่บ้านเล็กๆ ในหุบเขา วิถีชุมชนและน้ำตกเล็กๆ เหมาะสำหรับวันที่ต้องการหนีฝนไปชิลในบรรยากาศเขียว',
  imageUrl:
    'IMG_5499-800x445.jpg',
    score: 4.3,
    tags: ['ชุมชน', 'ธรรมชาติ'],
  ),
  Attraction(
    id: 'a15',
    name: 'เกาะหลีเป๊ะ',
    province: 'สตูล',
    description:
        'เกาะน้ำใสของทะเลอันดามัน ช่วงฝนต้องเช็กสภาพอากาศ แต่น้ำใสมากในช่วงที่ฟ้าสลับครึ้ม',
    imageUrl:
        'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?auto=format&fit=crop&w=1200&q=80',
    score: 4.25,
    tags: ['ทะเล', 'ชายหาด'],
  ),
  Attraction(
    id: 'a16',
    name: 'อุทยานประวัติศาสตร์สุโขทัย',
    province: 'สุโขทัย',
    description:
        'เมืองเก่าทางประวัติศาสตร์ ต้นไม้และทุ่งในฤดูฝนทำให้ซากปรักหักพังดูเขียวชอุ่มและสวยงาม',
    imageUrl:
        'https://images.unsplash.com/photo-1470770903676-69b98201ea1c?auto=format&fit=crop&w=1200&q=80',
    score: 4.2,
    tags: ['ประวัติศาสตร์', 'วัฒนธรรม'],
  ),
  Attraction(
    id: 'a17',
    name: 'เกาะพะงัน',
    province: 'สุราษฎร์ธานี',
    description:
        'เกาะที่มีชายหาดหลายแบบและธรรมชาติสวยงาม ช่วงฝนอาจเงียบสงบและเป็นส่วนตัว',
    imageUrl:
        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=1200&q=80',
    score: 4.15,
    tags: ['ทะเล', 'ชายหาด'],
  ),
  Attraction(
    id: 'a18',
    name: 'อ่าวมาหยา (หมู่เกาะพีพี)',
    province: 'กระบี่',
    description:
        'ชายหาดและผาหินปูนที่โด่งดัง ช่วงฝนอาจมีคลื่นสูง แต่บรรยากาศและทัศนียภาพยังคงน่าประทับใจ',
    imageUrl:
        'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=80',
    score: 4.3,
    tags: ['ทะเล', 'ชายหาด'],
  ),
  Attraction(
    id: 'a19',
    name: 'เกาะพยาม',
    province: 'ระนอง',
    description:
        'เกาะเงียบสงบ น้ำใสและหาดทรายสวย เหมาะสำหรับการพักผ่อนในหน้าฝนเมื่อสภาพอากาศเอื้ออำนวย',
    imageUrl:
        'https://images.unsplash.com/photo-1493558103817-58b2924bce98?auto=format&fit=crop&w=1200&q=80',
    score: 4.1,
    tags: ['ทะเล', 'ชายหาด'],
  ),
  Attraction(
    id: 'a20',
    name: 'หาดเจ้าหลาว',
    province: 'จันทบุรี',
    description:
        'ชายหาดยาวและเงียบสงบ น้ำใสในบางช่วงของฤดูฝน เหมาะสำหรับการพักผ่อนแบบสโลว์ไลฟ์',
    imageUrl:
        'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=80',
    score: 4.0,
    tags: ['ทะเล', 'ชายหาด'],
  ),
];
