import UIKit

var firstArray=["ali","veli","mehmet"]
firstArray[2].uppercased()
firstArray[0]="atlas"
firstArray[0]
var secondArray=[12,14,16]
secondArray[2]/8*3
// karışık veri tipleri ile bir array oluştururken sonuna as [Any] koyarsak bunu kabul eder.
var mixedArray=[12,true,"computer"] as [Any]
var newVariable=mixedArray[2] as! String
//as! yaparak onu zorla string olarak aldık aslında ama bu durum tehlikeli buna opsiyoneller diyoruz.
mixedArray.append("zeynep")
mixedArray.count
mixedArray.last

//set
var numaralar=[1,1,1,2,3,4,5,6]
var numaraSeti: Set=[1,1,1,2,3,4,5,6]
numaraSeti.remove(3)
numaraSeti
var siparisler=["Istanbul","Istanbul","Istanbul","Ankara","Adana"]
siparisler.count
var siparislerSeti=Set(siparisler)
let firstSet: Set=[40,50,60]
let secondSet: Set=[50,60,70]
let birlesimSeti=firstSet.union(secondSet)

//Dictionary
//key-value pairing - anahtar kelime - değer eşleşmesi
let FruitArray=["armut","muz","elma","karpuz"]
let CaloriArray=[100,150,120,300]
FruitArray[0]
CaloriArray[0]
var fruitcalDic=["armut":100,"muz":150,"elma":120,"karpuz":300]
fruitcalDic.keys
fruitcalDic.values

fruitcalDic["armut"]=200
var newDic=[20 : 30.2,30 : 40.4]
