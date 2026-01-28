import UIKit

func expfunc() {
    print("ornek")
}
expfunc()
func myfunc(a: String){
    print(a)
}
myfunc(a: "seyma")
//output return
 func toplama(a: Int, b: Int)-> Int{
    return a + b
}
toplama(a: 2, b: 3)
// opsiyoneller
var benimIsmim : String?
benimIsmim?.uppercased()
benimIsmim="seyma"
benimIsmim?.uppercased()
var kullaniciNumarasi="seyma"
//force unwrapping
//var sonuc=Int(kullaniciNumarasi)!*5
var sonuc=(Int(kullaniciNumarasi) ?? 1) * 5
// eğer inte çevirilmiyorsa default olan değeri alır.

if let yenisonuc=Int(kullaniciNumarasi){
    yenisonuc*5
}
else{
    print("yanlıs giriş")
}
