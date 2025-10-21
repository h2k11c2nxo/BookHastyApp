// enum Flavor { prod, dev, uat, sit, pt, stag }
//
// class F {
//   static Flavor? appFlavor;
//
//   static String get name => appFlavor?.name ?? '';
//
//   static String get title {
//     switch (appFlavor) {
//       case Flavor.prod:
//         return 'CarDoctor Express'Express;
//       case Flavor.dev:
//         return 'CarDoctor Express Dev';
//       default:
//         return 'title';
//     }
//   }
//
//   static String get apiUrl {
//     switch (appFlavor) {
//       case Flavor.prod:
//         return '';
//       case Flavor.dev:
//         return '';
//       case Flavor.uat:
//         return '';
//       case Flavor.sit:
//         return '';
//       case Flavor.pt:
//         return '';
//       case Flavor.stag:
//         return '';
//       default:
//         return '';
//     }
//   }
//
//   static String get graphQLSSOUrl {
//     switch (appFlavor) {
//       case Flavor.prod:
//         return '';
//       case Flavor.dev:
//         return 'https://sso-dev.nonprod.aggregatoricapaci.com/graphql';
//       default:
//         return '';
//     }
//   }
//
//   static String get graphQLUrl {
//     switch (appFlavor) {
//       case Flavor.prod:
//         return '';
//       case Flavor.dev:
//         return 'https://api-dev.nonprod.cardoctor.com.vn/express/graphql';
//       default:
//         return '';
//     }
//   }
// }
