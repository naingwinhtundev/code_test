import 'package:code_test/data/vos/product_vo.dart';

const itemViewProductNameMaxLine = 1;
const searchTextFieldMaxLine = 1;
const shoppingCartImageViewHeight = 100.0;
const shoppingCartImageViewWidth = 90.0;
const longButtonHeight = 50.0;

/// data
List<ProductVO> demoProductList = [
  ProductVO(
    id: 1,
    name: "Apple",
    price: 3000,
    images: [
      "https://assets.clevelandclinic.org/transform/LargeFeatureImage/cd71f4bd-81d4-45d8-a450-74df78e4477a/Apples-184940975-770x533-1_jpg",
    ],
    description:
        "Fresh and juicy red apples are one of nature’s most timeless gifts, enjoyed across cultures, cuisines, and generations. Their crisp bite, sweet yet slightly tart flavor, and vibrant appearance make them not only a delight to eat but also a symbol of health, abundance, and even tradition. When you pick up a perfectly ripened red apple, you notice the glossy skin shining under the light, a deep shade that can range from bright scarlet to rich crimson. The skin is thin yet protective, keeping the delicate white flesh inside safe and bursting with juice. Biting into one releases a refreshing crunch, followed almost instantly by a rush of sweetness that spreads across your tongue. Some varieties lean toward honey-like richness, while others carry a balanced tartness that tingles on the palate. This complexity is what makes red apples so universally appealing—they cater to every preference, whether you like them sugary, tangy, or somewhere in between. Each bite feels like a natural burst of energy, which is why apples have long been associated with vitality and well-being. Nutritionally, red apples are a powerhouse in their own right. Packed with dietary fiber, they support healthy digestion and help keep you feeling full for longer periods. Their natural sugars provide a clean source of energy, unlike processed snacks that often leave you sluggish. Apples are also rich in antioxidants, particularly quercetin and vitamin C, which strengthen the immune system and help the body fight off everyday stressors. Eating an apple a day truly does reflect the old saying about keeping the doctor away. Beyond health, apples carry cultural and symbolic weight. In many traditions, they represent knowledge, temptation, or even love. Think of the apple as a central figure in mythology and literature—it has been featured in ancient Greek stories, Biblical accounts, and even modern fairy tales. Its deep red hue is often tied to passion, romance, and vitality, making it more than just a fruit but also a metaphor for life’s sweetest and most meaningful experiences.",
    link: "https://example.com/product/apple",
    isFavorite: false,
    isAddedToCart: false,
    quantity: 0,
  ),
  ProductVO(
    id: 2,
    name: "Banana",
    price: 2000,
    images: [
      "https://www.bobtailfruit.co.uk/media/mageplaza/blog/post/4/2/42e9as7nataai4a6jcufwg.jpeg"
    ],
    description:
        "Fresh and juicy red apples are one of nature’s most timeless gifts, enjoyed across cultures, cuisines, and generations. Their crisp bite, sweet yet slightly tart flavor, and vibrant appearance make them not only a delight to eat but also a symbol of health, abundance, and even tradition. When you pick up a perfectly ripened red apple, you notice the glossy skin shining under the light, a deep shade that can range from bright scarlet to rich crimson. The skin is thin yet protective, keeping the delicate white flesh inside safe and bursting with juice. Biting into one releases a refreshing crunch, followed almost instantly by a rush of sweetness that spreads across your tongue. Some varieties lean toward honey-like richness, while others carry a balanced tartness that tingles on the palate. This complexity is what makes red apples so universally appealing—they cater to every preference, whether you like them sugary, tangy, or somewhere in between. Each bite feels like a natural burst of energy, which is why apples have long been associated with vitality and well-being. Nutritionally, red apples are a powerhouse in their own right. Packed with dietary fiber, they support healthy digestion and help keep you feeling full for longer periods. Their natural sugars provide a clean source of energy, unlike processed snacks that often leave you sluggish. Apples are also rich in antioxidants, particularly quercetin and vitamin C, which strengthen the immune system and help the body fight off everyday stressors. Eating an apple a day truly does reflect the old saying about keeping the doctor away. Beyond health, apples carry cultural and symbolic weight. In many traditions, they represent knowledge, temptation, or even love. Think of the apple as a central figure in mythology and literature—it has been featured in ancient Greek stories, Biblical accounts, and even modern fairy tales. Its deep red hue is often tied to passion, romance, and vitality, making it more than just a fruit but also a metaphor for life’s sweetest and most meaningful experiences.",
    link: "https://example.com/product/banana",
    isFavorite: false,
    isAddedToCart: false,
    quantity: 0,
  ),
  ProductVO(
    id: 3,
    name: "Orange",
    price: 2500,
    images: ["https://cdn.britannica.com/24/174524-050-A851D3F2/Oranges.jpg"],
    description:
        "Fresh and juicy red apples are one of nature’s most timeless gifts, enjoyed across cultures, cuisines, and generations. Their crisp bite, sweet yet slightly tart flavor, and vibrant appearance make them not only a delight to eat but also a symbol of health, abundance, and even tradition. When you pick up a perfectly ripened red apple, you notice the glossy skin shining under the light, a deep shade that can range from bright scarlet to rich crimson. The skin is thin yet protective, keeping the delicate white flesh inside safe and bursting with juice. Biting into one releases a refreshing crunch, followed almost instantly by a rush of sweetness that spreads across your tongue. Some varieties lean toward honey-like richness, while others carry a balanced tartness that tingles on the palate. This complexity is what makes red apples so universally appealing—they cater to every preference, whether you like them sugary, tangy, or somewhere in between. Each bite feels like a natural burst of energy, which is why apples have long been associated with vitality and well-being. Nutritionally, red apples are a powerhouse in their own right. Packed with dietary fiber, they support healthy digestion and help keep you feeling full for longer periods. Their natural sugars provide a clean source of energy, unlike processed snacks that often leave you sluggish. Apples are also rich in antioxidants, particularly quercetin and vitamin C, which strengthen the immune system and help the body fight off everyday stressors. Eating an apple a day truly does reflect the old saying about keeping the doctor away. Beyond health, apples carry cultural and symbolic weight. In many traditions, they represent knowledge, temptation, or even love. Think of the apple as a central figure in mythology and literature—it has been featured in ancient Greek stories, Biblical accounts, and even modern fairy tales. Its deep red hue is often tied to passion, romance, and vitality, making it more than just a fruit but also a metaphor for life’s sweetest and most meaningful experiences.",
    link: "https://example.com/product/orange",
    isFavorite: false,
    isAddedToCart: false,
    quantity: 0,
  ),
  ProductVO(
    id: 4,
    name: "Mango",
    price: 4000,
    images: [
      "https://product.hstatic.net/200000325223/product/z2448801590715_13b24f7c102a0157944e3358d8435576_51e47991308140389238830f068c0f34_master.jpg"
    ],
    description:
        "Fresh and juicy red apples are one of nature’s most timeless gifts, enjoyed across cultures, cuisines, and generations. Their crisp bite, sweet yet slightly tart flavor, and vibrant appearance make them not only a delight to eat but also a symbol of health, abundance, and even tradition. When you pick up a perfectly ripened red apple, you notice the glossy skin shining under the light, a deep shade that can range from bright scarlet to rich crimson. The skin is thin yet protective, keeping the delicate white flesh inside safe and bursting with juice. Biting into one releases a refreshing crunch, followed almost instantly by a rush of sweetness that spreads across your tongue. Some varieties lean toward honey-like richness, while others carry a balanced tartness that tingles on the palate. This complexity is what makes red apples so universally appealing—they cater to every preference, whether you like them sugary, tangy, or somewhere in between. Each bite feels like a natural burst of energy, which is why apples have long been associated with vitality and well-being. Nutritionally, red apples are a powerhouse in their own right. Packed with dietary fiber, they support healthy digestion and help keep you feeling full for longer periods. Their natural sugars provide a clean source of energy, unlike processed snacks that often leave you sluggish. Apples are also rich in antioxidants, particularly quercetin and vitamin C, which strengthen the immune system and help the body fight off everyday stressors. Eating an apple a day truly does reflect the old saying about keeping the doctor away. Beyond health, apples carry cultural and symbolic weight. In many traditions, they represent knowledge, temptation, or even love. Think of the apple as a central figure in mythology and literature—it has been featured in ancient Greek stories, Biblical accounts, and even modern fairy tales. Its deep red hue is often tied to passion, romance, and vitality, making it more than just a fruit but also a metaphor for life’s sweetest and most meaningful experiences.",
    link: "https://example.com/product/mango",
    isFavorite: false,
    isAddedToCart: false,
    quantity: 0,
  ),
  ProductVO(
    id: 5,
    name: "Grapes",
    price: 3500,
    images: [
      "https://c1.wallpaperflare.com/preview/63/650/490/grape-red-grapes-fruit-nature.jpg"
    ],
    description:
        "Fresh and juicy red apples are one of nature’s most timeless gifts, enjoyed across cultures, cuisines, and generations. Their crisp bite, sweet yet slightly tart flavor, and vibrant appearance make them not only a delight to eat but also a symbol of health, abundance, and even tradition. When you pick up a perfectly ripened red apple, you notice the glossy skin shining under the light, a deep shade that can range from bright scarlet to rich crimson. The skin is thin yet protective, keeping the delicate white flesh inside safe and bursting with juice. Biting into one releases a refreshing crunch, followed almost instantly by a rush of sweetness that spreads across your tongue. Some varieties lean toward honey-like richness, while others carry a balanced tartness that tingles on the palate. This complexity is what makes red apples so universally appealing—they cater to every preference, whether you like them sugary, tangy, or somewhere in between. Each bite feels like a natural burst of energy, which is why apples have long been associated with vitality and well-being. Nutritionally, red apples are a powerhouse in their own right. Packed with dietary fiber, they support healthy digestion and help keep you feeling full for longer periods. Their natural sugars provide a clean source of energy, unlike processed snacks that often leave you sluggish. Apples are also rich in antioxidants, particularly quercetin and vitamin C, which strengthen the immune system and help the body fight off everyday stressors. Eating an apple a day truly does reflect the old saying about keeping the doctor away. Beyond health, apples carry cultural and symbolic weight. In many traditions, they represent knowledge, temptation, or even love. Think of the apple as a central figure in mythology and literature—it has been featured in ancient Greek stories, Biblical accounts, and even modern fairy tales. Its deep red hue is often tied to passion, romance, and vitality, making it more than just a fruit but also a metaphor for life’s sweetest and most meaningful experiences.",
    link: "https://example.com/product/grapes",
    isFavorite: false,
    isAddedToCart: false,
    quantity: 0,
  ),
  ProductVO(
    id: 6,
    name: "Watermelon",
    price: 5000,
    images: [
      "https://cdn.shopify.com/s/files/1/0442/8929/4491/files/Waternalon_cut_slices_SQ_shutterstock_619179680.jpg?v=1739356465"
    ],
    description:
        "Fresh and juicy red apples are one of nature’s most timeless gifts, enjoyed across cultures, cuisines, and generations. Their crisp bite, sweet yet slightly tart flavor, and vibrant appearance make them not only a delight to eat but also a symbol of health, abundance, and even tradition. When you pick up a perfectly ripened red apple, you notice the glossy skin shining under the light, a deep shade that can range from bright scarlet to rich crimson. The skin is thin yet protective, keeping the delicate white flesh inside safe and bursting with juice. Biting into one releases a refreshing crunch, followed almost instantly by a rush of sweetness that spreads across your tongue. Some varieties lean toward honey-like richness, while others carry a balanced tartness that tingles on the palate. This complexity is what makes red apples so universally appealing—they cater to every preference, whether you like them sugary, tangy, or somewhere in between. Each bite feels like a natural burst of energy, which is why apples have long been associated with vitality and well-being. Nutritionally, red apples are a powerhouse in their own right. Packed with dietary fiber, they support healthy digestion and help keep you feeling full for longer periods. Their natural sugars provide a clean source of energy, unlike processed snacks that often leave you sluggish. Apples are also rich in antioxidants, particularly quercetin and vitamin C, which strengthen the immune system and help the body fight off everyday stressors. Eating an apple a day truly does reflect the old saying about keeping the doctor away. Beyond health, apples carry cultural and symbolic weight. In many traditions, they represent knowledge, temptation, or even love. Think of the apple as a central figure in mythology and literature—it has been featured in ancient Greek stories, Biblical accounts, and even modern fairy tales. Its deep red hue is often tied to passion, romance, and vitality, making it more than just a fruit but also a metaphor for life’s sweetest and most meaningful experiences.",
    link: "https://example.com/product/watermelon",
    isFavorite: false,
    isAddedToCart: false,
    quantity: 0,
  ),
  ProductVO(
    id: 7,
    name: "Pineapple",
    price: 4500,
    images: [
      "https://img.lb.wbmdstatic.com/vim/live/webmd/consumer_assets/site_images/articles/health_tools/health_benefits_of_pineapple_slideshow/1800ss_getty_rf_pineapples.jpg?resize=728px:*&output-quality=75"
    ],
    description:
        "Fresh and juicy red apples are one of nature’s most timeless gifts, enjoyed across cultures, cuisines, and generations. Their crisp bite, sweet yet slightly tart flavor, and vibrant appearance make them not only a delight to eat but also a symbol of health, abundance, and even tradition. When you pick up a perfectly ripened red apple, you notice the glossy skin shining under the light, a deep shade that can range from bright scarlet to rich crimson. The skin is thin yet protective, keeping the delicate white flesh inside safe and bursting with juice. Biting into one releases a refreshing crunch, followed almost instantly by a rush of sweetness that spreads across your tongue. Some varieties lean toward honey-like richness, while others carry a balanced tartness that tingles on the palate. This complexity is what makes red apples so universally appealing—they cater to every preference, whether you like them sugary, tangy, or somewhere in between. Each bite feels like a natural burst of energy, which is why apples have long been associated with vitality and well-being. Nutritionally, red apples are a powerhouse in their own right. Packed with dietary fiber, they support healthy digestion and help keep you feeling full for longer periods. Their natural sugars provide a clean source of energy, unlike processed snacks that often leave you sluggish. Apples are also rich in antioxidants, particularly quercetin and vitamin C, which strengthen the immune system and help the body fight off everyday stressors. Eating an apple a day truly does reflect the old saying about keeping the doctor away. Beyond health, apples carry cultural and symbolic weight. In many traditions, they represent knowledge, temptation, or even love. Think of the apple as a central figure in mythology and literature—it has been featured in ancient Greek stories, Biblical accounts, and even modern fairy tales. Its deep red hue is often tied to passion, romance, and vitality, making it more than just a fruit but also a metaphor for life’s sweetest and most meaningful experiences.",
    link: "https://example.com/product/pineapple",
    isFavorite: false,
    isAddedToCart: false,
    quantity: 0,
  ),
  ProductVO(
    id: 8,
    name: "Papaya",
    price: 3800,
    images: [
      "https://www.shutterstock.com/image-photo/big-orange-papaya-gree-tree-600nw-2489304241.jpg"
    ],
    description:
        "Fresh and juicy red apples are one of nature’s most timeless gifts, enjoyed across cultures, cuisines, and generations. Their crisp bite, sweet yet slightly tart flavor, and vibrant appearance make them not only a delight to eat but also a symbol of health, abundance, and even tradition. When you pick up a perfectly ripened red apple, you notice the glossy skin shining under the light, a deep shade that can range from bright scarlet to rich crimson. The skin is thin yet protective, keeping the delicate white flesh inside safe and bursting with juice. Biting into one releases a refreshing crunch, followed almost instantly by a rush of sweetness that spreads across your tongue. Some varieties lean toward honey-like richness, while others carry a balanced tartness that tingles on the palate. This complexity is what makes red apples so universally appealing—they cater to every preference, whether you like them sugary, tangy, or somewhere in between. Each bite feels like a natural burst of energy, which is why apples have long been associated with vitality and well-being. Nutritionally, red apples are a powerhouse in their own right. Packed with dietary fiber, they support healthy digestion and help keep you feeling full for longer periods. Their natural sugars provide a clean source of energy, unlike processed snacks that often leave you sluggish. Apples are also rich in antioxidants, particularly quercetin and vitamin C, which strengthen the immune system and help the body fight off everyday stressors. Eating an apple a day truly does reflect the old saying about keeping the doctor away. Beyond health, apples carry cultural and symbolic weight. In many traditions, they represent knowledge, temptation, or even love. Think of the apple as a central figure in mythology and literature—it has been featured in ancient Greek stories, Biblical accounts, and even modern fairy tales. Its deep red hue is often tied to passion, romance, and vitality, making it more than just a fruit but also a metaphor for life’s sweetest and most meaningful experiences.",
    link: "https://example.com/product/papaya",
    isFavorite: false,
    isAddedToCart: false,
    quantity: 0,
  ),
  ProductVO(
    id: 9,
    name: "Strawberry",
    price: 6000,
    images: [
      "https://hips.hearstapps.com/clv.h-cdn.co/assets/15/22/1432664914-strawberry-facts1.jpg?crop=1xw:0.8332147937411095xh;center,center"
    ],
    description:
        "Fresh and juicy red apples are one of nature’s most timeless gifts, enjoyed across cultures, cuisines, and generations. Their crisp bite, sweet yet slightly tart flavor, and vibrant appearance make them not only a delight to eat but also a symbol of health, abundance, and even tradition. When you pick up a perfectly ripened red apple, you notice the glossy skin shining under the light, a deep shade that can range from bright scarlet to rich crimson. The skin is thin yet protective, keeping the delicate white flesh inside safe and bursting with juice. Biting into one releases a refreshing crunch, followed almost instantly by a rush of sweetness that spreads across your tongue. Some varieties lean toward honey-like richness, while others carry a balanced tartness that tingles on the palate. This complexity is what makes red apples so universally appealing—they cater to every preference, whether you like them sugary, tangy, or somewhere in between. Each bite feels like a natural burst of energy, which is why apples have long been associated with vitality and well-being. Nutritionally, red apples are a powerhouse in their own right. Packed with dietary fiber, they support healthy digestion and help keep you feeling full for longer periods. Their natural sugars provide a clean source of energy, unlike processed snacks that often leave you sluggish. Apples are also rich in antioxidants, particularly quercetin and vitamin C, which strengthen the immune system and help the body fight off everyday stressors. Eating an apple a day truly does reflect the old saying about keeping the doctor away. Beyond health, apples carry cultural and symbolic weight. In many traditions, they represent knowledge, temptation, or even love. Think of the apple as a central figure in mythology and literature—it has been featured in ancient Greek stories, Biblical accounts, and even modern fairy tales. Its deep red hue is often tied to passion, romance, and vitality, making it more than just a fruit but also a metaphor for life’s sweetest and most meaningful experiences.",
    link: "https://example.com/product/strawberry",
    isFavorite: false,
    isAddedToCart: false,
    quantity: 0,
  ),
  ProductVO(
    id: 10,
    name: "Blueberry",
    price: 7000,
    images: [
      "https://freedomtreefarms.com/cdn/shop/collections/1_bddce89c-0097-45d3-a062-ac4a1a57be4e.png?v=1720642655"
    ],
    description:
        "Fresh and juicy red apples are one of nature’s most timeless gifts, enjoyed across cultures, cuisines, and generations. Their crisp bite, sweet yet slightly tart flavor, and vibrant appearance make them not only a delight to eat but also a symbol of health, abundance, and even tradition. When you pick up a perfectly ripened red apple, you notice the glossy skin shining under the light, a deep shade that can range from bright scarlet to rich crimson. The skin is thin yet protective, keeping the delicate white flesh inside safe and bursting with juice. Biting into one releases a refreshing crunch, followed almost instantly by a rush of sweetness that spreads across your tongue. Some varieties lean toward honey-like richness, while others carry a balanced tartness that tingles on the palate. This complexity is what makes red apples so universally appealing—they cater to every preference, whether you like them sugary, tangy, or somewhere in between. Each bite feels like a natural burst of energy, which is why apples have long been associated with vitality and well-being. Nutritionally, red apples are a powerhouse in their own right. Packed with dietary fiber, they support healthy digestion and help keep you feeling full for longer periods. Their natural sugars provide a clean source of energy, unlike processed snacks that often leave you sluggish. Apples are also rich in antioxidants, particularly quercetin and vitamin C, which strengthen the immune system and help the body fight off everyday stressors. Eating an apple a day truly does reflect the old saying about keeping the doctor away. Beyond health, apples carry cultural and symbolic weight. In many traditions, they represent knowledge, temptation, or even love. Think of the apple as a central figure in mythology and literature—it has been featured in ancient Greek stories, Biblical accounts, and even modern fairy tales. Its deep red hue is often tied to passion, romance, and vitality, making it more than just a fruit but also a metaphor for life’s sweetest and most meaningful experiences.",
    link: "https://example.com/product/blueberry",
    isFavorite: false,
    isAddedToCart: false,
    quantity: 0,
  ),
];
