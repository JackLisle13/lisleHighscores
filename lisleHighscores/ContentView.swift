//
//  ContentView.swift
//  lisleHighscores
//
//  Created by JACKSON LISLE on 2/3/26.
//

import SwiftUI
import FirebaseCore
import FirebaseDatabase
import FirebaseAuth

struct ContentView: View {
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    var ref = Database.database().reference()
    
    @State var name = ""
    @State var favNum = ""
    @State var favColor = ""
    @State var people: [Person] = []

    var body: some View {
        VStack {
            Text("Favorites")
                .font(.largeTitle)
            
            Spacer()
            
            VStack{
                TextField("Name", text: $name)
                    .textFieldStyle(.roundedBorder)
                TextField("Favorite Number", text: $favNum)
                    .textFieldStyle(.roundedBorder)
                TextField("Favorite Color", text: $favColor)
                    .textFieldStyle(.roundedBorder)
            }
            .padding(20)
            .background(
                Color(red: 0.83, green: 0.8, blue: 0.8)
            )
           
                
            Button("Save Favorites"){
                if let n = Int(favNum){
                    let temp = Person(name: name, favNum: n, favColor: favColor)
                    temp.saveToFirebase()
                }
            }
            
            List{
                ForEach(people, id: \.key) { p in
                    Text("Name: \(p.name) \n Favorite Number:\(p.favNum) \n Favorite Color:\(p.favColor)")
                        .swipeActions {
                            Button("Delete"){
                                p.deleteFromFirebase()
                            }
                            Button("Edit"){
                                if let a = Int(favNum){
                                    let d = ["name": name, "favNum": a, "favColor": favColor]
                                    p.updateFirebase(data: d)
                                }
                            }
                        }
                }
                
            }
            
            
        }
        .onAppear(){
            fireBaseRead()
        }
        
        
    }
    
    
    func fireBaseRead(){
        ref.child("people").observe(.childAdded, with: { (snapshot) in
            
            let dict = snapshot.value as! [String:Any]

            let p = Person(dict: dict)
            p.key = snapshot.key
           
            if !(people.contains(where: { $0.key == p.key })) {
                people.append(p)
            }

               
            
        })
        
        ref.child("people").observe(.childRemoved, with: { (snapshot) in
            let k = snapshot.key
            //looping thru students for key
            for i in 0..<people.count{
                if people[i].key == k{
                    people.remove(at: i)
                    return
                }
            }
        })
        ref.child("people").observe(.childChanged, with: { (snapshot) in
            //creating a new student object with the values
            let s = Person(dict: snapshot.value as! [String:Any])
            //putting the key in the new object
            s.key = snapshot.key
            //trying to find the object with the key to replace it
            for i in 0..<people.count{
                if people[i].key == snapshot.key{
                    people[i] = s
                    break
                }
            }
        })
        
        
        
    }
    
}

#Preview {
    ContentView()
}
