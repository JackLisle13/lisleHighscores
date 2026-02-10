//
//  Person.swift
//  lisleHighscores
//
//  Created by JACKSON LISLE on 2/3/26.
//

import Foundation
import FirebaseCore
import FirebaseDatabase
import FirebaseAuth

class Person{
    
    var ref = Database.database().reference()
    
    var name: String
    var favNum: Int
    var favColor: String
    var key = ""
    
    init(name: String, favNum: Int, favColor: String) {
        self.name = name
        self.favNum = favNum
        self.favColor = favColor
    }
    
    init(dict: [String:Any]){
        if let n = dict["name"] as? String{
            name = n
        }
        else{
            name = ""
        }
        if let num = dict["favNum"] as? Int{
            favNum = num
        }
        else{
            favNum = 0
        }
        
        if let col = dict["favColor"] as? String{
            favColor = col
        }
        else{
            favColor = ""
        }
    }
    
    
    func saveToFirebase(){
        let dict = ["name": name, "favNum": favNum, "favColor": favColor] as [String: Any]
        ref.child("people").childByAutoId().setValue(dict)
    }
    
    func deleteFromFirebase(){
        ref.child("people").child(key).removeValue()
    }
    
    func updateFirebase(data: [String:Any]){
        ref.child("people").child(key).updateChildValues(data)
    }
    
}
