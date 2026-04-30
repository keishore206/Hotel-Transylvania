import '../models/restaurant_model.dart';
import '../models/menu_item_model.dart';

class AppConstants {
  static const String appName = 'Urban Feast';
  static const String tagline = 'Providence Mall Food Delivered to Madagadipet';
  static const String deliveryLocation = 'Madagadipet';
  static const String pickupLocation = 'Providence Mall, Puducherry';

  static const double deliveryFee = 40.0;
}

class MockData {
  static final List<Restaurant> restaurants = [
    Restaurant(
      id: 'r1',
      name: 'Pizza Hut',
      image:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuC0yUczSX6ekNrCkfsNX_C3fJDdgXvZZ_Af0P-21i8kZPbWJ9xj4t_OMCwyFrLAjNGHyD4A7F-n5NcprdUTHSN2ccXBDBuXjWAUE149VTpEn8sbS_SOBebJN_4WLWJtbLYDRKrcxaiIADJM6Nvw23W6prvDvakutkNRLSpK87bOVkBt4z5NNLax0BzutxVk9RpNtRU2Y7daa9Y1Mwtl887HylRq0rfVcNrXWUwlPmSkSng1H2VUhGWB2--gp0Wu3a3dtAokw7DBemKZ',
      rating: 4.2,
      cuisine: 'Pizzas, Italian, Fast Food • ₹₹',
      distance: '3.2 km',
      deliveryFee: '₹40',
    ),
    Restaurant(
      id: 'r2',
      name: 'Burger King',
      image:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDGshM_FGncWsOlkSDTCld5uQCjjJeMRKX36McpCw_1Zu0Q97fzZwKvji7GINRYqUoS-NuySZ7HGKjy0Gm5OIvw9lbkfHqmdDc2dE_Lz1e8qtxxQbA_EPoNVcSQfJAp0RSbEQG2icQA8C4G89IuFd-VRB656--UV9uslSd_lvkd3wH34w_IJo1a_uqamsbnFyIWOM3zxIsA6bp-HyvmYI3qps2zgVwLor4lpsmLyLbpZjijyo1n-ktC-Erm6j8O_7A0oWfs5Sgle5V8',
      rating: 4.0,
      cuisine: 'Burgers, Fast Food, Beverages • ₹₹',
      distance: '4.5 km',
      deliveryFee: '₹50',
    ),
    Restaurant(
      id: 'r3',
      name: 'KFC',
      image:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDaScu8qU15IN5aECLxt01iVgk2BuMAgUpHGEkFQ_zYGO6oJ7lbOcJ29y5xnrAWyg18T6ZoJBnzwqunhPa4tgTsqBSEcH1OnLlc8IWrzumsN8jzr8YEe9kZ7cILH96KcQ-Eo2gPVkM9FS5dd0mmbtcepi1DP49JzntbOLDOrCLiL56x5WH3_HM4Bt7CRvdZBvflucMP_taQ3GVKpbLa_TBpq8D6ehpGyJuGlLbT_VQ4ZHCKTSDQT6-49PACz-GjhHFY8BoJrks8_uV7',
      rating: 4.3,
      cuisine: 'American, Fast Food, Snacks • ₹₹₹',
      distance: '5.1 km',
      deliveryFee: '₹60',
    ),
    Restaurant(
      id: 'r4',
      name: "Domino's Pizza",
      image:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDWto-Fcg3WSsKub1PAvmMnjIijyY7QVN4y1Q84EcJqCRGrmtvfFc-fmejbVQiyfr8beifkFwHQ8VyRI4b3e_GRgYOD3xju-1_GWmilO9QfJCJDRV2PBihkRlmHWamuX7Ra0OlwCKJGLd4k_U9XSihNLAO5EmWwgDyYDkuIs-WLMetriyLdTtzjQImrdi-lQSTkmNMny2FyXtSxelyBN8EZaD0wUfP82FYfn1ZmpKYXhlloGkqiKXasggeluf9XNpNyWzR_MQgfVH4Y',
      rating: 4.1,
      cuisine: 'Pizzas, Italian, Fast Food • ₹₹',
      distance: '3.8 km',
      deliveryFee: '₹35',
    ),
    Restaurant(
      id: 'r5',
      name: 'A2B - Adyar Ananda Bhavan',
      image:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCkVhyA6FIFrZFgDVWkCWMUGUoRo2Nud5UQyZ1UhGbXtLFyozBMyDp3WF_Ffs3tzBzony5gJpxAupXqPcySlUtMweNyGnIDwbx7R9sqMEm4itcN5CAeO1GUGGlP4K4KVL5W-cfY9aouA4Cakp9jizjY5EsyP6xuBxKrBOKUitiv_xyA3ogJUZFnnD1VeiDFqF6rzgXAOz0hkVisKWCmUMrdQgg_bWYAK5lOUgcRDBbbdgTDvf7TBJ7CMd6VxRIGxfUFooWXLSBy3QR7',
      rating: 4.4,
      cuisine: 'South Indian, Sweets, Snacks • ₹',
      distance: '2.5 km',
      deliveryFee: '₹30',
    ),
  ];

