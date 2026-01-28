import UIKit

var x=0
while x<10 {
    print(x)
    x+=1
}
var myArray=["atıl","mehmet","sema"]
print(myArray[1])
for i in myArray{
    print(i.uppercased())
}
var numaraDizisi=[10,20,30,40,50,60,70,80,90]
for sayi in numaraDizisi{
    print(sayi/5*3)
}
for new in 1...10{
    print(new)
}

//if kontrolleri

//and && or ||
var age=22
if age < 20{
    print("youre too young.")
}
else if age>=20 && age<30{
    print("youre young")
}
else{
    print("youre old")
}
