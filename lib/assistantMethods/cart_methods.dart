import '../global/global.dart';

class CartMethods {

  seperateItemIDsFromUserCartList(){
    List<String>? userCartList = sharedPreferences!.getStringList("userCart");
    List<String> itemsIDList = [];
    for(int i=1; i<userCartList!.length; i++){
      String item = userCartList[i].toString();
      var lastCharacterPositionOfItemBeforeColon = item.lastIndexOf(":");
      String getItemID = item.substring(0, lastCharacterPositionOfItemBeforeColon);
      itemsIDList.add(getItemID);
    }
    return itemsIDList;
  }

  seperateItemQuantitiesFromUserCartList(){
    List<String>? userCartList = sharedPreferences!.getStringList("userCart");
    List<int> itemsQuanititiesList = [];
    for(int i=1; i<userCartList!.length; i++){
      String item = userCartList[i].toString();
      var colonAndAfterCharacterList = item.split(":").toList();
      var quantityNumber = int.parse(colonAndAfterCharacterList[1].toString());
      itemsQuanititiesList.add(quantityNumber);
    }
    print("itemsIDList = ");
    print(itemsQuanititiesList);
    return itemsQuanititiesList;
  }

  seperateOrderItemIDs(productIDs){
    List<String>? userCartList = List<String>.from(productIDs);
    List<String> itemsIDList = [];
    for(int i=1; i<userCartList.length; i++){
      String item = userCartList[i].toString();
      var lastCharacterPositionOfItemBeforeColon = item.lastIndexOf(":");
      String getItemID = item.substring(0, lastCharacterPositionOfItemBeforeColon);
      itemsIDList.add(getItemID);
    }
    return itemsIDList;
  }

  seperateOrderItemQuantities(productIDs){
    List<String>? userCartList = List<String>.from(productIDs);
    List<String> itemsQuanititiesList = [];
    for(int i=1; i<userCartList.length; i++){
      String item = userCartList[i].toString();
      var colonAndAfterCharacterList = item.split(":").toList();
      var quantityNumber = int.parse(colonAndAfterCharacterList[1].toString());
      itemsQuanititiesList.add(quantityNumber.toString());
    }
    print("itemsIDList = ");
    print(itemsQuanititiesList);
    return itemsQuanititiesList;
  }
}