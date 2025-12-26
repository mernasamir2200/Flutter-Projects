import '../models/planet.dart';
 List<Planet> planets = <Planet>[
   Planet(
    name: 'Mercury',
    imagePath: 'assets/images/mercury.png',
    headerImagePath: 'assets/images/Rectangle 4.png',
    subtitle: 'Mercury: The Swift Planet',
    about:
    'Mercury is the closest planet to the Sun and the smallest in the Solar System. '
        'It has almost no atmosphere, which causes extreme temperature changes between day and night. '
        'Because it is so close to the Sun, it completes an orbit very quickly compared to other planets.',
    stats: {
      'Distance from Sun (km) :': '57909227',
      'Length of Day (hours) :': '1407.6',
      'Orbital Period (Earth years) :': '0.24',
      'Radius (km) :': '2439.7',
      'Mass (kg) :': '3.301 × 10^23',
      'Gravity (m/s²) :': '3.70',
      'Surface Area (km²) :': '7.48 × 10^7',
    },
  ),
   Planet(
    name: 'Venus',
    imagePath: 'assets/images/venus.png',
    headerImagePath: 'assets/images/Rectangle 4.png',
    subtitle: 'Venus: Earth’s Twin',
    about:
    'Venus is similar in size to Earth, but it has a thick, toxic atmosphere rich in carbon dioxide. '
        'This creates an intense greenhouse effect, making Venus the hottest planet. '
        'It also rotates very slowly and in the opposite direction of most planets.',
    stats: {
      'Distance from Sun (km) :': '108209475',
      'Length of Day (hours) :': '5832.5',
      'Orbital Period (Earth years) :': '0.62',
      'Radius (km) :': '6051.8',
      'Mass (kg) :': '4.867 × 10^24',
      'Gravity (m/s²) :': '8.87',
      'Surface Area (km²) :': '4.60 × 10^8',
    },
  ),

   Planet(
    name: 'Earth',
    imagePath: 'assets/images/earth 1.png',
    headerImagePath: 'assets/images/Rectangle 4.png',
    subtitle: 'Earth: Our Blue Marble',
    about:
    'Earth is the only known planet in the universe that supports life. '
        'Its unique combination of factors, including liquid water, a breathable atmosphere, '
        'and a suitable distance from the Sun, has created the ideal conditions for the development '
        'of complex organisms. Earth\'s magnetic field protects it from harmful solar radiation, '
        'and its atmosphere helps to regulate temperature and weather patterns.',
    stats: {
      'Distance from Sun (km) :': '149598026',
      'Length of Day (hours) :': '23.93',
      'Orbital Period (Earth years) :': '1',
      'Radius (km) :': '6371',
      'Mass (kg) :': '5.972 × 10^24',
      'Gravity (m/s²) :': '9.81',
      'Surface Area (km²) :': '5.10 × 10^8',
    },
  ),
 Planet(
    name: 'Mars',
    imagePath: 'assets/images/mars.png',
    headerImagePath: 'assets/images/Rectangle 4.png',
    subtitle: 'Mars: The Red Planet',
    about:
    'Mars is known as the Red Planet because of iron oxide (rust) on its surface. '
        'It has the largest volcano in the Solar System and evidence suggests it once had flowing water. '
        'Mars is a key target for exploration due to the possibility of past microbial life.',
    stats: {
      'Distance from Sun (km) :': '227943824',
      'Length of Day (hours) :': '24.62',
      'Orbital Period (Earth years) :': '1.88',
      'Radius (km) :': '3389.5',
      'Mass (kg) :': '6.417 × 10^23',
      'Gravity (m/s²) :': '3.71',
      'Surface Area (km²) :': '1.45 × 10^8',
    },
  ),
   Planet(
    name: 'Jupiter',
    imagePath: 'assets/images/jupiter.png',
    headerImagePath: 'assets/images/Rectangle 4.png',
    subtitle: 'Jupiter: The Gas Giant',
    about:
    'Jupiter is the largest planet in the Solar System and is famous for the Great Red Spot, '
        'a giant storm that has lasted for centuries. It is mostly made of hydrogen and helium '
        'and has many moons and faint rings.',
    stats: {
      'Distance from Sun (km) :': '778340821',
      'Length of Day (hours) :': '9.93',
      'Orbital Period (Earth years) :': '11.86',
      'Radius (km) :': '69911',
      'Mass (kg) :': '1.898 × 10^27',
      'Gravity (m/s²) :': '24.79',
      'Surface Area (km²) :': '6.14 × 10^10',
    },
  ),

 Planet(
    name: 'Saturn',
    imagePath: 'assets/images/saturn.png',
    headerImagePath: 'assets/images/Rectangle 4.png',
    subtitle: 'Saturn: The Ringed Planet',
    about:
    'Saturn is known for its beautiful ring system made of ice and rock. '
        'It is a gas giant like Jupiter and has many moons, including Titan, '
        'which has a thick atmosphere and lakes of liquid methane.',
    stats: {
      'Distance from Sun (km) :': '1426666422',
      'Length of Day (hours) :': '10.7',
      'Orbital Period (Earth years) :': '29.46',
      'Radius (km) :': '58232',
      'Mass (kg) :': '5.683 × 10^26',
      'Gravity (m/s²) :': '10.44',
      'Surface Area (km²) :': '4.27 × 10^10',
    },
  ),

 Planet(
    name: 'Uranus',
    imagePath: 'assets/images/uranus 1.png',
    headerImagePath: 'assets/images/Rectangle 4.png',
    subtitle: 'Uranus: The Ice Giant',
    about:
    'Uranus is an ice giant with a blue-green color due to methane in its atmosphere. '
        'It rotates on its side, likely because of a massive collision long ago. '
        'This unusual tilt causes extreme seasons that last for years.',
    stats: {
      'Distance from Sun (km) :': '2870658186',
      'Length of Day (hours) :': '17.24',
      'Orbital Period (Earth years) :': '84.01',
      'Radius (km) :': '25362',
      'Mass (kg) :': '8.681 × 10^25',
      'Gravity (m/s²) :': '8.69',
      'Surface Area (km²) :': '8.08 × 10^9',
    },
  ),

  Planet(
    name: 'Neptune',
    imagePath: 'assets/images/neptune.png',
    headerImagePath: 'assets/images/Rectangle 4.png',
    subtitle: 'Neptune: The Windy World',
    about:
    'Neptune is the farthest major planet from the Sun and is an ice giant like Uranus. '
        'It has the strongest winds in the Solar System and dramatic storms. '
        'Its deep blue color is caused by methane and atmospheric composition.',
    stats: {
      'Distance from Sun (km) :': '4498396441',
      'Length of Day (hours) :': '16.11',
      'Orbital Period (Earth years) :': '164.8',
      'Radius (km) :': '24622',
      'Mass (kg) :': '1.024 × 10^26',
      'Gravity (m/s²) :': '11.15',
      'Surface Area (km²) :': '7.62 × 10^9',
    },
  ),
];