  static final Map<String, List<MenuItem>> menus = {
    'r1': [
      MenuItem(
        id: 'm1',
        restaurantId: 'r1',
        name: 'Margherita Pizza',
        price: 249,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuC0yUczSX6ekNrCkfsNX_C3fJDdgXvZZ_Af0P-21i8kZPbWJ9xj4t_OMCwyFrLAjNGHyD4A7F-n5NcprdUTHSN2ccXBDBuXjWAUE149VTpEn8sbS_SOBebJN_4WLWJtbLYDRKrcxaiIADJM6Nvw23W6prvDvakutkNRLSpK87bOVkBt4z5NNLax0BzutxVk9RpNtRU2Y7daa9Y1Mwtl887HylRq0rfVcNrXWUwlPmSkSng1H2VUhGWB2--gp0Wu3a3dtAokw7DBemKZ',
        description: 'Classic margherita with mozzarella, tomato sauce, and basil.',
        isVeg: true,
        category: 'Recommended',
      ),
      MenuItem(
        id: 'm2',
        restaurantId: 'r1',
        name: 'Pepperoni Pizza',
        price: 349,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuAjJ9EVUGRCOZXT33dVKNXcxehmZgFZMdtAuaqVB034R-QHDD5lYARfKOBJWgMZXZvadESgBj1dsgSxxZQmn7t6AS7saviru14Atzzy_e-e7TZ9xEqcpz1asRDyxGLdNREuqzG-dKUx7P07pUsYM6jVWWUsrXZD9bDQwrUMVRGIZp00YbDZfyvb4fD7iYdAcjv5OjRqi7Bc7grF62noExvwe-t61qOUNj-a7uIrnOOfqOxJpOX2WK4rdQ11uvpYv4IRWxmEtcaH4Mm6',
        description: 'Loaded with spicy pepperoni and extra mozzarella cheese.',
        isVeg: false,
        category: 'Recommended',
      ),
      MenuItem(
        id: 'm3',
        restaurantId: 'r1',
        name: 'Farmhouse Pizza',
        price: 329,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuC0yUczSX6ekNrCkfsNX_C3fJDdgXvZZ_Af0P-21i8kZPbWJ9xj4t_OMCwyFrLAjNGHyD4A7F-n5NcprdUTHSN2ccXBDBuXjWAUE149VTpEn8sbS_SOBebJN_4WLWJtbLYDRKrcxaiIADJM6Nvw23W6prvDvakutkNRLSpK87bOVkBt4z5NNLax0BzutxVk9RpNtRU2Y7daa9Y1Mwtl887HylRq0rfVcNrXWUwlPmSkSng1H2VUhGWB2--gp0Wu3a3dtAokw7DBemKZ',
        description: 'Fresh veggies and herbs on a cheesy base.',
        isVeg: true,
        category: 'Pizzas',
      ),
      MenuItem(
        id: 'm4',
        restaurantId: 'r1',
        name: 'Garlic Breadsticks',
        price: 139,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDYJgryP_Uguk4nbiu_xtGAy5Sz1rbtmwbX96FtRZxL4p40fvnwx694fSa9GiZChwT4uFBAhaBT4UuI9FXUnT4g4C_NkJHlwz5wEEpOWit6yMiit6-tHbYm86DiQO1EzjXmleBPkM4zCIlP9tp8UsJnkjxumvQR739u9ws4dP2cbwYbURKlimQpclPqWgL-q0PnRwM3pH3obT-dTVIRQ4dugHwQobkDI-RJXByg_USD6lw3CO0FzruSehgpLNU_k9t6MJmsRDqEeqZ-',
        description: 'Buttery garlic breadsticks with dipping sauce.',
        isVeg: true,
        category: 'Sides',
      ),
    ],
    'r2': [
      MenuItem(
        id: 'm5',
        restaurantId: 'r2',
        name: 'Classic Whopper',
        price: 219,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDGshM_FGncWsOlkSDTCld5uQCjjJeMRKX36McpCw_1Zu0Q97fzZwKvji7GINRYqUoS-NuySZ7HGKjy0Gm5OIvw9lbkfHqmdDc2dE_Lz1e8qtxxQbA_EPoNVcSQfJAp0RSbEQG2icQA8C4G89IuFd-VRB656--UV9uslSd_lvkd3wH34w_IJo1a_uqamsbnFyIWOM3zxIsA6bp-HyvmYI3qps2zgVwLor4lpsmLyLbpZjijyo1n-ktC-Erm6j8O_7A0oWfs5Sgle5V8',
        description: 'Flame-grilled beef patty with fresh veggies and sauce.',
        isVeg: false,
        category: 'Recommended',
      ),
      MenuItem(
        id: 'm6',
        restaurantId: 'r2',
        name: 'Chicken Burger',
        price: 179,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuC9bvaUwQUFxLETQyjg5W8TkQLbKThTvxILG5-n5sO8XvOuIoeWc8fzIoRRcozGwTmdyGh9oAmPLKeB9CJUFoS8CEGN41GfxVjLaTNN31bGzNbhxUa777guugvLooWFnQ6_AqfNk6pttZNoiTtLnOlsfZTu6LifRf7_2Wcwas7vxkKJ7MvWm70I50VmvnJfyWVYhpN5X1peZ8vie8L2YBhTUUC2tbuv5HIMynW6GFOLigSTjIdaMEDL8EdGBvCuIrK7VGd7M5-reWHX',
        description: 'Crispy chicken patty with lettuce and special sauce.',
        isVeg: false,
        category: 'Recommended',
      ),
      MenuItem(
        id: 'm7',
        restaurantId: 'r2',
        name: 'Veg Whopper',
        price: 189,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDGshM_FGncWsOlkSDTCld5uQCjjJeMRKX36McpCw_1Zu0Q97fzZwKvji7GINRYqUoS-NuySZ7HGKjy0Gm5OIvw9lbkfHqmdDc2dE_Lz1e8qtxxQbA_EPoNVcSQfJAp0RSbEQG2icQA8C4G89IuFd-VRB656--UV9uslSd_lvkd3wH34w_IJo1a_uqamsbnFyIWOM3zxIsA6bp-HyvmYI3qps2zgVwLor4lpsmLyLbpZjijyo1n-ktC-Erm6j8O_7A0oWfs5Sgle5V8',
        description: 'Flame-grilled veggie patty with fresh toppings.',
        isVeg: true,
        category: 'Burgers',
      ),
      MenuItem(
        id: 'm8',
        restaurantId: 'r2',
        name: 'French Fries (Regular)',
        price: 99,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDYJgryP_Uguk4nbiu_xtGAy5Sz1rbtmwbX96FtRZxL4p40fvnwx694fSa9GiZChwT4uFBAhaBT4UuI9FXUnT4g4C_NkJHlwz5wEEpOWit6yMiit6-tHbYm86DiQO1EzjXmleBPkM4zCIlP9tp8UsJnkjxumvQR739u9ws4dP2cbwYbURKlimQpclPqWgL-q0PnRwM3pH3obT-dTVIRQ4dugHwQobkDI-RJXByg_USD6lw3CO0FzruSehgpLNU_k9t6MJmsRDqEeqZ-',
        description: 'Crispy golden french fries.',
        isVeg: true,
        category: 'Sides',
      ),
    ],
    'r3': [
      MenuItem(
        id: 'm9',
        restaurantId: 'r3',
        name: 'Zinger Burger',
        price: 199,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuAVD9BFKW0loMXm1lGIatXhbS7nZdxwCtQS4geVXV8fs8HBh5-VgNmK7cg5be1rs2b-ScnEy68OB3j_k2rEHT0m7JrzZ1MQqjSl7BsqbruJiW78kxk_XAtLPouiAbLNkgRx7HH_R1vVdJb6-bdlUmLNHME_WnDsdkIm3J2B-MQcrbVC84Y8BCMvIUIc4eJWKKegez87K0MFQLPOb26U0t6wcpjYoHL0eanDLIyE9n-X_jcc-kz-88UnDWMw7FK2WBRUbUgKoWx2X9kc',
        description:
            'Signature chicken burger with crunchy fillet, veggies & mayo sauce.',
        isVeg: false,
        category: 'Recommended',
      ),
      MenuItem(
        id: 'm10',
        restaurantId: 'r3',
        name: 'Hot & Crispy Chicken (4 pcs)',
        price: 429,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuBbC7KZshxAnF2_1nAkSk0Tix7Uw7Et3yNjwmV8ySn3eviyeWJVH3U00971hUQ8G_YJ9AGg1wRH2qmuJJcgtu46na_Y_LPDu0FylxFrl5R1OxF_LYgAWKbeyhvnPDLvRqlXCWg2f3MgOpd5qPoHAVliZt42KFiOA4B5skXABvmBoOdXuw-uJOEmjRGQENVxU1cOY-HC3_RIx0YoE8dSOh4n1S_1J0DCTOtBuHJ5Zz1Nhp3ZE7eiLR4aGNeJjwVJ6P2nwGsJpvDr29UF',
        description:
            'Spicy, crunchy, juicy chicken that is authentically KFC.',
        isVeg: false,
        category: 'Recommended',
      ),
      MenuItem(
        id: 'm11',
        restaurantId: 'r3',
        name: 'Medium Fries',
        price: 119,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDYJgryP_Uguk4nbiu_xtGAy5Sz1rbtmwbX96FtRZxL4p40fvnwx694fSa9GiZChwT4uFBAhaBT4UuI9FXUnT4g4C_NkJHlwz5wEEpOWit6yMiit6-tHbYm86DiQO1EzjXmleBPkM4zCIlP9tp8UsJnkjxumvQR739u9ws4dP2cbwYbURKlimQpclPqWgL-q0PnRwM3pH3obT-dTVIRQ4dugHwQobkDI-RJXByg_USD6lw3CO0FzruSehgpLNU_k9t6MJmsRDqEeqZ-',
        description: 'Crispy french fries, perfect as a side.',
        isVeg: true,
        category: 'Sides',
      ),
      MenuItem(
        id: 'm12',
        restaurantId: 'r3',
        name: 'Popcorn Chicken',
        price: 179,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDaScu8qU15IN5aECLxt01iVgk2BuMAgUpHGEkFQ_zYGO6oJ7lbOcJ29y5xnrAWyg18T6ZoJBnzwqunhPa4tgTsqBSEcH1OnLlc8IWrzumsN8jzr8YEe9kZ7cILH96KcQ-Eo2gPVkM9FS5dd0mmbtcepi1DP49JzntbOLDOrCLiL56x5WH3_HM4Bt7CRvdZBvflucMP_taQ3GVKpbLa_TBpq8D6ehpGyJuGlLbT_VQ4ZHCKTSDQT6-49PACz-GjhHFY8BoJrks8_uV7',
        description: 'Bite-sized pieces of crispy fried chicken.',
        isVeg: false,
        category: 'Chicken',
      ),
    ],
    'r4': [
      MenuItem(
        id: 'm13',
        restaurantId: 'r4',
        name: 'Farmhouse Medium',
        price: 399,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuC0yUczSX6ekNrCkfsNX_C3fJDdgXvZZ_Af0P-21i8kZPbWJ9xj4t_OMCwyFrLAjNGHyD4A7F-n5NcprdUTHSN2ccXBDBuXjWAUE149VTpEn8sbS_SOBebJN_4WLWJtbLYDRKrcxaiIADJM6Nvw23W6prvDvakutkNRLSpK87bOVkBt4z5NNLax0BzutxVk9RpNtRU2Y7daa9Y1Mwtl887HylRq0rfVcNrXWUwlPmSkSng1H2VUhGWB2--gp0Wu3a3dtAokw7DBemKZ',
        description: 'Loaded with veggies and mozzarella cheese.',
        isVeg: true,
        category: 'Recommended',
      ),
      MenuItem(
        id: 'm14',
        restaurantId: 'r4',
        name: 'Pepper BBQ Chicken',
        price: 449,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDGshM_FGncWsOlkSDTCld5uQCjjJeMRKX36McpCw_1Zu0Q97fzZwKvji7GINRYqUoS-NuySZ7HGKjy0Gm5OIvw9lbkfHqmdDc2dE_Lz1e8qtxxQbA_EPoNVcSQfJAp0RSbEQG2icQA8C4G89IuFd-VRB656--UV9uslSd_lvkd3wH34w_IJo1a_uqamsbnFyIWOM3zxIsA6bp-HyvmYI3qps2zgVwLor4lpsmLyLbpZjijyo1n-ktC-Erm6j8O_7A0oWfs5Sgle5V8',
        description: 'BBQ chicken with pepper crust on cheesy pizza.',
        isVeg: false,
        category: 'Recommended',
      ),
      MenuItem(
        id: 'm15',
        restaurantId: 'r4',
        name: 'Garlic Bread with Cheese',
        price: 159,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDYJgryP_Uguk4nbiu_xtGAy5Sz1rbtmwbX96FtRZxL4p40fvnwx694fSa9GiZChwT4uFBAhaBT4UuI9FXUnT4g4C_NkJHlwz5wEEpOWit6yMiit6-tHbYm86DiQO1EzjXmleBPkM4zCIlP9tp8UsJnkjxumvQR739u9ws4dP2cbwYbURKlimQpclPqWgL-q0PnRwM3pH3obT-dTVIRQ4dugHwQobkDI-RJXByg_USD6lw3CO0FzruSehgpLNU_k9t6MJmsRDqEeqZ-',
        description: 'Garlic bread topped with melt-in-mouth cheese.',
        isVeg: true,
        category: 'Sides',
      ),
    ],
    'r5': [
      MenuItem(
        id: 'm16',
        restaurantId: 'r5',
        name: 'Mini Tiffin',
        price: 89,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuCkVhyA6FIFrZFgDVWkCWMUGUoRo2Nud5UQyZ1UhGbXtLFyozBMyDp3WF_Ffs3tzBzony5gJpxAupXqPcySlUtMweNyGnIDwbx7R9sqMEm4itcN5CAeO1GUGGlP4K4KVL5W-cfY9aouA4Cakp9jizjY5EsyP6xuBxKrBOKUitiv_xyA3ogJUZFnnD1VeiDFqF6rzgXAOz0hkVisKWCmUMrdQgg_bWYAK5lOUgcRDBbbdgTDvf7TBJ7CMd6VxRIGxfUFooWXLSBy3QR7',
        description: 'Assorted mini South Indian delights.',
        isVeg: true,
        category: 'Recommended',
      ),
      MenuItem(
        id: 'm17',
        restaurantId: 'r5',
        name: 'Filter Coffee',
        price: 49,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuCkVhyA6FIFrZFgDVWkCWMUGUoRo2Nud5UQyZ1UhGbXtLFyozBMyDp3WF_Ffs3tzBzony5gJpxAupXqPcySlUtMweNyGnIDwbx7R9sqMEm4itcN5CAeO1GUGGlP4K4KVL5W-cfY9aouA4Cakp9jizjY5EsyP6xuBxKrBOKUitiv_xyA3ogJUZFnnD1VeiDFqF6rzgXAOz0hkVisKWCmUMrdQgg_bWYAK5lOUgcRDBbbdgTDvf7TBJ7CMd6VxRIGxfUFooWXLSBy3QR7',
        description: 'Authentic South Indian filter coffee.',
        isVeg: true,
        category: 'Beverages',
      ),
      MenuItem(
        id: 'm18',
        restaurantId: 'r5',
        name: 'Masala Dosa',
        price: 99,
        image:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuCkVhyA6FIFrZFgDVWkCWMUGUoRo2Nud5UQyZ1UhGbXtLFyozBMyDp3WF_Ffs3tzBzony5gJpxAupXqPcySlUtMweNyGnIDwbx7R9sqMEm4itcN5CAeO1GUGGlP4K4KVL5W-cfY9aouA4Cakp9jizjY5EsyP6xuBxKrBOKUitiv_xyA3ogJUZFnnD1VeiDFqF6rzgXAOz0hkVisKWCmUMrdQgg_bWYAK5lOUgcRDBbbdgTDvf7TBJ7CMd6VxRIGxfUFooWXLSBy3QR7',
        description: 'Crispy dosa with spiced potato filling.',
        isVeg: true,
        category: 'Recommended',
      ),
    ],
  };
}
